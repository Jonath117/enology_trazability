# Enology Traceability — Sistema Móvil Offline-First de Trazabilidad Enológica e Inventarios

**Proyecto de Grado — Licenciatura en Ingeniería de Software (UCB Santa Cruz, Bolivia)**  
**Autor:** Jonathan Enzo Rocha Contreras  
**Ámbito:** Bodegas vitivinícolas de Samaipata y Pampagrande, Provincia Florida, Santa Cruz, Bolivia (Caso de Estudio: *Bodega Uvairenda — Vinos 1750*).

---

## Estructura del Monorepo

```text
enology-traceability/
├── .agents/skills/        # Skills especializadas para desarrollo asistido por IA
├── openspec/              # Especificaciones funcionales (Spec-Driven Development)
├── contracts/             # Contratos JSON / OpenAPI de sincronización Push/Pull
├── docs/                  # Documentación técnica y evidencias del Capítulo IV
├── infra/                 # Docker Compose (PostgreSQL 16 + entornos) y .env.example
├── apps/
│   └── mobile/            # Aplicación Android en Flutter (Clean Arch Feature-First + MVVM + Drift SQLite WAL)
└── services/              # Backend .NET 10 (Clean Architecture Monolito Modular + CQRS + CPM)
    ├── Directory.Build.props
    ├── Directory.Packages.props
    ├── Enology.sln
    ├── api/               # Enology.Api (Host único WebAPI)
    ├── src/
    │   ├── Enology.Domain/
    │   ├── Enology.Application/
    │   └── Enology.Infrastructure/
    └── tests/
        └── Enology.UnitTests/
```

---

## Arranque Rápido en Desarrollo Local

### 1. Base de datos PostgreSQL 16 (Docker)
```powershell
Copy-Item infra\.env.example infra\.env
docker compose -f infra/compose.yml up -d
```

### 2. Backend (.NET 10 + Central Package Management)
```powershell
cd services
dotnet restore Enology.sln
dotnet build Enology.sln
dotnet test Enology.sln
dotnet run --project api/Enology.Api.csproj
```

### 3. Aplicación Móvil (Flutter Android — `minSdk 29`, ARM64)
```powershell
cd apps/mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter run
```
