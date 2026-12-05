using Enology.Domain.Common;

namespace Enology.Domain.Entities;

/// <summary>
/// Proveedor vitícola y parcela de origen de uva (tabla <c>proveedores_parcelas</c>).
/// </summary>
public sealed class ProveedorParcela : SyncableEntity
{
    public const int MaxProveedorLength = 150;
    public const int MaxCodigoLength = 60;
    public const int MaxUbicacionLength = 200;
    public const int MaxVariedadLength = 80;

    public string NombreProveedor { get; private set; } = string.Empty;
    public string CodigoParcela { get; private set; } = string.Empty;
    public string UbicacionVinedo { get; private set; } = string.Empty;
    public string VariedadPrincipal { get; private set; } = string.Empty;

    private ProveedorParcela()
    {
    }

    private ProveedorParcela(
        Guid? id,
        DateTimeOffset? nowUtc,
        string nombreProveedor,
        string codigoParcela,
        string ubicacionVinedo,
        string variedadPrincipal)
        : base(id, nowUtc)
    {
        NombreProveedor = nombreProveedor;
        CodigoParcela = codigoParcela;
        UbicacionVinedo = ubicacionVinedo;
        VariedadPrincipal = variedadPrincipal;
    }

    public static ProveedorParcela Crear(
        string nombreProveedor,
        string codigoParcela,
        string ubicacionVinedo,
        string variedadPrincipal,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        var proveedorNorm = RequireText(nombreProveedor, "PARCELA_PROVEEDOR_INVALIDO", "El nombre del proveedor", MaxProveedorLength);
        var codigoNorm = RequireText(codigoParcela, "PARCELA_CODIGO_INVALIDO", "El código de parcela", MaxCodigoLength);
        var ubicacionNorm = RequireText(ubicacionVinedo, "PARCELA_UBICACION_INVALIDA", "La ubicación del viñedo", MaxUbicacionLength);
        var variedadNorm = RequireText(variedadPrincipal, "PARCELA_VARIEDAD_INVALIDA", "La variedad principal", MaxVariedadLength);

        return new ProveedorParcela(id, nowUtc, proveedorNorm, codigoNorm, ubicacionNorm, variedadNorm);
    }

    private static string RequireText(string? raw, string code, string label, int maxLen)
    {
        if (string.IsNullOrWhiteSpace(raw))
        {
            throw new DomainException(code, $"{label} es obligatorio.");
        }

        var trimmed = raw.Trim();
        if (trimmed.Length > maxLen)
        {
            throw new DomainException(code, $"{label} no puede exceder {maxLen} caracteres.");
        }

        return trimmed;
    }
}
