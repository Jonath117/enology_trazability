namespace Enology.Application.Common.Exceptions;

/// <summary>
/// Excepción lanzada cuando existe un conflicto de unicidad o estado al persistir un recurso.
/// </summary>
public sealed class ConflictException(string code, string message) : Exception(message)
{
    public string Code { get; } = code;
}
