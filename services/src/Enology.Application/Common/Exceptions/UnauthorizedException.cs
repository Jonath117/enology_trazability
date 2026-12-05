namespace Enology.Application.Common.Exceptions;

/// <summary>
/// Excepción lanzada cuando las credenciales de autenticación son inválidas o el usuario no está autorizado.
/// </summary>
public sealed class UnauthorizedException(string code, string message) : Exception(message)
{
    public string Code { get; } = code;
}
