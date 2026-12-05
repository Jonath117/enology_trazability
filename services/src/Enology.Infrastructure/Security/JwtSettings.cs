using System.Globalization;
using System.Text;
using Microsoft.Extensions.Configuration;

namespace Enology.Infrastructure.Security;

public sealed class JwtSettings
{
    public const string SectionName = "Jwt";
    public const int MinimumSecretKeyBytes = 32;

    public string Issuer { get; set; } = string.Empty;
    public string Audience { get; set; } = string.Empty;
    public string SecretKey { get; set; } = string.Empty;
    public int ExpirationMinutes { get; set; } = 480;

    public void CopyFromConfiguration(IConfiguration configuration)
    {
        ArgumentNullException.ThrowIfNull(configuration);

        Issuer = ReadSetting(configuration, "Jwt:Issuer", "JWT_ISSUER") ?? string.Empty;
        Audience = ReadSetting(configuration, "Jwt:Audience", "JWT_AUDIENCE") ?? string.Empty;
        SecretKey = ReadSetting(configuration, "Jwt:SecretKey", "JWT_SECRET_KEY") ?? string.Empty;

        var expirationRaw = ReadSetting(configuration, "Jwt:ExpirationMinutes", "JWT_EXPIRATION_MINUTES");
        if (int.TryParse(expirationRaw, NumberStyles.Integer, CultureInfo.InvariantCulture, out var parsedMinutes))
        {
            ExpirationMinutes = parsedMinutes;
        }
    }

    public void Validate()
    {
        if (string.IsNullOrWhiteSpace(Issuer))
        {
            throw new InvalidOperationException("La configuración Jwt:Issuer (o JWT_ISSUER) es obligatoria.");
        }

        if (string.IsNullOrWhiteSpace(Audience))
        {
            throw new InvalidOperationException("La configuración Jwt:Audience (o JWT_AUDIENCE) es obligatoria.");
        }

        if (string.IsNullOrWhiteSpace(SecretKey) ||
            Encoding.UTF8.GetByteCount(SecretKey) < MinimumSecretKeyBytes)
        {
            throw new InvalidOperationException(
                $"La configuración Jwt:SecretKey (o JWT_SECRET_KEY) debe tener al menos {MinimumSecretKeyBytes} bytes UTF-8.");
        }

        if (ExpirationMinutes <= 0)
        {
            throw new InvalidOperationException("La configuración Jwt:ExpirationMinutes debe ser mayor que cero.");
        }
    }

    private static string? ReadSetting(IConfiguration configuration, string primaryKey, string envFallbackKey)
    {
        var primary = configuration[primaryKey];
        if (!string.IsNullOrWhiteSpace(primary))
        {
            return primary;
        }

        var fallback = configuration[envFallbackKey];
        return string.IsNullOrWhiteSpace(fallback) ? null : fallback;
    }
}
