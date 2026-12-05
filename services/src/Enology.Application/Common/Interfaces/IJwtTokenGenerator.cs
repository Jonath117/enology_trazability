using Enology.Domain.Entities;

namespace Enology.Application.Common.Interfaces;

public sealed record JwtTokenResult(string AccessToken, DateTimeOffset ExpiresAtUtc);

public interface IJwtTokenGenerator
{
    JwtTokenResult GenerateToken(Usuario usuario);
}
