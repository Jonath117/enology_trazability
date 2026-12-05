using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Recipiente enológico (tanque de acero, grupo de barricas o cuba de hormigón) de la tabla <c>recipientes</c>.
/// </summary>
public sealed class Recipiente : SyncableEntity
{
    public const int MaxCodigoLength = 60;

    public string CodigoRecipiente { get; private set; } = string.Empty;
    public TipoRecipiente Tipo { get; private set; }
    public MaterialRecipiente MaterialRoble { get; private set; }
    public int CantidadUnidades { get; private set; }
    public decimal CapacidadLitros { get; private set; }
    public decimal VolumenOcupadoLitros { get; private set; }
    public EstadoRecipiente Estado { get; private set; }

    private Recipiente()
    {
    }

    private Recipiente(
        Guid? id,
        DateTimeOffset? nowUtc,
        string codigoRecipiente,
        TipoRecipiente tipo,
        MaterialRecipiente materialRoble,
        int cantidadUnidades,
        decimal capacidadLitros,
        decimal volumenOcupadoLitros,
        EstadoRecipiente estado)
        : base(id, nowUtc)
    {
        CodigoRecipiente = codigoRecipiente;
        Tipo = tipo;
        MaterialRoble = materialRoble;
        CantidadUnidades = cantidadUnidades;
        CapacidadLitros = capacidadLitros;
        VolumenOcupadoLitros = volumenOcupadoLitros;
        Estado = estado;
    }

    public static Recipiente Crear(
        string codigoRecipiente,
        TipoRecipiente tipo,
        MaterialRecipiente materialRoble,
        int cantidadUnidades,
        decimal capacidadLitros,
        decimal volumenOcupadoLitros = 0m,
        EstadoRecipiente estado = EstadoRecipiente.Disponible,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        var codigoNormalizado = ValidarCodigo(codigoRecipiente);

        if (!Enum.IsDefined(tipo))
        {
            throw new DomainException("RECIPIENTE_TIPO_INVALIDO", $"El tipo de recipiente '{tipo}' no es válido.");
        }

        if (!Enum.IsDefined(materialRoble))
        {
            throw new DomainException("RECIPIENTE_MATERIAL_INVALIDO", $"El material '{materialRoble}' no es válido.");
        }

        if (!Enum.IsDefined(estado))
        {
            throw new DomainException("RECIPIENTE_ESTADO_INVALIDO", $"El estado '{estado}' no es válido.");
        }

        if (cantidadUnidades < 1)
        {
            throw new DomainException(
                "RECIPIENTE_UNIDADES_INVALIDAS",
                "La cantidad de unidades del recipiente debe ser al menos 1.");
        }

        if (capacidadLitros <= 0m)
        {
            throw new DomainException(
                "RECIPIENTE_CAPACIDAD_INVALIDA",
                "La capacidad en litros debe ser mayor que cero.");
        }

        ValidarVolumen(volumenOcupadoLitros, capacidadLitros);

        return new Recipiente(
            id,
            nowUtc,
            codigoNormalizado,
            tipo,
            materialRoble,
            cantidadUnidades,
            capacidadLitros,
            volumenOcupadoLitros,
            estado);
    }

    public void ActualizarVolumenOcupado(decimal nuevoVolumenLitros, DateTimeOffset? nowUtc = null)
    {
        ValidarVolumen(nuevoVolumenLitros, CapacidadLitros);
        VolumenOcupadoLitros = nuevoVolumenLitros;
        Estado = nuevoVolumenLitros > 0m ? EstadoRecipiente.Ocupado : EstadoRecipiente.Disponible;
        Touch(nowUtc);
    }

    public void CambiarEstado(EstadoRecipiente nuevoEstado, DateTimeOffset? nowUtc = null)
    {
        if (!Enum.IsDefined(nuevoEstado))
        {
            throw new DomainException("RECIPIENTE_ESTADO_INVALIDO", $"El estado '{nuevoEstado}' no es válido.");
        }

        Estado = nuevoEstado;
        Touch(nowUtc);
    }

    private static string ValidarCodigo(string? codigo)
    {
        if (string.IsNullOrWhiteSpace(codigo))
        {
            throw new DomainException("RECIPIENTE_CODIGO_INVALIDO", "El código del recipiente es obligatorio.");
        }

        var trimmed = codigo.Trim();
        if (trimmed.Length > MaxCodigoLength)
        {
            throw new DomainException(
                "RECIPIENTE_CODIGO_INVALIDO",
                $"El código del recipiente no puede exceder {MaxCodigoLength} caracteres.");
        }

        return trimmed;
    }

    private static void ValidarVolumen(decimal volumenOcupadoLitros, decimal capacidadLitros)
    {
        if (volumenOcupadoLitros < 0m || volumenOcupadoLitros > capacidadLitros)
        {
            throw new DomainException(
                "RECIPIENTE_VOLUMEN_INVALIDO",
                "El volumen ocupado debe estar entre 0 y la capacidad total del recipiente.");
        }
    }
}
