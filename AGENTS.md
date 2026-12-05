# AGENTS.md — Reglas de Arquitectura y Gobernanza del Repositorio

**Proyecto de Grado:** Sistema de Gestión y Apoyo para la Trazabilidad de los Procesos Enológicos mediante una Arquitectura Móvil *Offline-First* y *Edge Computing*  
**Ámbito:** Bodegas vitivinícolas de la Provincia Florida (Samaipata y Pampagrande), Santa Cruz, Bolivia · Caso de Estudio: **Bodega Uvairenda (Vinos 1750)**.

---

## 1. Reglas Inmutables de Arquitectura (ADRs 001 – 008)

Todo código generado o modificado en este repositorio DEBE respetar estrictamente las siguientes decisiones arquitectónicas:

1. **Estilo Arquitectónico (`ADR-001`):**
   - **Backend (`services/`):** **Clean Architecture** organizada como **Monolito Modular con un único Host WebAPI (`services/api/Enology.Api`)**. Prohibido crear múltiples proyectos WebAPI ejecutables.
   - **Frontend (`apps/mobile/`):** **Clean Architecture Feature-First + MVVM Reactivo** (`Riverpod` + `Freezed` + `Drift SQLite WAL`).
2. **Reglas de Backend `.NET 10` (`ADR-002` y `ADR-003`):**
   - **Rich Domain:** Todas las entidades persistentes heredan de `SyncableEntity` (`Id UUID`, `SyncStatus`, `CreatedAtUtc`, `UpdatedAtUtc`, `IsDeleted`). Propiedades con `private set;` y mutaciones exclusivamente mediante métodos de dominio que validan invariantes.
   - **CQRS + FluentValidation:** Toda escritura entra por `Command` y toda lectura por `Query` vía **MediatR**, pasando por `ValidationBehavior` antes del *Handler*.
   - **Central Package Management (CPM):** Toda versión de paquete NuGet se declara **exclusivamente** en `services/Directory.Packages.props`. Nunca colocar `Version="..."` en un `<PackageReference>` dentro de un `.csproj`.
   - **Base de Datos Única PostgreSQL 16:** Un único `EnologyDbContext` con esquema relacional unificado, `IEntityTypeConfiguration<T>` separado por módulo, claves primarias `UUID v4` (prohibido `SERIAL`/`IDENTITY` en entidades de negocio) y marcas de tiempo en `UTC`.
3. **Reglas de Frontend `Flutter` Android (`ADR-004` y `ADR-007`):**
   - Plataforma objetivo exclusiva: **Android** (`minSdk = 29`, `applicationId = bo.com.enologytraceability.mobile`, compilación ARM64).
   - Separación estricta dentro de cada `lib/features/<modulo>/`:
     - `domain/` (Puro Dart: `entities/`, `rules/`, `repositories/` interfaces — **PROHIBIDO** importar `flutter`, `drift` o `dio`).
     - `data/` (`models/`, `mappers/`, `datasources/`, `repositories/` concretos con patrón **SSOT** sobre SQLite).
     - `presentation/` (`state/`, `viewmodels/` con Riverpod Notifiers, `views/` y `widgets/` pasivos).
   - **Prohibido:** Llamar directamente a `Dio` o a `Drift` desde una `View` o `Widget`.
   - **Ergonomía Material Design 3:** Botones primarios `>= 48 × 48 dp`, alto contraste (`>= 400 nits`), teclados numéricos directos y operación con una sola mano.
4. **Offline-First, Sincronización y Límites de Agregados (`ADR-005` y `ADR-008`):**
   - **15 entidades sincronizables + `sync_outbox` = 16 tablas en SQLite (Drift WAL)** y **15 tablas en PostgreSQL 16**.
   - Toda mutación local debe persistir la entidad con `sync_status = 'PENDING'` e insertar atómicamente el delta JSON en `sync_outbox` dentro de la misma transacción de SQLite.
   - **Agregados pequeños para SQLite embebido:** Solo `RecepcionUva` (`1 *-- 1..* PesadaRecepcion`) es un agregado compuesto. `MedicionFermentacion`, `TrasiegoMovimiento`, `OrdenEmbotellado` y `MovimientoInventario` son **Agregados de Evento Inmutables (`Append-Only`)** referenciados por `UUID` (`lote_vino_id`) para proteger RAM y evitar conflictos offline.
   - **Inventario Transaccional (FEFO):** Nunca sobrescribir saldos absolutos al sincronizar; registrar eventos diferenciales (`cantidad_delta`: `+X` / `-X`). Si un descuento offline deja saldo negativo, **no bloquear al operario**: permitir saldo negativo transitorio con `pendiente_conciliacion = true`.

---

## 2. Flujo de Trabajo (OpenSpec + Jira + Skills)

Antes de implementar cualquier Historia de Usuario (`HU-01` a `HU-19`):
1. Revisar la especificación correspondiente en `openspec/specs/` y los Criterios de Aceptación (`CA`) en Jira (`PDGSE`).
2. Activar las *Skills* relevantes en `.agents/skills/`:
   - `dotnet-clean-cqrs` para cambios en `services/`
   - `flutter-offline-mvvm` para cambios en `apps/mobile/`
   - `enology-domain-rules` para reglas fisicoquímicas, `RB 06`, `RB 14`, fermentación, FEFO y cortes/ensamblajes.
3. Escribir pruebas unitarias (`xUnit` / `flutter_test`) para toda regla de dominio y validar que compilen y pasen antes de marcar la subtarea como `DONE` en Jira.
