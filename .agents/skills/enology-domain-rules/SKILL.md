---
name: enology-domain-rules
description: >-
  Catálogo autoritativo de invariantes fisicoquímicas, normativa boliviana (Ley 774,
  IBNORCA NB 322001/322002, OIV), límites de Agregados DDD y reglas operativas de
  las planillas reales de Bodega Uvairenda (RB 06, Fermentación, Barricas, RB 14).
---

# Skill: Reglas e Invariantes del Dominio Enológico (ADR-008)

## 1. Rangos Fisicoquímicos Duros (Hard Constraints — OIV / IBNORCA NB 322002)
Bloquear en el borde (Flutter) y validar en el backend (.NET FluentValidation / Rich Domain):
- **pH:** `2.00 <= pH <= 5.00`
- **Sólidos Solubles (°Brix):** `5.0 <= brix <= 35.0`
- **Densidad del mosto/vino (g/L):** `985.0 <= densidad <= 1150.0`
- **Temperatura de fermentación (°C):** `0.0 <= temperatura <= 45.0`
- **Perfil térmico parametrizable:** `0.0 <= temp_min_c < temp_max_c <= 45.0` y `delta_densidad_min_diaria > 0`
- **Acidez Total (g/L):** `acidez_total > 0`
- **Vino Terminado (Planilla RB 14):**
  - `5.0 <= grado_alcoholico_final <= 22.0`
  - `2.00 <= ph_final <= 5.00`
  - `0.0 <= so2_libre_final_mgl <= so2_total_final_mgl`
  - `acidez_volatil_final_gl >= 0` y `azucar_residual_final_gl >= 0`

## 2. Reglas Operativas Confirmadas en Planta (Planillas Reales)
1. **Recepción y Pesaje por Tandas (`RB 06` — Agregado `RecepcionUva *-- PesadaRecepcion`):**
   - Modos de balanza: `BALANZA_TARADA_NETO` (ej. 2 cajas plásticas estándar de `2.70 kg` o 1 tacho de trasvase de `~8.00 kg` ya tarados en balanza física) y `PESO_BRUTO_MENOS_TARA` (`peso_bruto_kg > tara_aplicada_kg >= 0`).
   - Totales calculados exclusivamente por la raíz del agregado: `peso_neto_total_kg = Σ(pesadas.peso_neto_kg)`, nunca editables manualmente.
2. **Fermentación en el Borde (`LoteVino` y `MedicionFermentacion`):**
   - `LoteVino` guarda `rendimiento_mosto_litros` y correcciones iniciales (`correccion_azucar_gl`, `correccion_acidez_gl`).
   - `MedicionFermentacion` incluye `frio_activado` (switch *S/Frío*) y `fecha_medicion` editable hacia atrás (registros retroactivos).
   - **Soft Constraint:** Advertencia de confirmación si la densidad ingresada sube abruptamente frente a la lectura inmediatamente anterior en fermentación activa.
   - **Alertas críticas (< 20 ms):** `temperatura_c > temp_max_c` (estrés térmico), `temperatura_c < temp_min_c` (inhibición de levaduras) o caída de densidad en 24–48 h menor a `delta_densidad_min_diaria` mientras `densidad_gl > 1005.0` (posible parada fermentativa).
3. **Barricas y Cortes/Ensamblajes (`Recipiente` y `TrasiegoMovimiento`):**
   - `Recipiente` soporta `cantidad_unidades` (`1` para tanque o `N` para grupo de barricas) y `material_roble` (`ACERO_INOX`, `ROBLE_FRANCES`, `ROBLE_AMERICANO`, `ROBLE_MIXTO`).
   - `TrasiegoMovimiento` soporta `TRASIEGO_SIMPLE`, `CORTE_ENSAMBLAJE` (mezcla de 2+ lotes ej. Trivarietal / 20% Tannat mediante `lote_vino_destino_id != lote_vino_origen_id` y `porcentaje_corte`) y `DIVISION_LOTE`.
   - Trazabilidad inversa (`HU-19`) utiliza `WITH RECURSIVE` tanto en SQLite 3 como en PostgreSQL 16.
4. **Inventario Transaccional FEFO (`MovimientoInventario`):**
   - Conversión obligatoria a unidad base (`G`, `ML`, `UNIDAD`).
   - Selección prioritaria por menor `fecha_vencimiento` (FEFO) con alerta ≤ 30 días o vencido.
   - **Nunca bloquear dosificaciones offline:** si `cantidad_disponible < 0`, permitir saldo negativo transitorio con `pendiente_conciliacion = true`.
