using System.Globalization;
using System.Text.Json;
using Enology.Application.Common.Interfaces;
using Enology.Application.Features.Sync;
using Enology.Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Npgsql;
using NpgsqlTypes;

namespace Enology.Infrastructure.Sync;

public sealed class PostgresSyncProcessor(
    EnologyDbContext dbContext,
    TimeProvider timeProvider) : ISyncProcessor
{
    private static readonly Dictionary<string, int> TopologicalOrder = new(StringComparer.Ordinal)
    {
        ["parametros_fermentacion"] = 1,
        ["recipientes"] = 2,
        ["proveedores_parcelas"] = 3,
        ["muestreos_madurez"] = 4,
        ["lotes_vino"] = 5,
        ["recepciones_uva"] = 6,
        ["pesadas_recepcion"] = 7,
        ["mediciones_fermentacion"] = 8,
        ["alertas_operativas"] = 9,
        ["usuarios"] = 10
    };

    private static readonly (string Table, string SelectSql)[] PullTables =
    [
        (
            "usuarios",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   nombre, apellido, correo, rol, estado,
                   requiere_cambio_password, password_updated_at
            FROM usuarios
            """
        ),
        (
            "parametros_fermentacion",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   nombre_perfil, estilo_vino, temp_min_c, temp_max_c,
                   delta_densidad_min_diaria, frecuencia_medicion_horas
            FROM parametros_fermentacion
            """
        ),
        (
            "recipientes",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   codigo_recipiente, tipo, material_roble, cantidad_unidades,
                   capacidad_litros, volumen_ocupado_litros, estado
            FROM recipientes
            """
        ),
        (
            "proveedores_parcelas",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   nombre_proveedor, codigo_parcela, ubicacion_vinedo, variedad_principal
            FROM proveedores_parcelas
            """
        ),
        (
            "muestreos_madurez",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   proveedor_parcela_id, usuario_id, fecha_muestreo, variedad_uva,
                   grados_brix, ph, acidez_total_gl, estado_sanitario,
                   autorizado_cosecha, observaciones
            FROM muestreos_madurez
            """
        ),
        (
            "lotes_vino",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   parametro_fermentacion_id, recipiente_actual_id, codigo_lote,
                   anio_campana, variedad_uva, etapa_actual, rendimiento_mosto_litros,
                   correccion_azucar_gl, correccion_acidez_gl, volumen_actual_litros,
                   fecha_inicio
            FROM lotes_vino
            """
        ),
        (
            "recepciones_uva",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   proveedor_parcela_id, muestreo_madurez_id, lote_vino_id, usuario_id,
                   fecha_recepcion, variedad_uva, modo_pesaje, tipo_contenedor,
                   tara_referencia_contenedor_kg, cantidad_unidades_totales,
                   peso_bruto_total_kg, tara_total_kg, peso_neto_total_kg,
                   brix_ingreso, ph_ingreso, acidez_ingreso_gl, estado_sanitario, estado
            FROM recepciones_uva
            """
        ),
        (
            "pesadas_recepcion",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   recepcion_uva_id, numero_pesada, unidades_en_pesada,
                   peso_bruto_kg, tara_aplicada_kg, peso_neto_kg, fecha_pesada
            FROM pesadas_recepcion
            """
        ),
        (
            "mediciones_fermentacion",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   lote_vino_id, usuario_id, fecha_medicion, temperatura_c,
                   densidad_gl, frio_activado, ph_laboratorio, acidez_total_gl,
                   acidez_volatil_gl, azucar_residual_gl, observaciones
            FROM mediciones_fermentacion
            """
        ),
        (
            "alertas_operativas",
            """
            SELECT id, sync_status, created_at, updated_at, is_deleted,
                   medicion_fermentacion_id, lote_insumo_id, tipo_alerta,
                   severidad, mensaje, accion_sugerida, fecha_generacion, atendida
            FROM alertas_operativas
            """
        )
    ];

    public async Task<SyncPushResponseDto> PushAsync(
        SyncPushRequestDto request,
        Guid actorUserId,
        string actorRole,
        CancellationToken cancellationToken = default)
    {
        var serverNow = timeProvider.GetUtcNow();
        var accepted = new List<string>();
        var rejected = new List<SyncRejectedItemDto>();

        var connectionString = dbContext.Database.GetConnectionString()
            ?? throw new InvalidOperationException("No se encontró la cadena de conexión a PostgreSQL.");

        await using var conn = new NpgsqlConnection(connectionString);
        await conn.OpenAsync(cancellationToken);
        await using var tx = await conn.BeginTransactionAsync(cancellationToken);

        var orderedChanges = request.Changes
            .OrderBy(c => TopologicalOrder.TryGetValue(c.EntityName, out var rank) ? rank : int.MaxValue)
            .ThenBy(c => c.ClientUpdatedAtUtc)
            .ToList();

        for (var i = 0; i < orderedChanges.Count; i++)
        {
            var item = orderedChanges[i];
            if (!TopologicalOrder.ContainsKey(item.EntityName))
            {
                rejected.Add(new SyncRejectedItemDto(
                    item.OutboxId,
                    item.EntityName,
                    item.EntityId,
                    "SYNC_UNSUPPORTED_ENTITY",
                    $"La entidad '{item.EntityName}' no está habilitada para sincronización en esta versión."));
                continue;
            }

            var authError = ValidateRoleAuthorization(item, actorRole);
            if (authError is not null)
            {
                rejected.Add(new SyncRejectedItemDto(
                    item.OutboxId,
                    item.EntityName,
                    item.EntityId,
                    authError.Value.Code,
                    authError.Value.Reason));
                continue;
            }

            var savepoint = $"sp_sync_{i}";
            await using (var spCmd = new NpgsqlCommand($"SAVEPOINT {savepoint}", conn, tx))
            {
                await spCmd.ExecuteNonQueryAsync(cancellationToken);
            }

            try
            {
                await ApplyChangeAsync(conn, tx, item, actorUserId, cancellationToken);

                await using var releaseCmd = new NpgsqlCommand($"RELEASE SAVEPOINT {savepoint}", conn, tx);
                await releaseCmd.ExecuteNonQueryAsync(cancellationToken);
                accepted.Add(item.OutboxId);
            }
            catch (PostgresException pgEx)
            {
                await RollbackSavepointAsync(conn, tx, savepoint, cancellationToken);
                rejected.Add(new SyncRejectedItemDto(
                    item.OutboxId,
                    item.EntityName,
                    item.EntityId,
                    $"PG_{pgEx.SqlState ?? "ERROR"}",
                    pgEx.MessageText));
            }
            catch (SyncRejectedException rejEx)
            {
                await RollbackSavepointAsync(conn, tx, savepoint, cancellationToken);
                rejected.Add(new SyncRejectedItemDto(
                    item.OutboxId,
                    item.EntityName,
                    item.EntityId,
                    rejEx.Code,
                    rejEx.Message));
            }
            catch (Exception ex) when (ex is FormatException or InvalidOperationException or KeyNotFoundException)
            {
                await RollbackSavepointAsync(conn, tx, savepoint, cancellationToken);
                rejected.Add(new SyncRejectedItemDto(
                    item.OutboxId,
                    item.EntityName,
                    item.EntityId,
                    "SYNC_INVALID_PAYLOAD",
                    ex.Message));
            }
        }

        await tx.CommitAsync(cancellationToken);

        return new SyncPushResponseDto(serverNow, accepted, rejected);
    }

    public async Task<SyncPullResponseDto> PullAsync(
        DateTimeOffset? sinceUtc,
        CancellationToken cancellationToken = default)
    {
        var serverNow = timeProvider.GetUtcNow();
        var entities = new Dictionary<string, IReadOnlyList<JsonElement>>(StringComparer.Ordinal);

        var connectionString = dbContext.Database.GetConnectionString()
            ?? throw new InvalidOperationException("No se encontró la cadena de conexión a PostgreSQL.");

        await using var conn = new NpgsqlConnection(connectionString);
        await conn.OpenAsync(cancellationToken);

        foreach (var (table, selectSql) in PullTables)
        {
            var sql = $"""
                SELECT COALESCE(json_agg(row_to_json(t)), '[]'::json)::text
                FROM (
                    {selectSql}
                    WHERE (@since IS NULL OR updated_at > @since)
                    ORDER BY updated_at ASC
                ) t;
                """;

            await using var cmd = new NpgsqlCommand(sql, conn);
            cmd.Parameters.Add(new NpgsqlParameter("since", NpgsqlDbType.TimestampTz)
            {
                Value = sinceUtc.HasValue ? sinceUtc.Value.ToUniversalTime() : DBNull.Value
            });

            var rawJson = (string?)await cmd.ExecuteScalarAsync(cancellationToken) ?? "[]";
            using var doc = JsonDocument.Parse(rawJson);
            var list = new List<JsonElement>(doc.RootElement.GetArrayLength());
            foreach (var element in doc.RootElement.EnumerateArray())
            {
                list.Add(element.Clone());
            }

            entities[table] = list;
        }

        return new SyncPullResponseDto(serverNow, entities);
    }

    private static (string Code, string Reason)? ValidateRoleAuthorization(SyncChangeItemDto item, string actorRole)
    {
        var isChief = string.Equals(actorRole, "ENOLOGO_JEFE", StringComparison.Ordinal);

        if (item.EntityName == "usuarios")
        {
            if (!isChief)
            {
                return ("SYNC_FORBIDDEN_ROLE", "Solo ENOLOGO_JEFE puede sincronizar cambios sobre usuarios.");
            }
            if (item.Operation == "CREATE")
            {
                return ("SYNC_USER_CREATE_REQUIRES_ENDPOINT", "Los usuarios nuevos deben crearse mediante POST /api/users.");
            }
            return null;
        }

        if (item.EntityName is "parametros_fermentacion" or "proveedores_parcelas")
        {
            return isChief
                ? null
                : ("SYNC_FORBIDDEN_ROLE", $"Solo ENOLOGO_JEFE puede modificar '{item.EntityName}'.");
        }

        if (item.EntityName == "recipientes" && item.Operation == "CREATE" && !isChief)
        {
            return ("SYNC_FORBIDDEN_ROLE", "Solo ENOLOGO_JEFE puede crear recipientes.");
        }

        if (item.EntityName == "muestreos_madurez" && !isChief)
        {
            var autorizado = ReadBool(item.Payload, "autorizado_cosecha") ?? false;
            if (autorizado)
            {
                return ("SYNC_FORBIDDEN_HARVEST_AUTH", "Solo ENOLOGO_JEFE puede autorizar la cosecha en muestreos de madurez.");
            }
        }

        return null;
    }

    private static async Task RollbackSavepointAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        string savepoint,
        CancellationToken cancellationToken)
    {
        await using var rbCmd = new NpgsqlCommand($"ROLLBACK TO SAVEPOINT {savepoint}", conn, tx);
        await rbCmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task ApplyChangeAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        SyncChangeItemDto item,
        Guid actorUserId,
        CancellationToken cancellationToken)
    {
        var p = item.Payload;
        var createdAt = ReadDateTimeOffset(p, "created_at") ?? item.ClientUpdatedAtUtc.ToUniversalTime();
        var updatedAt = ReadDateTimeOffset(p, "updated_at") ?? item.ClientUpdatedAtUtc.ToUniversalTime();
        var isDeleted = ReadBool(p, "is_deleted") ?? (item.Operation == "DELETE");

        switch (item.EntityName)
        {
            case "usuarios":
                await ApplyUsuarioUpdateAsync(conn, tx, item.EntityId, p, updatedAt, isDeleted, actorUserId, cancellationToken);
                break;

            case "parametros_fermentacion":
                await UpsertParametroFermentacionAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, cancellationToken);
                break;

            case "recipientes":
                await UpsertRecipienteAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, cancellationToken);
                break;

            case "proveedores_parcelas":
                await UpsertProveedorParcelaAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, cancellationToken);
                break;

            case "muestreos_madurez":
                await UpsertMuestreoMadurezAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, actorUserId, cancellationToken);
                break;

            case "lotes_vino":
                await UpsertLoteVinoAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, cancellationToken);
                break;

            case "recepciones_uva":
                await UpsertRecepcionUvaAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, actorUserId, cancellationToken);
                break;

            case "pesadas_recepcion":
                await UpsertPesadaRecepcionAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, cancellationToken);
                break;

            case "mediciones_fermentacion":
                await UpsertMedicionFermentacionAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, actorUserId, cancellationToken);
                break;

            case "alertas_operativas":
                await UpsertAlertaOperativaAsync(conn, tx, item.EntityId, p, createdAt, updatedAt, isDeleted, cancellationToken);
                break;

            default:
                throw new SyncRejectedException("SYNC_UNSUPPORTED_ENTITY", $"Entidad no soportada: {item.EntityName}");
        }
    }

    private static async Task ApplyUsuarioUpdateAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset updatedAt,
        bool isDeleted,
        Guid actorUserId,
        CancellationToken cancellationToken)
    {
        var estado = ReadOptionalString(p, "estado")?.Trim().ToUpperInvariant();
        if (actorUserId == id && estado is not null && estado != "ACTIVO")
        {
            throw new SyncRejectedException("USUARIO_AUTO_DESACTIVACION", "No puedes desactivar tu propia cuenta.");
        }

        const string sql = """
            UPDATE usuarios
            SET estado = COALESCE(@estado, estado),
                rol = COALESCE(@rol, rol),
                is_deleted = @is_deleted,
                updated_at = @updated_at,
                sync_status = 'SYNCED'
            WHERE id = @id AND updated_at <= @updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.AddWithValue("estado", (object?)estado ?? DBNull.Value);
        cmd.Parameters.AddWithValue("rol", (object?)ReadOptionalString(p, "rol")?.Trim().ToUpperInvariant() ?? DBNull.Value);
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });

        var affected = await cmd.ExecuteNonQueryAsync(cancellationToken);
        if (affected == 0)
        {
            // Check whether user does not exist vs older timestamp.
            await using var existsCmd = new NpgsqlCommand("SELECT 1 FROM usuarios WHERE id = @id", conn, tx);
            existsCmd.Parameters.AddWithValue("id", id);
            if (await existsCmd.ExecuteScalarAsync(cancellationToken) is null)
            {
                throw new SyncRejectedException("SYNC_USER_NOT_FOUND", $"Usuario '{id}' no encontrado en el servidor.");
            }
        }
    }

    private static async Task UpsertParametroFermentacionAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO parametros_fermentacion (
                id, sync_status, created_at, updated_at, is_deleted,
                nombre_perfil, estilo_vino, temp_min_c, temp_max_c,
                delta_densidad_min_diaria, frecuencia_medicion_horas
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @nombre_perfil, @estilo_vino, @temp_min_c, @temp_max_c,
                @delta_densidad_min_diaria, @frecuencia_medicion_horas
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                nombre_perfil = EXCLUDED.nombre_perfil,
                estilo_vino = EXCLUDED.estilo_vino,
                temp_min_c = EXCLUDED.temp_min_c,
                temp_max_c = EXCLUDED.temp_max_c,
                delta_densidad_min_diaria = EXCLUDED.delta_densidad_min_diaria,
                frecuencia_medicion_horas = EXCLUDED.frecuencia_medicion_horas
            WHERE parametros_fermentacion.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("nombre_perfil", RequireString(p, "nombre_perfil"));
        cmd.Parameters.AddWithValue("estilo_vino", RequireString(p, "estilo_vino"));
        cmd.Parameters.AddWithValue("temp_min_c", RequireDecimal(p, "temp_min_c"));
        cmd.Parameters.AddWithValue("temp_max_c", RequireDecimal(p, "temp_max_c"));
        cmd.Parameters.AddWithValue("delta_densidad_min_diaria", RequireDecimal(p, "delta_densidad_min_diaria"));
        cmd.Parameters.AddWithValue("frecuencia_medicion_horas", ReadInt(p, "frecuencia_medicion_horas") ?? 8);
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertRecipienteAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO recipientes (
                id, sync_status, created_at, updated_at, is_deleted,
                codigo_recipiente, tipo, material_roble, cantidad_unidades,
                capacidad_litros, volumen_ocupado_litros, estado
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @codigo_recipiente, @tipo, @material_roble, @cantidad_unidades,
                @capacidad_litros, @volumen_ocupado_litros, @estado
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                codigo_recipiente = EXCLUDED.codigo_recipiente,
                tipo = EXCLUDED.tipo,
                material_roble = EXCLUDED.material_roble,
                cantidad_unidades = EXCLUDED.cantidad_unidades,
                capacidad_litros = EXCLUDED.capacidad_litros,
                volumen_ocupado_litros = EXCLUDED.volumen_ocupado_litros,
                estado = EXCLUDED.estado
            WHERE recipientes.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("codigo_recipiente", RequireString(p, "codigo_recipiente"));
        cmd.Parameters.AddWithValue("tipo", RequireString(p, "tipo"));
        cmd.Parameters.AddWithValue("material_roble", RequireString(p, "material_roble"));
        cmd.Parameters.AddWithValue("cantidad_unidades", ReadInt(p, "cantidad_unidades") ?? 1);
        cmd.Parameters.AddWithValue("capacidad_litros", RequireDecimal(p, "capacidad_litros"));
        cmd.Parameters.AddWithValue("volumen_ocupado_litros", ReadDecimal(p, "volumen_ocupado_litros") ?? 0m);
        cmd.Parameters.AddWithValue("estado", ReadOptionalString(p, "estado") ?? "DISPONIBLE");
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertProveedorParcelaAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO proveedores_parcelas (
                id, sync_status, created_at, updated_at, is_deleted,
                nombre_proveedor, codigo_parcela, ubicacion_vinedo, variedad_principal
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @nombre_proveedor, @codigo_parcela, @ubicacion_vinedo, @variedad_principal
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                nombre_proveedor = EXCLUDED.nombre_proveedor,
                codigo_parcela = EXCLUDED.codigo_parcela,
                ubicacion_vinedo = EXCLUDED.ubicacion_vinedo,
                variedad_principal = EXCLUDED.variedad_principal
            WHERE proveedores_parcelas.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("nombre_proveedor", RequireString(p, "nombre_proveedor"));
        cmd.Parameters.AddWithValue("codigo_parcela", RequireString(p, "codigo_parcela"));
        cmd.Parameters.AddWithValue("ubicacion_vinedo", RequireString(p, "ubicacion_vinedo"));
        cmd.Parameters.AddWithValue("variedad_principal", RequireString(p, "variedad_principal"));
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertMuestreoMadurezAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        Guid actorUserId,
        CancellationToken cancellationToken)
    {
        var autorizado = ReadBool(p, "autorizado_cosecha") ?? false;
        if (!isDeleted && !autorizado)
        {
            const string conflictSql = """
                SELECT COUNT(1)
                FROM recepciones_uva
                WHERE muestreo_madurez_id = @id AND is_deleted = FALSE;
                """;
            await using var checkCmd = new NpgsqlCommand(conflictSql, conn, tx);
            checkCmd.Parameters.AddWithValue("id", id);
            var linkedCount = Convert.ToInt64(await checkCmd.ExecuteScalarAsync(cancellationToken));
            if (linkedCount > 0)
            {
                throw new SyncRejectedException(
                    "SYNC_CONFLICT_REVOCATION",
                    $"No se puede revocar la autorización del muestreo '{id}' porque tiene {linkedCount} recepción(es) RB 06 vinculada(s).");
            }
        }

        const string sql = """
            INSERT INTO muestreos_madurez (
                id, sync_status, created_at, updated_at, is_deleted,
                proveedor_parcela_id, usuario_id, fecha_muestreo, variedad_uva,
                grados_brix, ph, acidez_total_gl, estado_sanitario,
                autorizado_cosecha, observaciones
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @proveedor_parcela_id, @usuario_id, @fecha_muestreo, @variedad_uva,
                @grados_brix, @ph, @acidez_total_gl, @estado_sanitario,
                @autorizado_cosecha, @observaciones
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                grados_brix = EXCLUDED.grados_brix,
                ph = EXCLUDED.ph,
                acidez_total_gl = EXCLUDED.acidez_total_gl,
                estado_sanitario = EXCLUDED.estado_sanitario,
                autorizado_cosecha = EXCLUDED.autorizado_cosecha,
                observaciones = EXCLUDED.observaciones
            WHERE muestreos_madurez.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("proveedor_parcela_id", RequireGuid(p, "proveedor_parcela_id"));
        cmd.Parameters.AddWithValue("usuario_id", ReadGuid(p, "usuario_id") ?? actorUserId);
        cmd.Parameters.Add(new NpgsqlParameter("fecha_muestreo", NpgsqlDbType.TimestampTz)
        {
            Value = ReadDateTimeOffset(p, "fecha_muestreo") ?? createdAt
        });
        cmd.Parameters.AddWithValue("variedad_uva", RequireString(p, "variedad_uva"));
        cmd.Parameters.AddWithValue("grados_brix", RequireDecimal(p, "grados_brix"));
        cmd.Parameters.AddWithValue("ph", RequireDecimal(p, "ph"));
        cmd.Parameters.AddWithValue("acidez_total_gl", RequireDecimal(p, "acidez_total_gl"));
        cmd.Parameters.AddWithValue("estado_sanitario", RequireString(p, "estado_sanitario"));
        cmd.Parameters.AddWithValue("autorizado_cosecha", ReadBool(p, "autorizado_cosecha") ?? false);
        cmd.Parameters.AddWithValue("observaciones", (object?)ReadOptionalString(p, "observaciones") ?? DBNull.Value);
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertLoteVinoAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO lotes_vino (
                id, sync_status, created_at, updated_at, is_deleted,
                parametro_fermentacion_id, recipiente_actual_id, codigo_lote,
                anio_campana, variedad_uva, etapa_actual, rendimiento_mosto_litros,
                correccion_azucar_gl, correccion_acidez_gl, volumen_actual_litros,
                fecha_inicio
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @parametro_fermentacion_id, @recipiente_actual_id, @codigo_lote,
                @anio_campana, @variedad_uva, @etapa_actual, @rendimiento_mosto_litros,
                @correccion_azucar_gl, @correccion_acidez_gl, @volumen_actual_litros,
                @fecha_inicio
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                parametro_fermentacion_id = EXCLUDED.parametro_fermentacion_id,
                recipiente_actual_id = EXCLUDED.recipiente_actual_id,
                codigo_lote = EXCLUDED.codigo_lote,
                anio_campana = EXCLUDED.anio_campana,
                variedad_uva = EXCLUDED.variedad_uva,
                etapa_actual = EXCLUDED.etapa_actual,
                rendimiento_mosto_litros = EXCLUDED.rendimiento_mosto_litros,
                correccion_azucar_gl = EXCLUDED.correccion_azucar_gl,
                correccion_acidez_gl = EXCLUDED.correccion_acidez_gl,
                volumen_actual_litros = EXCLUDED.volumen_actual_litros,
                fecha_inicio = EXCLUDED.fecha_inicio
            WHERE lotes_vino.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("parametro_fermentacion_id", RequireGuid(p, "parametro_fermentacion_id"));
        cmd.Parameters.AddWithValue("recipiente_actual_id", (object?)ReadGuid(p, "recipiente_actual_id") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("codigo_lote", RequireString(p, "codigo_lote"));
        cmd.Parameters.AddWithValue("anio_campana", ReadInt(p, "anio_campana") ?? createdAt.Year);
        cmd.Parameters.AddWithValue("variedad_uva", RequireString(p, "variedad_uva"));
        cmd.Parameters.AddWithValue("etapa_actual", ReadOptionalString(p, "etapa_actual") ?? "FERMENTACION");
        cmd.Parameters.AddWithValue("rendimiento_mosto_litros", ReadDecimal(p, "rendimiento_mosto_litros") ?? 0m);
        cmd.Parameters.AddWithValue("correccion_azucar_gl", ReadDecimal(p, "correccion_azucar_gl") ?? 0m);
        cmd.Parameters.AddWithValue("correccion_acidez_gl", ReadDecimal(p, "correccion_acidez_gl") ?? 0m);
        cmd.Parameters.AddWithValue("volumen_actual_litros", RequireDecimal(p, "volumen_actual_litros"));
        cmd.Parameters.Add(new NpgsqlParameter("fecha_inicio", NpgsqlDbType.TimestampTz)
        {
            Value = ReadDateTimeOffset(p, "fecha_inicio") ?? createdAt
        });
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertRecepcionUvaAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        Guid actorUserId,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO recepciones_uva (
                id, sync_status, created_at, updated_at, is_deleted,
                proveedor_parcela_id, muestreo_madurez_id, lote_vino_id, usuario_id,
                fecha_recepcion, variedad_uva, modo_pesaje, tipo_contenedor,
                tara_referencia_contenedor_kg, cantidad_unidades_totales,
                peso_bruto_total_kg, tara_total_kg, peso_neto_total_kg,
                brix_ingreso, ph_ingreso, acidez_ingreso_gl, estado_sanitario, estado
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @proveedor_parcela_id, @muestreo_madurez_id, @lote_vino_id, @usuario_id,
                @fecha_recepcion, @variedad_uva, @modo_pesaje, @tipo_contenedor,
                @tara_referencia_contenedor_kg, @cantidad_unidades_totales,
                @peso_bruto_total_kg, @tara_total_kg, @peso_neto_total_kg,
                @brix_ingreso, @ph_ingreso, @acidez_ingreso_gl, @estado_sanitario, @estado
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                proveedor_parcela_id = EXCLUDED.proveedor_parcela_id,
                muestreo_madurez_id = EXCLUDED.muestreo_madurez_id,
                lote_vino_id = EXCLUDED.lote_vino_id,
                fecha_recepcion = EXCLUDED.fecha_recepcion,
                variedad_uva = EXCLUDED.variedad_uva,
                modo_pesaje = EXCLUDED.modo_pesaje,
                tipo_contenedor = EXCLUDED.tipo_contenedor,
                tara_referencia_contenedor_kg = EXCLUDED.tara_referencia_contenedor_kg,
                cantidad_unidades_totales = EXCLUDED.cantidad_unidades_totales,
                peso_bruto_total_kg = EXCLUDED.peso_bruto_total_kg,
                tara_total_kg = EXCLUDED.tara_total_kg,
                peso_neto_total_kg = EXCLUDED.peso_neto_total_kg,
                brix_ingreso = EXCLUDED.brix_ingreso,
                ph_ingreso = EXCLUDED.ph_ingreso,
                acidez_ingreso_gl = EXCLUDED.acidez_ingreso_gl,
                estado_sanitario = EXCLUDED.estado_sanitario,
                estado = EXCLUDED.estado
            WHERE recepciones_uva.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("proveedor_parcela_id", RequireGuid(p, "proveedor_parcela_id"));
        cmd.Parameters.AddWithValue("muestreo_madurez_id", (object?)ReadGuid(p, "muestreo_madurez_id") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("lote_vino_id", (object?)ReadGuid(p, "lote_vino_id") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("usuario_id", ReadGuid(p, "usuario_id") ?? actorUserId);
        cmd.Parameters.Add(new NpgsqlParameter("fecha_recepcion", NpgsqlDbType.TimestampTz)
        {
            Value = ReadDateTimeOffset(p, "fecha_recepcion") ?? createdAt
        });
        cmd.Parameters.AddWithValue("variedad_uva", RequireString(p, "variedad_uva"));
        cmd.Parameters.AddWithValue("modo_pesaje", RequireString(p, "modo_pesaje"));
        cmd.Parameters.AddWithValue("tipo_contenedor", RequireString(p, "tipo_contenedor"));
        cmd.Parameters.AddWithValue("tara_referencia_contenedor_kg", ReadDecimal(p, "tara_referencia_contenedor_kg") ?? 0m);
        cmd.Parameters.AddWithValue("cantidad_unidades_totales", ReadInt(p, "cantidad_unidades_totales") ?? 0);
        cmd.Parameters.AddWithValue("peso_bruto_total_kg", ReadDecimal(p, "peso_bruto_total_kg") ?? 0m);
        cmd.Parameters.AddWithValue("tara_total_kg", ReadDecimal(p, "tara_total_kg") ?? 0m);
        cmd.Parameters.AddWithValue("peso_neto_total_kg", ReadDecimal(p, "peso_neto_total_kg") ?? 0m);
        cmd.Parameters.AddWithValue("brix_ingreso", (object?)ReadDecimal(p, "brix_ingreso") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("ph_ingreso", (object?)ReadDecimal(p, "ph_ingreso") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("acidez_ingreso_gl", (object?)ReadDecimal(p, "acidez_ingreso_gl") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("estado_sanitario", (object?)ReadOptionalString(p, "estado_sanitario") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("estado", ReadOptionalString(p, "estado") ?? "EN_PESAJE");
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertPesadaRecepcionAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO pesadas_recepcion (
                id, sync_status, created_at, updated_at, is_deleted,
                recepcion_uva_id, numero_pesada, unidades_en_pesada,
                peso_bruto_kg, tara_aplicada_kg, peso_neto_kg, fecha_pesada
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @recepcion_uva_id, @numero_pesada, @unidades_en_pesada,
                @peso_bruto_kg, @tara_aplicada_kg, @peso_neto_kg, @fecha_pesada
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                unidades_en_pesada = EXCLUDED.unidades_en_pesada,
                peso_bruto_kg = EXCLUDED.peso_bruto_kg,
                tara_aplicada_kg = EXCLUDED.tara_aplicada_kg,
                peso_neto_kg = EXCLUDED.peso_neto_kg,
                fecha_pesada = EXCLUDED.fecha_pesada
            WHERE pesadas_recepcion.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("recepcion_uva_id", RequireGuid(p, "recepcion_uva_id"));
        cmd.Parameters.AddWithValue("numero_pesada", RequireInt(p, "numero_pesada"));
        cmd.Parameters.AddWithValue("unidades_en_pesada", RequireInt(p, "unidades_en_pesada"));
        cmd.Parameters.AddWithValue("peso_bruto_kg", RequireDecimal(p, "peso_bruto_kg"));
        cmd.Parameters.AddWithValue("tara_aplicada_kg", ReadDecimal(p, "tara_aplicada_kg") ?? 0m);
        cmd.Parameters.AddWithValue("peso_neto_kg", RequireDecimal(p, "peso_neto_kg"));
        cmd.Parameters.Add(new NpgsqlParameter("fecha_pesada", NpgsqlDbType.TimestampTz)
        {
            Value = ReadDateTimeOffset(p, "fecha_pesada") ?? createdAt
        });
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertMedicionFermentacionAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        Guid actorUserId,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO mediciones_fermentacion (
                id, sync_status, created_at, updated_at, is_deleted,
                lote_vino_id, usuario_id, fecha_medicion, temperatura_c,
                densidad_gl, frio_activado, ph_laboratorio, acidez_total_gl,
                acidez_volatil_gl, azucar_residual_gl, observaciones
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @lote_vino_id, @usuario_id, @fecha_medicion, @temperatura_c,
                @densidad_gl, @frio_activado, @ph_laboratorio, @acidez_total_gl,
                @acidez_volatil_gl, @azucar_residual_gl, @observaciones
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                fecha_medicion = EXCLUDED.fecha_medicion,
                temperatura_c = EXCLUDED.temperatura_c,
                densidad_gl = EXCLUDED.densidad_gl,
                frio_activado = EXCLUDED.frio_activado,
                ph_laboratorio = EXCLUDED.ph_laboratorio,
                acidez_total_gl = EXCLUDED.acidez_total_gl,
                acidez_volatil_gl = EXCLUDED.acidez_volatil_gl,
                azucar_residual_gl = EXCLUDED.azucar_residual_gl,
                observaciones = EXCLUDED.observaciones
            WHERE mediciones_fermentacion.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("lote_vino_id", RequireGuid(p, "lote_vino_id"));
        cmd.Parameters.AddWithValue("usuario_id", ReadGuid(p, "usuario_id") ?? actorUserId);
        cmd.Parameters.Add(new NpgsqlParameter("fecha_medicion", NpgsqlDbType.TimestampTz)
        {
            Value = ReadDateTimeOffset(p, "fecha_medicion") ?? createdAt
        });
        cmd.Parameters.AddWithValue("temperatura_c", RequireDecimal(p, "temperatura_c"));
        cmd.Parameters.AddWithValue("densidad_gl", RequireDecimal(p, "densidad_gl"));
        cmd.Parameters.AddWithValue("frio_activado", ReadBool(p, "frio_activado") ?? false);
        cmd.Parameters.AddWithValue("ph_laboratorio", (object?)ReadDecimal(p, "ph_laboratorio") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("acidez_total_gl", (object?)ReadDecimal(p, "acidez_total_gl") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("acidez_volatil_gl", (object?)ReadDecimal(p, "acidez_volatil_gl") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("azucar_residual_gl", (object?)ReadDecimal(p, "azucar_residual_gl") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("observaciones", (object?)ReadOptionalString(p, "observaciones") ?? DBNull.Value);
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static async Task UpsertAlertaOperativaAsync(
        NpgsqlConnection conn,
        NpgsqlTransaction tx,
        Guid id,
        JsonElement p,
        DateTimeOffset createdAt,
        DateTimeOffset updatedAt,
        bool isDeleted,
        CancellationToken cancellationToken)
    {
        const string sql = """
            INSERT INTO alertas_operativas (
                id, sync_status, created_at, updated_at, is_deleted,
                medicion_fermentacion_id, lote_insumo_id, tipo_alerta,
                severidad, mensaje, accion_sugerida, fecha_generacion, atendida
            ) VALUES (
                @id, 'SYNCED', @created_at, @updated_at, @is_deleted,
                @medicion_fermentacion_id, @lote_insumo_id, @tipo_alerta,
                @severidad, @mensaje, @accion_sugerida, @fecha_generacion, @atendida
            )
            ON CONFLICT (id) DO UPDATE SET
                sync_status = 'SYNCED',
                updated_at = EXCLUDED.updated_at,
                is_deleted = EXCLUDED.is_deleted,
                atendida = EXCLUDED.atendida
            WHERE alertas_operativas.updated_at <= EXCLUDED.updated_at;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn, tx);
        cmd.Parameters.AddWithValue("id", id);
        cmd.Parameters.Add(new NpgsqlParameter("created_at", NpgsqlDbType.TimestampTz) { Value = createdAt });
        cmd.Parameters.Add(new NpgsqlParameter("updated_at", NpgsqlDbType.TimestampTz) { Value = updatedAt });
        cmd.Parameters.AddWithValue("is_deleted", isDeleted);
        cmd.Parameters.AddWithValue("medicion_fermentacion_id", (object?)ReadGuid(p, "medicion_fermentacion_id") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("lote_insumo_id", (object?)ReadGuid(p, "lote_insumo_id") ?? DBNull.Value);
        cmd.Parameters.AddWithValue("tipo_alerta", RequireString(p, "tipo_alerta"));
        cmd.Parameters.AddWithValue("severidad", RequireString(p, "severidad"));
        cmd.Parameters.AddWithValue("mensaje", RequireString(p, "mensaje"));
        cmd.Parameters.AddWithValue("accion_sugerida", RequireString(p, "accion_sugerida"));
        cmd.Parameters.Add(new NpgsqlParameter("fecha_generacion", NpgsqlDbType.TimestampTz)
        {
            Value = ReadDateTimeOffset(p, "fecha_generacion") ?? createdAt
        });
        cmd.Parameters.AddWithValue("atendida", ReadBool(p, "atendida") ?? false);
        await cmd.ExecuteNonQueryAsync(cancellationToken);
    }

    private static string RequireString(JsonElement obj, string prop)
        => ReadOptionalString(obj, prop)
           ?? throw new KeyNotFoundException($"El campo '{prop}' es obligatorio en el payload.");

    private static string? ReadOptionalString(JsonElement obj, string prop)
    {
        if (!obj.TryGetProperty(prop, out var el) || el.ValueKind == JsonValueKind.Null)
        {
            return null;
        }
        return el.ValueKind == JsonValueKind.String ? el.GetString() : el.ToString();
    }

    private static Guid RequireGuid(JsonElement obj, string prop)
        => ReadGuid(obj, prop)
           ?? throw new KeyNotFoundException($"El campo UUID '{prop}' es obligatorio en el payload.");

    private static Guid? ReadGuid(JsonElement obj, string prop)
    {
        var raw = ReadOptionalString(obj, prop);
        if (string.IsNullOrWhiteSpace(raw))
        {
            return null;
        }
        return Guid.TryParse(raw, out var parsed)
            ? parsed
            : throw new FormatException($"El campo '{prop}' no es un UUID válido.");
    }

    private static decimal RequireDecimal(JsonElement obj, string prop)
        => ReadDecimal(obj, prop)
           ?? throw new KeyNotFoundException($"El campo numérico '{prop}' es obligatorio en el payload.");

    private static decimal? ReadDecimal(JsonElement obj, string prop)
    {
        if (!obj.TryGetProperty(prop, out var el) || el.ValueKind == JsonValueKind.Null)
        {
            return null;
        }
        if (el.ValueKind == JsonValueKind.Number && el.TryGetDecimal(out var num))
        {
            return num;
        }
        if (el.ValueKind == JsonValueKind.String &&
            decimal.TryParse(el.GetString(), NumberStyles.Float, CultureInfo.InvariantCulture, out var parsed))
        {
            return parsed;
        }
        throw new FormatException($"El campo '{prop}' debe ser numérico.");
    }

    private static int RequireInt(JsonElement obj, string prop)
        => ReadInt(obj, prop)
           ?? throw new KeyNotFoundException($"El campo entero '{prop}' es obligatorio en el payload.");

    private static int? ReadInt(JsonElement obj, string prop)
    {
        if (!obj.TryGetProperty(prop, out var el) || el.ValueKind == JsonValueKind.Null)
        {
            return null;
        }
        if (el.ValueKind == JsonValueKind.Number && el.TryGetInt32(out var num))
        {
            return num;
        }
        if (el.ValueKind == JsonValueKind.String &&
            int.TryParse(el.GetString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var parsed))
        {
            return parsed;
        }
        throw new FormatException($"El campo '{prop}' debe ser entero.");
    }

    private static bool? ReadBool(JsonElement obj, string prop)
    {
        if (!obj.TryGetProperty(prop, out var el) || el.ValueKind == JsonValueKind.Null)
        {
            return null;
        }
        if (el.ValueKind is JsonValueKind.True or JsonValueKind.False)
        {
            return el.GetBoolean();
        }
        if (el.ValueKind == JsonValueKind.Number && el.TryGetInt32(out var intVal))
        {
            return intVal != 0;
        }
        if (el.ValueKind == JsonValueKind.String && bool.TryParse(el.GetString(), out var parsed))
        {
            return parsed;
        }
        throw new FormatException($"El campo '{prop}' debe ser booleano.");
    }

    private static DateTimeOffset? ReadDateTimeOffset(JsonElement obj, string prop)
    {
        if (!obj.TryGetProperty(prop, out var el) || el.ValueKind == JsonValueKind.Null)
        {
            return null;
        }
        if (el.ValueKind == JsonValueKind.String &&
            DateTimeOffset.TryParse(el.GetString(), CultureInfo.InvariantCulture, DateTimeStyles.AssumeUniversal, out var dto))
        {
            return dto.ToUniversalTime();
        }
        if (el.ValueKind == JsonValueKind.Number && el.TryGetInt64(out var unixSeconds))
        {
            return DateTimeOffset.FromUnixTimeSeconds(unixSeconds);
        }
        throw new FormatException($"El campo fecha '{prop}' tiene un formato inválido.");
    }

    private sealed class SyncRejectedException(string code, string message) : Exception(message)
    {
        public string Code { get; } = code;
    }
}
