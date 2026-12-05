# OpenSpec — Sprint 1: Arquitectura Base, Autenticación Offline, Roles y Parametrización

**Jira Sprint:** `PDGSE Sprint 1` (20 Nov – 27 Nov 2026)  
**Épica:** `PDGSE-1` (E01 — Arquitectura Base, Configuración Parametrizable y Sincronización)  
**Historias Cubiertas:** `HU-01 (PDGSE-7)`, `HU-02 (PDGSE-8)`, `HU-03 (PDGSE-9)`

---

## 1. HU-01 (`PDGSE-7`): Iniciar sesión y preparar entorno offline
### Subtareas Jira
- `PDGSE-26` (T01): Configurar SQLite con Drift y entidad sincronizable (`SyncableEntity` + `sync_outbox`).
- `PDGSE-27` (T02): Crear autenticación JWT en ASP.NET Core y tabla `usuarios` en PostgreSQL 16.
- `PDGSE-28` (T03): Implementar login Flutter y almacenamiento seguro de sesión (`flutter_secure_storage`).
- `PDGSE-29` (T04): Crear pruebas unitarias de autenticación local/remota.

### Contrato API
- `POST /api/auth/login`
  - Request: `{ "correo": "string", "password": "string" }`
  - Response `200 OK`: `{ "accessToken": "jwt", "expiresAtUtc": "iso8601", "user": { "id": "uuid", "correo": "string", "nombre": "string", "apellido": "string", "nombreCompleto": "string", "rol": "ENOLOGO_JEFE|OPERARIO", "estado": "ACTIVO|INACTIVO|BLOQUEADO", "requiereCambioPassword": true } }`
  - Response `401 Unauthorized`: `ProblemDetails` si credenciales inválidas o usuario inactivo/bloqueado.
- `GET /api/auth/me` *(requiere Bearer JWT)*
  - Response `200 OK`: `{ "id": "uuid", "correo": "string", "nombre": "string", "rol": "ENOLOGO_JEFE|OPERARIO" }`

### Escenarios de Verificación
1. **Login online exitoso:** Valida hash BCrypt en PostgreSQL, devuelve JWT con claim `role`, guarda sesión y hash local en `Android Keystore` (`flutter_secure_storage`), e inserta/actualiza el usuario en SQLite local.
2. **Reapertura offline (Modo Avión):** Si existe sesión persistida válida en `flutter_secure_storage`, permite entrar al dashboard sin red en `< 50 ms`.
3. **Usuario inactivo:** Rechaza login con `401`.

---

## 2. HU-02 (`PDGSE-8`): Administrar usuarios y roles operativos
### Subtareas Jira
- `PDGSE-30` (T01): Diseñar interfaz de gestión de usuarios.
- `PDGSE-31` (T02): Implementar autorización por roles API `.NET` (`[Authorize(Roles = "ENOLOGO_JEFE")]`) y guardias Flutter.
- `PDGSE-32` (T03): Validar restricciones de permisos por rol.

### Contrato API
- `GET /api/users` *(solo `ENOLOGO_JEFE`)*
- `POST /api/users` *(solo `ENOLOGO_JEFE`)* — crea usuario con `UUID`, `username` único, `password` hasheado con BCrypt y rol.
- `PATCH /api/users/{id}/status` *(solo `ENOLOGO_JEFE`)* — activa o desactiva cuenta sin borrado físico.

### Escenarios de Verificación
1. Un usuario `OPERARIO` recibe `403 Forbidden` al intentar crear/desactivar usuarios y no visualiza opciones administrativas en Flutter.
2. Toda entidad creada en planta registra el `usuario_id` del usuario autenticado.

---

## 3. HU-03 (`PDGSE-9`): Parametrizar perfiles de fermentación y catálogo de recipientes
### Subtareas Jira
- `PDGSE-33` (T01): Crear tablas `recipientes` (con `cantidad_unidades` y `material_roble` según `ADR-008`) y `parametros_fermentacion` en Drift y PostgreSQL 16.
- `PDGSE-34` (T02): Diseñar pantallas de tanques/barricas y perfiles enológicos (`>= 48x48 dp`, Material Design 3).
- `PDGSE-35` (T03): Implementar validaciones de rango y pruebas unitarias.

### Invariantes Verificables
- **`ParametroFermentacion`:** `0.0 <= temp_min_c < temp_max_c <= 45.0`, `delta_densidad_min_diaria > 0`, `frecuencia_medicion_horas ∈ [1, 24]`.
- **`Recipiente`:** `codigo_recipiente` no vacío y único, `cantidad_unidades >= 1` (`1` para tanque de acero o `N` para grupo de barricas), `capacidad_litros > 0`, `0 <= volumen_ocupado_litros <= capacidad_litros`, `material_roble ∈ {ACERO_INOX, ROBLE_FRANCES, ROBLE_AMERICANO, ROBLE_MIXTO}`.
