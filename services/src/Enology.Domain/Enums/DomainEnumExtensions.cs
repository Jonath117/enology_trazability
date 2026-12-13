using Enology.Domain.Common;

namespace Enology.Domain.Enums;

public static class DomainEnumExtensions
{
    public static string ToDatabaseValue(this SyncStatus status) => status switch
    {
        SyncStatus.Pending => "PENDING",
        SyncStatus.Synced => "SYNCED",
        _ => throw new DomainException("ENUM_SYNC_STATUS_INVALIDO", $"Estado de sincronización no reconocido: {status}.")
    };

    public static SyncStatus ParseSyncStatus(string value) => value switch
    {
        "PENDING" => SyncStatus.Pending,
        "SYNCED" => SyncStatus.Synced,
        _ => throw new DomainException("ENUM_SYNC_STATUS_INVALIDO", $"Valor de estado de sincronización inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this RolUsuario rol) => rol switch
    {
        RolUsuario.Operario => "OPERARIO",
        RolUsuario.EnologoJefe => "ENOLOGO_JEFE",
        _ => throw new DomainException("USUARIO_ROL_INVALIDO", $"Rol de usuario no reconocido: {rol}.")
    };

    public static RolUsuario ParseRolUsuario(string value) => value switch
    {
        "OPERARIO" => RolUsuario.Operario,
        "ENOLOGO_JEFE" => RolUsuario.EnologoJefe,
        _ => throw new DomainException("USUARIO_ROL_INVALIDO", $"Valor de rol de usuario inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this EstadoUsuario estado) => estado switch
    {
        EstadoUsuario.Activo => "ACTIVO",
        EstadoUsuario.Inactivo => "INACTIVO",
        EstadoUsuario.Bloqueado => "BLOQUEADO",
        _ => throw new DomainException("USUARIO_ESTADO_INVALIDO", $"Estado de usuario no reconocido: {estado}.")
    };

    public static EstadoUsuario ParseEstadoUsuario(string value) => value switch
    {
        "ACTIVO" => EstadoUsuario.Activo,
        "INACTIVO" => EstadoUsuario.Inactivo,
        "BLOQUEADO" => EstadoUsuario.Bloqueado,
        _ => throw new DomainException("USUARIO_ESTADO_INVALIDO", $"Valor de estado de usuario inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this EstiloVino estilo) => estilo switch
    {
        EstiloVino.Blanco => "BLANCO",
        EstiloVino.Rosado => "ROSADO",
        EstiloVino.TintoJoven => "TINTO_JOVEN",
        EstiloVino.TintoCrianza => "TINTO_CRIANZA",
        EstiloVino.Espumoso => "ESPUMOSO",
        EstiloVino.DulceNatural => "DULCE_NATURAL",
        _ => throw new DomainException("PERFIL_ESTILO_INVALIDO", $"Estilo de vino no reconocido: {estilo}.")
    };

    public static EstiloVino ParseEstiloVino(string value) => value switch
    {
        "BLANCO" => EstiloVino.Blanco,
        "ROSADO" => EstiloVino.Rosado,
        "TINTO_JOVEN" => EstiloVino.TintoJoven,
        "TINTO_CRIANZA" => EstiloVino.TintoCrianza,
        "ESPUMOSO" => EstiloVino.Espumoso,
        "DULCE_NATURAL" => EstiloVino.DulceNatural,
        _ => throw new DomainException("PERFIL_ESTILO_INVALIDO", $"Valor de estilo de vino inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this TipoRecipiente tipo) => tipo switch
    {
        TipoRecipiente.TanqueAcero => "TANQUE_ACERO",
        TipoRecipiente.GrupoBarricas => "GRUPO_BARRICAS",
        TipoRecipiente.CubaHormigon => "CUBA_HORMIGON",
        _ => throw new DomainException("RECIPIENTE_TIPO_INVALIDO", $"Tipo de recipiente no reconocido: {tipo}.")
    };

    public static TipoRecipiente ParseTipoRecipiente(string value) => value switch
    {
        "TANQUE_ACERO" => TipoRecipiente.TanqueAcero,
        "GRUPO_BARRICAS" => TipoRecipiente.GrupoBarricas,
        "CUBA_HORMIGON" => TipoRecipiente.CubaHormigon,
        _ => throw new DomainException("RECIPIENTE_TIPO_INVALIDO", $"Valor de tipo de recipiente inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this MaterialRecipiente material) => material switch
    {
        MaterialRecipiente.AceroInox => "ACERO_INOX",
        MaterialRecipiente.RobleFrances => "ROBLE_FRANCES",
        MaterialRecipiente.RobleAmericano => "ROBLE_AMERICANO",
        MaterialRecipiente.RobleMixto => "ROBLE_MIXTO",
        _ => throw new DomainException("RECIPIENTE_MATERIAL_INVALIDO", $"Material de recipiente no reconocido: {material}.")
    };

    public static MaterialRecipiente ParseMaterialRecipiente(string value) => value switch
    {
        "ACERO_INOX" => MaterialRecipiente.AceroInox,
        "ROBLE_FRANCES" => MaterialRecipiente.RobleFrances,
        "ROBLE_AMERICANO" => MaterialRecipiente.RobleAmericano,
        "ROBLE_MIXTO" => MaterialRecipiente.RobleMixto,
        _ => throw new DomainException("RECIPIENTE_MATERIAL_INVALIDO", $"Valor de material de recipiente inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this EstadoRecipiente estado) => estado switch
    {
        EstadoRecipiente.Disponible => "DISPONIBLE",
        EstadoRecipiente.Ocupado => "OCUPADO",
        EstadoRecipiente.EnLimpieza => "EN_LIMPIEZA",
        EstadoRecipiente.Mantenimiento => "MANTENIMIENTO",
        _ => throw new DomainException("RECIPIENTE_ESTADO_INVALIDO", $"Estado de recipiente no reconocido: {estado}.")
    };

    public static EstadoRecipiente ParseEstadoRecipiente(string value) => value switch
    {
        "DISPONIBLE" => EstadoRecipiente.Disponible,
        "OCUPADO" => EstadoRecipiente.Ocupado,
        "EN_LIMPIEZA" => EstadoRecipiente.EnLimpieza,
        "MANTENIMIENTO" => EstadoRecipiente.Mantenimiento,
        _ => throw new DomainException("RECIPIENTE_ESTADO_INVALIDO", $"Valor de estado de recipiente inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this ModoPesajeBalanza modo) => modo switch
    {
        ModoPesajeBalanza.BalanzaTaradaNeto => "BALANZA_TARADA_NETO",
        ModoPesajeBalanza.PesoBrutoMenosTara => "PESO_BRUTO_MENOS_TARA",
        _ => throw new DomainException("RECEPCION_MODO_PESAJE_INVALIDO", $"Modo de pesaje no reconocido: {modo}.")
    };

    public static ModoPesajeBalanza ParseModoPesajeBalanza(string value) => value switch
    {
        "BALANZA_TARADA_NETO" => ModoPesajeBalanza.BalanzaTaradaNeto,
        "PESO_BRUTO_MENOS_TARA" => ModoPesajeBalanza.PesoBrutoMenosTara,
        _ => throw new DomainException("RECEPCION_MODO_PESAJE_INVALIDO", $"Valor de modo de pesaje inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this TipoContenedorPesaje tipo) => tipo switch
    {
        TipoContenedorPesaje.CajaEstandar => "CAJA_ESTANDAR",
        TipoContenedorPesaje.TachoTrasvase => "TACHO_TRASVASE",
        TipoContenedorPesaje.Otro => "OTRO",
        _ => throw new DomainException("RECEPCION_CONTENEDOR_INVALIDO", $"Tipo de contenedor no reconocido: {tipo}.")
    };

    public static TipoContenedorPesaje ParseTipoContenedorPesaje(string value) => value switch
    {
        "CAJA_ESTANDAR" => TipoContenedorPesaje.CajaEstandar,
        "TACHO_TRASVASE" => TipoContenedorPesaje.TachoTrasvase,
        "OTRO" => TipoContenedorPesaje.Otro,
        _ => throw new DomainException("RECEPCION_CONTENEDOR_INVALIDO", $"Valor de tipo de contenedor inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this EstadoRecepcion estado) => estado switch
    {
        EstadoRecepcion.EnPesaje => "EN_PESAJE",
        EstadoRecepcion.Cerrada => "CERRADA",
        _ => throw new DomainException("RECEPCION_ESTADO_INVALIDO", $"Estado de recepción no reconocido: {estado}.")
    };

    public static EstadoRecepcion ParseEstadoRecepcion(string value) => value switch
    {
        "EN_PESAJE" => EstadoRecepcion.EnPesaje,
        "CERRADA" => EstadoRecepcion.Cerrada,
        _ => throw new DomainException("RECEPCION_ESTADO_INVALIDO", $"Valor de estado de recepción inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this EtapaEnologica etapa) => etapa switch
    {
        EtapaEnologica.Recepcion => "RECEPCION",
        EtapaEnologica.Prefermentacion => "PREFERMENTACION",
        EtapaEnologica.Fermentacion => "FERMENTACION",
        EtapaEnologica.Clarificacion => "CLARIFICACION",
        EtapaEnologica.Crianza => "CRIANZA",
        EtapaEnologica.Embotellado => "EMBOTELLADO",
        _ => throw new DomainException("LOTE_ETAPA_INVALIDA", $"Etapa enológica no reconocida: {etapa}.")
    };

    public static EtapaEnologica ParseEtapaEnologica(string value) => value switch
    {
        "RECEPCION" => EtapaEnologica.Recepcion,
        "PREFERMENTACION" => EtapaEnologica.Prefermentacion,
        "FERMENTACION" => EtapaEnologica.Fermentacion,
        "CLARIFICACION" => EtapaEnologica.Clarificacion,
        "CRIANZA" => EtapaEnologica.Crianza,
        "EMBOTELLADO" => EtapaEnologica.Embotellado,
        _ => throw new DomainException("LOTE_ETAPA_INVALIDA", $"Valor de etapa enológica inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this TipoAlerta tipo) => tipo switch
    {
        TipoAlerta.TemperaturaAlta => "TEMPERATURA_ALTA",
        TipoAlerta.TemperaturaBaja => "TEMPERATURA_BAJA",
        TipoAlerta.EstancamientoDensidad => "ESTANCAMIENTO_DENSIDAD",
        TipoAlerta.InsumoProximoVencer => "INSUMO_PROXIMO_VENCER",
        TipoAlerta.InsumoVencido => "INSUMO_VENCIDO",
        TipoAlerta.StockCritico => "STOCK_CRITICO",
        _ => throw new DomainException("ALERTA_TIPO_INVALIDO", $"Tipo de alerta no reconocido: {tipo}.")
    };

    public static TipoAlerta ParseTipoAlerta(string value) => value switch
    {
        "TEMPERATURA_ALTA" => TipoAlerta.TemperaturaAlta,
        "TEMPERATURA_BAJA" => TipoAlerta.TemperaturaBaja,
        "ESTANCAMIENTO_DENSIDAD" => TipoAlerta.EstancamientoDensidad,
        "INSUMO_PROXIMO_VENCER" => TipoAlerta.InsumoProximoVencer,
        "INSUMO_VENCIDO" => TipoAlerta.InsumoVencido,
        "STOCK_CRITICO" => TipoAlerta.StockCritico,
        _ => throw new DomainException("ALERTA_TIPO_INVALIDO", $"Valor de tipo de alerta inválido: '{value}'.")
    };

    public static string ToDatabaseValue(this SeveridadAlerta severidad) => severidad switch
    {
        SeveridadAlerta.Info => "INFO",
        SeveridadAlerta.Advertencia => "ADVERTENCIA",
        SeveridadAlerta.Critica => "CRITICA",
        _ => throw new DomainException("ALERTA_SEVERIDAD_INVALIDA", $"Severidad de alerta no reconocida: {severidad}.")
    };

    public static SeveridadAlerta ParseSeveridadAlerta(string value) => value switch
    {
        "INFO" => SeveridadAlerta.Info,
        "ADVERTENCIA" => SeveridadAlerta.Advertencia,
        "CRITICA" => SeveridadAlerta.Critica,
        _ => throw new DomainException("ALERTA_SEVERIDAD_INVALIDA", $"Valor de severidad de alerta inválido: '{value}'.")
    };
}
