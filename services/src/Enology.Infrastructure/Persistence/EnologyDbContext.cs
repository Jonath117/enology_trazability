using System.Reflection;
using Enology.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Enology.Infrastructure.Persistence;

/// <summary>
/// Contexto relacional unificado en PostgreSQL 16 (ADR-003).
/// Todas las configuraciones de tablas se registran por módulo mediante IEntityTypeConfiguration.
/// </summary>
public sealed class EnologyDbContext(DbContextOptions<EnologyDbContext> options) : DbContext(options)
{
    public DbSet<Usuario> Usuarios => Set<Usuario>();
    public DbSet<ParametroFermentacion> ParametrosFermentacion => Set<ParametroFermentacion>();
    public DbSet<Recipiente> Recipientes => Set<Recipiente>();
    public DbSet<ProveedorParcela> ProveedoresParcelas => Set<ProveedorParcela>();
    public DbSet<MuestreoMadurez> MuestreosMadurez => Set<MuestreoMadurez>();
    public DbSet<LoteVino> LotesVino => Set<LoteVino>();
    public DbSet<RecepcionUva> RecepcionesUva => Set<RecepcionUva>();
    public DbSet<PesadaRecepcion> PesadasRecepcion => Set<PesadaRecepcion>();
    public DbSet<MedicionFermentacion> MedicionesFermentacion => Set<MedicionFermentacion>();
    public DbSet<AlertaOperativa> AlertasOperativas => Set<AlertaOperativa>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);
        modelBuilder.ApplyConfigurationsFromAssembly(Assembly.GetExecutingAssembly());
    }
}
