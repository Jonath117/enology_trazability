namespace Enology.Domain.Common;

/// <summary>
/// Excepción lanzada cuando se viola una invariante de negocio o restricción fisicoquímica en el dominio enológico.
/// </summary>
public sealed class DomainException : Exception
{
    public string Code { get; }

    public DomainException(string code, string message) : base(message)
    {
        Code = code;
    }
}
