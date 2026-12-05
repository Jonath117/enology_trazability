using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Enology.Domain.Entities;
using Enology.Domain.Enums;
using Enology.Infrastructure.Security;
using FluentAssertions;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;
using Xunit;

namespace Enology.UnitTests.Infrastructure;

public sealed class SecurityTests
{
    private const string ValidSecretKey = "UNIT_TEST_SECRET_KEY_ENOLOGY_TRACEABILITY_2026_LONG_ENOUGH";

    [Fact]
    public void BCryptPasswordHasher_DebeHashearYVerificarCorrectamente()
    {
        var hasher = new BCryptPasswordHasher();

        var hash = hasher.Hash("Vino1750!");

        hash.Should().NotBeNullOrWhiteSpace();
        hash.Should().NotBe("Vino1750!");
        hasher.Verify("Vino1750!", hash).Should().BeTrue();
        hasher.Verify("Incorrecta!", hash).Should().BeFalse();
        hasher.Verify("", hash).Should().BeFalse();
        hasher.Verify("Vino1750!", "hash-malformado").Should().BeFalse();
    }

    [Theory]
    [InlineData(RolUsuario.EnologoJefe, "ENOLOGO_JEFE")]
    [InlineData(RolUsuario.Operario, "OPERARIO")]
    public void JwtTokenGenerator_DebeEmitirTokenValidoConClaimsCanonicosYExpiracionDeterministica(
        RolUsuario rol,
        string expectedRoleClaim)
    {
        var fixedNow = new DateTimeOffset(2026, 12, 1, 15, 0, 0, TimeSpan.Zero);
        var settings = new JwtSettings
        {
            Issuer = "Enology.Api",
            Audience = "Enology.Mobile",
            SecretKey = ValidSecretKey,
            ExpirationMinutes = 120
        };
        var generator = new JwtTokenGenerator(
            Options.Create(settings),
            new FakeTimeProvider(fixedNow));

        var usuario = Usuario.Crear(
            "Mateo",
            "Flores",
            "mateo.flores@uvairenda.bo",
            "$2a$11$hash",
            rol,
            nowUtc: fixedNow);

        var result = generator.GenerateToken(usuario);

        result.ExpiresAtUtc.Should().Be(fixedNow.AddMinutes(120));
        result.AccessToken.Should().NotBeNullOrWhiteSpace();

        var handler = new JwtSecurityTokenHandler { MapInboundClaims = false };
        var validationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidIssuer = settings.Issuer,
            ValidateAudience = true,
            ValidAudience = settings.Audience,
            ValidateIssuerSigningKey = true,
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(settings.SecretKey)),
            ValidateLifetime = true,
            LifetimeValidator = (notBefore, expires, _, _) =>
                expires.HasValue && expires.Value > fixedNow.UtcDateTime &&
                (!notBefore.HasValue || notBefore.Value <= fixedNow.UtcDateTime),
            NameClaimType = JwtRegisteredClaimNames.Sub,
            RoleClaimType = "role"
        };

        var principal = handler.ValidateToken(result.AccessToken, validationParameters, out var validatedToken);

        validatedToken.Should().BeOfType<JwtSecurityToken>();
        principal.FindFirst(JwtRegisteredClaimNames.Sub)?.Value.Should().Be(usuario.Id.ToString());
        principal.FindFirst(JwtRegisteredClaimNames.Email)?.Value.Should().Be("mateo.flores@uvairenda.bo");
        principal.FindFirst(JwtRegisteredClaimNames.Name)?.Value.Should().Be("Mateo Flores");
        principal.FindFirst("role")?.Value.Should().Be(expectedRoleClaim);
        principal.IsInRole(expectedRoleClaim).Should().BeTrue();
    }

    [Theory]
    [InlineData("", "Enology.Mobile", ValidSecretKey, 60)]
    [InlineData("Enology.Api", "", ValidSecretKey, 60)]
    [InlineData("Enology.Api", "Enology.Mobile", "clave-muy-corta", 60)]
    [InlineData("Enology.Api", "Enology.Mobile", ValidSecretKey, 0)]
    public void JwtSettings_Validate_DebeRechazarConfiguracionInvalida(
        string issuer,
        string audience,
        string secretKey,
        int expirationMinutes)
    {
        var settings = new JwtSettings
        {
            Issuer = issuer,
            Audience = audience,
            SecretKey = secretKey,
            ExpirationMinutes = expirationMinutes
        };

        var act = () => settings.Validate();

        act.Should().Throw<InvalidOperationException>();
    }

    private sealed class FakeTimeProvider(DateTimeOffset utcNow) : TimeProvider
    {
        public override DateTimeOffset GetUtcNow() => utcNow;
    }
}
