using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Enology.Application.Common.Interfaces;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;

namespace Enology.Infrastructure.Security;

public sealed class JwtTokenGenerator(
    IOptions<JwtSettings> jwtOptions,
    TimeProvider timeProvider) : IJwtTokenGenerator
{
    public JwtTokenResult GenerateToken(Usuario usuario)
    {
        ArgumentNullException.ThrowIfNull(usuario);

        var settings = jwtOptions.Value;
        settings.Validate();

        var nowUtc = timeProvider.GetUtcNow();
        var expiresAtUtc = nowUtc.AddMinutes(settings.ExpirationMinutes);

        var claims = new Claim[]
        {
            new(JwtRegisteredClaimNames.Sub, usuario.Id.ToString()),
            new(JwtRegisteredClaimNames.Email, usuario.Correo),
            new(JwtRegisteredClaimNames.Name, usuario.NombreCompleto),
            new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString()),
            new("role", usuario.Rol.ToDatabaseValue())
        };

        var keyBytes = Encoding.UTF8.GetBytes(settings.SecretKey);
        var signingKey = new SymmetricSecurityKey(keyBytes);
        var credentials = new SigningCredentials(signingKey, SecurityAlgorithms.HmacSha256);

        var jwt = new JwtSecurityToken(
            issuer: settings.Issuer,
            audience: settings.Audience,
            claims: claims,
            notBefore: nowUtc.UtcDateTime,
            expires: expiresAtUtc.UtcDateTime,
            signingCredentials: credentials);

        var token = new JwtSecurityTokenHandler().WriteToken(jwt);
        return new JwtTokenResult(token, expiresAtUtc);
    }
}
