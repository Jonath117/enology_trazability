# OpenSpec Project Context — Enology Traceability

## Propósito
Sistema móvil Android con arquitectura **Offline-First** y **Mobile Edge Computing** para la trazabilidad de procesos enológicos y control transaccional de inventarios (FEFO) en bodegas vitivinícolas de la Provincia Florida (Samaipata y Pampagrande), Santa Cruz, Bolivia.

## Stack Aprobado
- **Backend:** `.NET 10`, ASP.NET Core (Host único `Enology.Api`), Clean Architecture, Rich Domain, CQRS (`MediatR`), `FluentValidation`, EF Core 10 + `PostgreSQL 16`, Central Package Management (`Directory.Packages.props`).
- **Frontend:** `Flutter` (Android `minSdk 29`, ARM64), Clean Architecture Feature-First, MVVM Reactivo (`Riverpod`), `Freezed`, `Drift` (SQLite 3 WAL), `fl_chart`, `WorkManager`, `flutter_secure_storage`, `Dio`.

## Convenciones de Especificaciones
- Cada Sprint/Historia de Usuario tiene su archivo de especificación en `openspec/specs/`.
- Todas las especificaciones enlazan directamente a su ticket de Jira (`PDGSE-X`) y a los Criterios de Aceptación verificables (`CA-XX`).
- Referencia de ADRs completos: `Obsidian Vault/Proyecto_de_Grado_1/ADRs/ADR-001` a `ADR-008`.
