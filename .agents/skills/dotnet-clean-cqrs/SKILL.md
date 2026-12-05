---
name: dotnet-clean-cqrs
description: >-
  Guía y reglas estrictas para implementar funcionalidades en el backend .NET 10
  del proyecto Enology Traceability bajo Clean Architecture, Monolito Modular,
  Rich Domain, CQRS (MediatR), FluentValidation, EF Core 10 (PostgreSQL 16) y
  Central Package Management (Directory.Packages.props).
---

# Skill: Backend .NET 10 — Clean Architecture + CQRS + Rich Domain

## 1. Reglas de Capas (Dependencias unidireccionales)
- `Enology.Domain`: **Cero dependencias externas** (solo .NET BCL). Contiene:
  - `Common/SyncableEntity.cs` (clase abstracta base obligatoria para las 15 entidades sincronizables).
  - Entidades ricas con constructores `private` (para EF Core) + métodos fábrica estáticos `Crear(...)` y métodos de comportamiento que lanzan `DomainException` ante violación de invariantes.
  - Propiedades con `private set;` — nunca `set;` público en entidades de dominio.
- `Enology.Application`: Depende solo de `Enology.Domain`. Organizada por módulos (`Features/Identity`, `Features/HarvestReception`, `Features/Fermentation`, `Features/Inventory`, `Features/Traceability`, `Features/Sync`):
  - Cada caso de uso se implementa como un `record` (`Command` o `Query`) + `Handler` (MediatR) + `AbstractValidator<T>` (FluentValidation).
  - La validación se ejecuta automáticamente mediante `ValidationBehavior<TRequest, TResponse>`.
  - Contratos de persistencia (`IEnologyDbContext` o repositorios específicos) definidos en `Application/Common/Interfaces`.
- `Enology.Infrastructure`: Implementa `EnologyDbContext` (EF Core 10 + Npgsql PostgreSQL 16), configuraciones `IEntityTypeConfiguration<T>` por carpeta de módulo, `JwtTokenGenerator`, `PasswordHasher` (BCrypt) y `SyncProcessor`.
- `Enology.Api`: Único Host ejecutable. Endpoints delgados (Controllers o Minimal APIs agrupadas por módulo) que solo despachan `ISender.Send(...)` y mapean excepciones a `ProblemDetails (RFC 7807)`.

## 2. Central Package Management (CPM)
- **NUNCA** especificar el atributo `Version` dentro de un `.csproj`.
- Para añadir un paquete NuGet:
  1. Agregar `<PackageVersion Include="Paquete" Version="X.Y.Z" />` en `services/Directory.Packages.props`.
  2. Agregar `<PackageReference Include="Paquete" />` en el `.csproj` que lo requiera.

## 3. Reglas de Persistencia PostgreSQL 16
- Todas las claves primarias de entidades sincronizables son `Guid` (`UUID v4`) generadas por el cliente o por `Guid.NewGuid()`. Nunca `SERIAL` o `IDENTITY`.
- Todas las columnas de fecha/hora se almacenan como `timestamp with time zone` (`DateTimeOffset` o `DateTime` UTC).
- Nombres de tablas y columnas en `snake_case` idénticos a los de SQLite (Drift) para mantener simetría 1:1.
- Borrado lógico obligatorio (`is_deleted = false` por defecto con `HasQueryFilter` configurable en Sync).

## 4. Pruebas Obligatorias
- Todo nuevo método de dominio o validador en `Enology.Domain` / `Enology.Application` debe acompañarse de pruebas unitarias en `services/tests/Enology.UnitTests` usando `xUnit` y `FluentAssertions`.
