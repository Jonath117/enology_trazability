using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Perfil térmico y cinético de fermentación parametrizable por estilo de vino (tabla <c>parametros_fermentacion</c>).
/// </summary>
public sealed class ParametroFermentacion : SyncableEntity
{
    public const int MaxNombrePerfilLength = 120;
    public const decimal MinTemperaturaC = 0m;
    public const decimal MaxTemperaturaC = 45m;
    public const int MinFrecuenciaHoras = 1;
    public const int MaxFrecuenciaHoras = 24;

    public string NombrePerfil { get; private set; } = string.Empty;
    public EstiloVino EstiloVino { get; private set; }
    public decimal TempMinC { get; private set; }
    public decimal TempMaxC { get; private set; }
    public decimal DeltaDensidadMinDiaria { get; private set; }
    public int FrecuenciaMedicionHoras { get; private set; }

    private ParametroFermentacion()
    {
    }

    private ParametroFermentacion(
        Guid? id,
        DateTimeOffset? nowUtc,
        string nombrePerfil,
        EstiloVino estiloVino,
        decimal tempMinC,
        decimal tempMaxC,
        decimal deltaDensidadMinDiaria,
        int frecuenciaMedicionHoras)
        : base(id, nowUtc)
    {
        NombrePerfil = nombrePerfil;
        EstiloVino = estiloVino;
        TempMinC = tempMinC;
        TempMaxC = tempMaxC;
        DeltaDensidadMinDiaria = deltaDensidadMinDiaria;
        FrecuenciaMedicionHoras = frecuenciaMedicionHoras;
    }

    public static ParametroFermentacion Crear(
        string nombrePerfil,
        EstiloVino estiloVino,
        decimal tempMinC,
        decimal tempMaxC,
        decimal deltaDensidadMinDiaria,
        int frecuenciaMedicionHoras,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        var nombreNormalizado = ValidarNombre(nombrePerfil);
        ValidarInvariantes(estiloVino, tempMinC, tempMaxC, deltaDensidadMinDiaria, frecuenciaMedicionHoras);

        return new ParametroFermentacion(
            id,
            nowUtc,
            nombreNormalizado,
            estiloVino,
            tempMinC,
            tempMaxC,
            deltaDensidadMinDiaria,
            frecuenciaMedicionHoras);
    }

    public void Actualizar(
        string nombrePerfil,
        EstiloVino estiloVino,
        decimal tempMinC,
        decimal tempMaxC,
        decimal deltaDensidadMinDiaria,
        int frecuenciaMedicionHoras,
        DateTimeOffset? nowUtc = null)
    {
        var nombreNormalizado = ValidarNombre(nombrePerfil);
        ValidarInvariantes(estiloVino, tempMinC, tempMaxC, deltaDensidadMinDiaria, frecuenciaMedicionHoras);

        NombrePerfil = nombreNormalizado;
        EstiloVino = estiloVino;
        TempMinC = tempMinC;
        TempMaxC = tempMaxC;
        DeltaDensidadMinDiaria = deltaDensidadMinDiaria;
        FrecuenciaMedicionHoras = frecuenciaMedicionHoras;
        Touch(nowUtc);
    }

    private static string ValidarNombre(string? nombrePerfil)
    {
        if (string.IsNullOrWhiteSpace(nombrePerfil))
        {
            throw new DomainException("PERFIL_NOMBRE_INVALIDO", "El nombre del perfil es obligatorio.");
        }

        var trimmed = nombrePerfil.Trim();
        if (trimmed.Length > MaxNombrePerfilLength)
        {
            throw new DomainException(
                "PERFIL_NOMBRE_INVALIDO",
                $"El nombre del perfil no puede exceder {MaxNombrePerfilLength} caracteres.");
        }

        return trimmed;
    }

    private static void ValidarInvariantes(
        EstiloVino estiloVino,
        decimal tempMinC,
        decimal tempMaxC,
        decimal deltaDensidadMinDiaria,
        int frecuenciaMedicionHoras)
    {
        if (!Enum.IsDefined(estiloVino))
        {
            throw new DomainException("PERFIL_ESTILO_INVALIDO", $"El estilo de vino '{estiloVino}' no es válido.");
        }

        if (tempMinC < MinTemperaturaC || tempMinC > MaxTemperaturaC ||
            tempMaxC < MinTemperaturaC || tempMaxC > MaxTemperaturaC)
        {
            throw new DomainException(
                "PERFIL_TEMPERATURA_RANGO_INVALIDO",
                $"Las temperaturas deben encontrarse entre {MinTemperaturaC} °C y {MaxTemperaturaC} °C.");
        }

        if (tempMinC >= tempMaxC)
        {
            throw new DomainException(
                "PERFIL_TEMPERATURA_MIN_MAYOR_MAX",
                "La temperatura mínima debe ser estrictamente menor que la temperatura máxima.");
        }

        if (deltaDensidadMinDiaria <= 0m)
        {
            throw new DomainException(
                "PERFIL_DELTA_DENSIDAD_INVALIDO",
                "La caída mínima diaria de densidad debe ser mayor que cero.");
        }

        if (frecuenciaMedicionHoras < MinFrecuenciaHoras || frecuenciaMedicionHoras > MaxFrecuenciaHoras)
        {
            throw new DomainException(
                "PERFIL_FRECUENCIA_INVALIDA",
                $"La frecuencia de medición debe estar entre {MinFrecuenciaHoras} y {MaxFrecuenciaHoras} horas.");
        }
    }
}
