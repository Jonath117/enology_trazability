---
name: flutter-offline-mvvm
description: >-
  Guía y reglas estrictas para el desarrollo del cliente móvil Android en Flutter
  (apps/mobile) bajo Clean Architecture Feature-First, MVVM Reactivo (Riverpod),
  Freezed, Drift (SQLite 3 WAL), Transactional Outbox y ergonomía Material Design 3.
---

# Skill: Frontend Flutter Android — Clean Architecture Feature-First + MVVM + Offline-First

## 1. Estructura Obligatoria por Feature
Dentro de `apps/mobile/lib/features/<feature>/`:
- `domain/` (**Puro Dart** — prohibido importar `package:flutter`, `package:drift` o `package:dio`):
  - `entities/`: Clases inmutables con `@freezed`.
  - `rules/`: Motores de Edge Computing puros (`RecepcionValidator`, `FermentationRuleEngine`, `FefoInventoryPolicy`).
  - `repositories/`: Clases abstractas (interfaces).
- `data/`:
  - `models/` y `mappers/`: Conversión explícita entre `Drift Data Classes` / JSON DTOs y `Entities` de dominio.
  - `datasources/`: Acceso a DAOs de **Drift (SQLite WAL)** y endpoints de `Dio` (usado únicamente en login inicial y sincronización).
  - `repositories/`: Implementación concreta aplicando el patrón **Single Source of Truth (SSOT)**: toda escritura guarda en SQLite con `sync_status = 'PENDING'` y encola el evento JSON en `sync_outbox` dentro de la misma `db.transaction(...)`.
- `presentation/`:
  - `state/`: Estado inmutable de vista (`@freezed`).
  - `viewmodels/`: `Notifier` / `AsyncNotifier` de **Riverpod** que orquestan las reglas de dominio y repositorios. Sin widgets ni SQL.
  - `views/` y `widgets/`: `ConsumerWidget` pasivos que solo observan el ViewModel (`ref.watch`) y despachan acciones de usuario.

## 2. Reglas de SQLite Embebido (Drift WAL)
- Habilitar `PRAGMA journal_mode = WAL;` y `PRAGMA foreign_keys = ON;` al abrir `AppDatabase`.
- Toda entidad sincronizable extiende el `Mixin` de columnas comunes (`id` TEXT UUID, `sync_status` TEXT, `created_at` DATETIME, `updated_at` DATETIME, `is_deleted` BOOLEAN).
- Ningún súper-agregado en memoria: las pesadas (`pesadas_recepcion`), mediciones (`mediciones_fermentacion`), trasiegos (`trasiegos_movimientos`), embotellados (`ordenes_embotellado`) y movimientos de inventario (`movimientos_inventario`) se persisten fila por fila en disco inmediatamente (`< 20 ms`).

## 3. Estándar UX/UI de Planta (Material Design 3)
- Áreas táctiles mínimas de **48 × 48 dp** en todos los botones y controles interactivos.
- Alto contraste legible bajo luz solar directa (`>= 400 nits`) y en cava oscura; paleta vino tinto `#5B131E` con semáforos verde `#2E7D32`, ámbar `#F57F17` y rojo `#C62828`.
- Teclados numéricos directos (`TextInputType.numberWithOptions(decimal: true)`) y listas desplegables cerradas precargadas desde SQLite para minimizar escritura manual.

## 4. Pruebas Obligatorias
- Pruebas unitarias en `apps/mobile/test/` para toda regla de `domain/rules/`, ViewModel y repositorio sobre base de datos SQLite en memoria (`NativeDatabase.memory()`).
