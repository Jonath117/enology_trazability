using Enology.Application.Common.Interfaces;
using Enology.Infrastructure.Persistence;
using Enology.Infrastructure.Persistence.Repositories;
using Enology.Infrastructure.Security;
using Enology.Infrastructure.Sync;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;

namespace Enology.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        var connectionString = configuration.GetConnectionString("DefaultConnection")
            ?? "Host=localhost;Port=5432;Database=enology_dev;Username=enology_admin;Password=enology_dev_password_change_me";

        services.AddDbContext<EnologyDbContext>(options =>
            options.UseNpgsql(connectionString));

        services.Configure<JwtSettings>(options =>
            options.CopyFromConfiguration(configuration));

        services.AddSingleton(TimeProvider.System);
        services.AddScoped<IUsuarioRepository, UsuarioRepository>();
        services.AddScoped<IParametroFermentacionRepository, ParametroFermentacionRepository>();
        services.AddScoped<IRecipienteRepository, RecipienteRepository>();
        services.AddScoped<IProveedorParcelaRepository, ProveedorParcelaRepository>();
        services.AddScoped<IMuestreoMadurezRepository, MuestreoMadurezRepository>();
        services.AddScoped<IRecepcionUvaRepository, RecepcionUvaRepository>();
        services.AddScoped<ILoteVinoRepository, LoteVinoRepository>();
        services.AddScoped<IMedicionFermentacionRepository, MedicionFermentacionRepository>();
        services.AddScoped<IAlertaOperativaRepository, AlertaOperativaRepository>();
        services.AddScoped<ISyncProcessor, PostgresSyncProcessor>();
        services.AddSingleton<IPasswordHasher, BCryptPasswordHasher>();
        services.AddSingleton<IJwtTokenGenerator, JwtTokenGenerator>();

        return services;
    }
}
