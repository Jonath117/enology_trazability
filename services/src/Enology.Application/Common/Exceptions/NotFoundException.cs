namespace Enology.Application.Common.Exceptions;

/// <summary>
/// Excepción lanzada cuando no se encuentra la entidad solicitada.
/// </summary>
public sealed class NotFoundException(string code, string message) : Exception(message)
{
    public string Code { get; } = code;
}
