-- =============================================================================
-- Enology Traceability — Esquema Inicial PostgreSQL 16
-- Referencias: ADR-003, ADR-005, ADR-008 | Normativa OIV / IBNORCA NB 322002
-- Alcance: 17 tablas totales (15 entidades sincronizables + 2 server-only)
-- Reglas clave:
--   * Identificadores UUID v4 generados por cliente o servidor (sin SERIAL/IDENTITY)
--   * Timestamps UTC (TIMESTAMPTZ) y nombres en snake_case simetricos con Drift
--   * Soft delete logico (is_deleted) en todas las entidades sincronizables
--   * Saldo negativo transitorio permitido en inventario FEFO (offline-first)
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- -----------------------------------------------------------------------------
-- 1. SEGURIDAD, USUARIOS Y ACCESO BYOD (usuarios + 2 tablas server-only)
-- -----------------------------------------------------------------------------

CREATE TABLE usuarios (
    id                       UUID         PRIMARY KEY,
    sync_status              VARCHAR(20)  NOT NULL DEFAULT 'SYNCED',
    created_at               TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    is_deleted               BOOLEAN      NOT NULL DEFAULT FALSE,
    nombre                   VARCHAR(100) NOT NULL,
    apellido                 VARCHAR(100) NOT NULL,
    correo                   VARCHAR(180) NOT NULL UNIQUE,
    password_hash            VARCHAR(255) NOT NULL,
    rol                      VARCHAR(30)  NOT NULL,
    estado                   VARCHAR(20)  NOT NULL DEFAULT 'ACTIVO',
    requiere_cambio_password BOOLEAN      NOT NULL DEFAULT TRUE,
    password_updated_at      TIMESTAMPTZ  NULL,

    CONSTRAINT ck_usuarios_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_usuarios_rol         CHECK (rol IN ('OPERARIO', 'ENOLOGO_JEFE')),
    CONSTRAINT ck_usuarios_estado      CHECK (estado IN ('ACTIVO', 'INACTIVO', 'BLOQUEADO'))
);

-- <<server-only>>: No se replica en SQLite movil
CREATE TABLE dispositivos_autorizados (
    id                         UUID         PRIMARY KEY,
    usuario_id                 UUID         NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    identificador_instalacion  VARCHAR(128) NOT NULL,
    nombre_dispositivo         VARCHAR(150) NOT NULL,
    plataforma                 VARCHAR(40)  NOT NULL DEFAULT 'ANDROID',
    estado                     VARCHAR(20)  NOT NULL DEFAULT 'AUTORIZADO',
    ultima_validacion_online   TIMESTAMPTZ  NOT NULL,
    autorizacion_offline_hasta TIMESTAMPTZ  NOT NULL,
    created_at                 TIMESTAMPTZ  NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_dispositivos_usuario_instalacion UNIQUE (usuario_id, identificador_instalacion),
    CONSTRAINT ck_dispositivos_estado              CHECK (estado IN ('AUTORIZADO', 'REVOCADO', 'EXPIRADO')),
    CONSTRAINT ck_dispositivos_ventana_offline     CHECK (autorizacion_offline_hasta >= ultima_validacion_online)
);

-- <<server-only>>: No se replica en SQLite movil
CREATE TABLE sesiones (
    id                 UUID         PRIMARY KEY,
    usuario_id         UUID         NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    dispositivo_id     UUID         NOT NULL REFERENCES dispositivos_autorizados(id) ON DELETE RESTRICT,
    refresh_token_hash VARCHAR(255) NOT NULL UNIQUE,
    fecha_expiracion   TIMESTAMPTZ  NOT NULL,
    fecha_revocacion   TIMESTAMPTZ  NULL,
    ultimo_uso_at      TIMESTAMPTZ  NULL,
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW(),

    CONSTRAINT ck_sesiones_expiracion CHECK (fecha_expiracion > created_at),
    CONSTRAINT ck_sesiones_revocacion CHECK (fecha_revocacion IS NULL OR fecha_revocacion >= created_at)
);

-- -----------------------------------------------------------------------------
-- 2. PROVEEDORES, PARCELAS Y PARAMETRIZACION ENOLOGICA
-- -----------------------------------------------------------------------------

CREATE TABLE proveedores_parcelas (
    id                 UUID         PRIMARY KEY,
    sync_status        VARCHAR(20)  NOT NULL DEFAULT 'SYNCED',
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    is_deleted         BOOLEAN      NOT NULL DEFAULT FALSE,
    nombre_proveedor   VARCHAR(150) NOT NULL,
    codigo_parcela     VARCHAR(60)  NOT NULL UNIQUE,
    ubicacion_vinedo   VARCHAR(200) NOT NULL,
    variedad_principal VARCHAR(80)  NOT NULL,

    CONSTRAINT ck_proveedores_parcelas_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED'))
);

CREATE TABLE muestreos_madurez (
    id                   UUID         PRIMARY KEY,
    sync_status          VARCHAR(20)  NOT NULL DEFAULT 'SYNCED',
    created_at           TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    is_deleted           BOOLEAN      NOT NULL DEFAULT FALSE,
    proveedor_parcela_id UUID         NOT NULL REFERENCES proveedores_parcelas(id) ON DELETE RESTRICT,
    usuario_id           UUID         NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    fecha_muestreo       TIMESTAMPTZ  NOT NULL,
    variedad_uva         VARCHAR(80)  NOT NULL,
    grados_brix          NUMERIC(5,2) NOT NULL,
    ph                   NUMERIC(4,2) NOT NULL,
    acidez_total_gl      NUMERIC(6,2) NOT NULL,
    estado_sanitario     VARCHAR(120) NOT NULL,
    autorizado_cosecha   BOOLEAN      NOT NULL DEFAULT FALSE,
    observaciones        TEXT         NULL,

    CONSTRAINT ck_muestreos_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_muestreos_brix        CHECK (grados_brix >= 5.0 AND grados_brix <= 35.0),
    CONSTRAINT ck_muestreos_ph          CHECK (ph >= 2.00 AND ph <= 5.00),
    CONSTRAINT ck_muestreos_acidez      CHECK (acidez_total_gl > 0)
);

CREATE TABLE parametros_fermentacion (
    id                        UUID         PRIMARY KEY,
    sync_status               VARCHAR(20)  NOT NULL DEFAULT 'SYNCED',
    created_at                TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at                TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    is_deleted                BOOLEAN      NOT NULL DEFAULT FALSE,
    nombre_perfil             VARCHAR(120) NOT NULL UNIQUE,
    estilo_vino               VARCHAR(30)  NOT NULL,
    temp_min_c                NUMERIC(5,2) NOT NULL,
    temp_max_c                NUMERIC(5,2) NOT NULL,
    delta_densidad_min_diaria NUMERIC(6,2) NOT NULL,
    frecuencia_medicion_horas INTEGER      NOT NULL,

    CONSTRAINT ck_param_ferm_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_param_ferm_estilo      CHECK (estilo_vino IN ('BLANCO', 'ROSADO', 'TINTO_JOVEN', 'TINTO_CRIANZA', 'ESPUMOSO', 'DULCE_NATURAL')),
    CONSTRAINT ck_param_ferm_temp_min    CHECK (temp_min_c >= 0.0 AND temp_min_c <= 45.0),
    CONSTRAINT ck_param_ferm_temp_max    CHECK (temp_max_c >= 0.0 AND temp_max_c <= 45.0),
    CONSTRAINT ck_param_ferm_temp_rango  CHECK (temp_min_c < temp_max_c),
    CONSTRAINT ck_param_ferm_delta_dens  CHECK (delta_densidad_min_diaria > 0),
    CONSTRAINT ck_param_ferm_frecuencia  CHECK (frecuencia_medicion_horas >= 1 AND frecuencia_medicion_horas <= 24)
);

CREATE TABLE recipientes (
    id                     UUID          PRIMARY KEY,
    sync_status            VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at             TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted             BOOLEAN       NOT NULL DEFAULT FALSE,
    codigo_recipiente      VARCHAR(60)   NOT NULL UNIQUE,
    tipo                   VARCHAR(30)   NOT NULL,
    material_roble         VARCHAR(30)   NOT NULL,
    cantidad_unidades      INTEGER       NOT NULL DEFAULT 1,
    capacidad_litros       NUMERIC(10,2) NOT NULL,
    volumen_ocupado_litros NUMERIC(10,2) NOT NULL DEFAULT 0,
    estado                 VARCHAR(20)   NOT NULL DEFAULT 'DISPONIBLE',

    CONSTRAINT ck_recipientes_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_recipientes_tipo        CHECK (tipo IN ('TANQUE_ACERO', 'GRUPO_BARRICAS', 'CUBA_HORMIGON')),
    CONSTRAINT ck_recipientes_material    CHECK (material_roble IN ('ACERO_INOX', 'ROBLE_FRANCES', 'ROBLE_AMERICANO', 'ROBLE_MIXTO')),
    CONSTRAINT ck_recipientes_unidades    CHECK (cantidad_unidades >= 1),
    CONSTRAINT ck_recipientes_capacidad   CHECK (capacidad_litros > 0),
    CONSTRAINT ck_recipientes_volumen     CHECK (volumen_ocupado_litros >= 0 AND volumen_ocupado_litros <= capacidad_litros),
    CONSTRAINT ck_recipientes_estado      CHECK (estado IN ('DISPONIBLE', 'OCUPADO', 'EN_LIMPIEZA', 'MANTENIMIENTO'))
);

-- -----------------------------------------------------------------------------
-- 3. LOTES DE VINO, RECEPCION DE UVA Y PESADAS (RB 06)
-- -----------------------------------------------------------------------------

CREATE TABLE lotes_vino (
    id                        UUID          PRIMARY KEY,
    sync_status               VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at                TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at                TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted                BOOLEAN       NOT NULL DEFAULT FALSE,
    parametro_fermentacion_id UUID          NOT NULL REFERENCES parametros_fermentacion(id) ON DELETE RESTRICT,
    recipiente_actual_id      UUID          NULL REFERENCES recipientes(id) ON DELETE RESTRICT,
    codigo_lote               VARCHAR(60)   NOT NULL,
    anio_campana              INTEGER       NOT NULL,
    variedad_uva              VARCHAR(80)   NOT NULL,
    etapa_actual              VARCHAR(30)   NOT NULL,
    rendimiento_mosto_litros  NUMERIC(10,2) NOT NULL DEFAULT 0,
    correccion_azucar_gl      NUMERIC(6,2)  NOT NULL DEFAULT 0,
    correccion_acidez_gl      NUMERIC(6,2)  NOT NULL DEFAULT 0,
    volumen_actual_litros     NUMERIC(10,2) NOT NULL,
    fecha_inicio              TIMESTAMPTZ   NOT NULL,

    CONSTRAINT uq_lotes_vino_codigo_campana UNIQUE (codigo_lote, anio_campana),
    CONSTRAINT ck_lotes_vino_sync_status  CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_lotes_vino_campana      CHECK (anio_campana >= 2000 AND anio_campana <= 2100),
    CONSTRAINT ck_lotes_vino_etapa        CHECK (etapa_actual IN ('RECEPCION', 'PREFERMENTACION', 'FERMENTACION', 'CLARIFICACION', 'CRIANZA', 'EMBOTELLADO')),
    CONSTRAINT ck_lotes_vino_rendimiento  CHECK (rendimiento_mosto_litros >= 0),
    CONSTRAINT ck_lotes_vino_corr_azucar  CHECK (correccion_azucar_gl >= 0),
    CONSTRAINT ck_lotes_vino_corr_acidez  CHECK (correccion_acidez_gl >= 0),
    CONSTRAINT ck_lotes_vino_volumen      CHECK (volumen_actual_litros >= 0)
);

CREATE TABLE recepciones_uva (
    id                             UUID          PRIMARY KEY,
    sync_status                    VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at                     TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at                     TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted                     BOOLEAN       NOT NULL DEFAULT FALSE,
    proveedor_parcela_id           UUID          NOT NULL REFERENCES proveedores_parcelas(id) ON DELETE RESTRICT,
    muestreo_madurez_id            UUID          NULL REFERENCES muestreos_madurez(id) ON DELETE RESTRICT,
    lote_vino_id                   UUID          NULL REFERENCES lotes_vino(id) ON DELETE RESTRICT,
    usuario_id                     UUID          NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    fecha_recepcion                TIMESTAMPTZ   NOT NULL,
    variedad_uva                   VARCHAR(80)   NOT NULL,
    modo_pesaje                    VARCHAR(30)   NOT NULL,
    tipo_contenedor                VARCHAR(30)   NOT NULL,
    tara_referencia_contenedor_kg  NUMERIC(8,3)  NOT NULL DEFAULT 0,
    cantidad_unidades_totales      INTEGER       NOT NULL DEFAULT 0,
    peso_bruto_total_kg            NUMERIC(10,3) NOT NULL DEFAULT 0,
    tara_total_kg                  NUMERIC(10,3) NOT NULL DEFAULT 0,
    peso_neto_total_kg             NUMERIC(10,3) NOT NULL DEFAULT 0,
    brix_ingreso                   NUMERIC(5,2)  NULL,
    ph_ingreso                     NUMERIC(4,2)  NULL,
    acidez_ingreso_gl              NUMERIC(6,2)  NULL,
    estado_sanitario               VARCHAR(120)  NULL,
    estado                         VARCHAR(20)   NOT NULL DEFAULT 'EN_PESAJE',

    CONSTRAINT ck_recepciones_sync_status   CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_recepciones_modo_pesaje   CHECK (modo_pesaje IN ('BALANZA_TARADA_NETO', 'PESO_BRUTO_MENOS_TARA')),
    CONSTRAINT ck_recepciones_contenedor    CHECK (tipo_contenedor IN ('CAJA_ESTANDAR', 'TACHO_TRASVASE', 'OTRO')),
    CONSTRAINT ck_recepciones_tara_ref      CHECK (tara_referencia_contenedor_kg >= 0),
    CONSTRAINT ck_recepciones_unidades      CHECK (cantidad_unidades_totales >= 0),
    CONSTRAINT ck_recepciones_bruto_total   CHECK (peso_bruto_total_kg >= 0),
    CONSTRAINT ck_recepciones_tara_total    CHECK (tara_total_kg >= 0),
    CONSTRAINT ck_recepciones_neto_total    CHECK (peso_neto_total_kg >= 0),
    CONSTRAINT ck_recepciones_bruto_ge_tara CHECK (peso_bruto_total_kg >= tara_total_kg),
    CONSTRAINT ck_recepciones_neto_le_bruto CHECK (peso_neto_total_kg <= peso_bruto_total_kg),
    CONSTRAINT ck_recepciones_brix          CHECK (brix_ingreso IS NULL OR (brix_ingreso >= 5.0 AND brix_ingreso <= 35.0)),
    CONSTRAINT ck_recepciones_ph            CHECK (ph_ingreso IS NULL OR (ph_ingreso >= 2.00 AND ph_ingreso <= 5.00)),
    CONSTRAINT ck_recepciones_acidez        CHECK (acidez_ingreso_gl IS NULL OR acidez_ingreso_gl > 0),
    CONSTRAINT ck_recepciones_cierre_req    CHECK (estado <> 'CERRADA' OR (brix_ingreso IS NOT NULL AND ph_ingreso IS NOT NULL)),
    CONSTRAINT ck_recepciones_estado        CHECK (estado IN ('EN_PESAJE', 'CERRADA'))
);

-- Composicion fuerte de RecepcionUva (1 *-- 1..*)
CREATE TABLE pesadas_recepcion (
    id                 UUID          PRIMARY KEY,
    sync_status        VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at         TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted         BOOLEAN       NOT NULL DEFAULT FALSE,
    recepcion_uva_id   UUID          NOT NULL REFERENCES recepciones_uva(id) ON DELETE CASCADE,
    numero_pesada      INTEGER       NOT NULL,
    unidades_en_pesada INTEGER       NOT NULL,
    peso_bruto_kg      NUMERIC(10,3) NOT NULL,
    tara_aplicada_kg   NUMERIC(10,3) NOT NULL DEFAULT 0,
    peso_neto_kg       NUMERIC(10,3) NOT NULL,
    fecha_pesada       TIMESTAMPTZ   NOT NULL,

    CONSTRAINT uq_pesadas_recepcion_numero  UNIQUE (recepcion_uva_id, numero_pesada),
    CONSTRAINT ck_pesadas_sync_status       CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_pesadas_numero            CHECK (numero_pesada >= 1),
    CONSTRAINT ck_pesadas_unidades          CHECK (unidades_en_pesada >= 1),
    CONSTRAINT ck_pesadas_bruto             CHECK (peso_bruto_kg > 0),
    CONSTRAINT ck_pesadas_tara              CHECK (tara_aplicada_kg >= 0),
    CONSTRAINT ck_pesadas_neto              CHECK (peso_neto_kg > 0),
    CONSTRAINT ck_pesadas_bruto_gt_tara     CHECK (peso_bruto_kg > tara_aplicada_kg),
    CONSTRAINT ck_pesadas_consistencia_neto CHECK (ABS(peso_neto_kg - (peso_bruto_kg - tara_aplicada_kg)) <= 0.01)
);

-- -----------------------------------------------------------------------------
-- 4. FERMENTACION, TRASIEGOS Y EMBOTELLADO (Append-Only Event Aggregates)
-- -----------------------------------------------------------------------------

CREATE TABLE mediciones_fermentacion (
    id                 UUID         PRIMARY KEY,
    sync_status        VARCHAR(20)  NOT NULL DEFAULT 'SYNCED',
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    is_deleted         BOOLEAN      NOT NULL DEFAULT FALSE,
    lote_vino_id       UUID         NOT NULL REFERENCES lotes_vino(id) ON DELETE RESTRICT,
    usuario_id         UUID         NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    fecha_medicion     TIMESTAMPTZ  NOT NULL,
    temperatura_c      NUMERIC(5,2) NOT NULL,
    densidad_gl        NUMERIC(6,2) NOT NULL,
    frio_activado      BOOLEAN      NOT NULL DEFAULT FALSE,
    ph_laboratorio     NUMERIC(4,2) NULL,
    acidez_total_gl    NUMERIC(6,2) NULL,
    acidez_volatil_gl  NUMERIC(6,2) NULL,
    azucar_residual_gl NUMERIC(6,2) NULL,
    observaciones      TEXT         NULL,

    CONSTRAINT ck_med_ferm_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_med_ferm_temp        CHECK (temperatura_c >= 0.0 AND temperatura_c <= 45.0),
    CONSTRAINT ck_med_ferm_densidad    CHECK (densidad_gl >= 985.0 AND densidad_gl <= 1150.0),
    CONSTRAINT ck_med_ferm_ph          CHECK (ph_laboratorio IS NULL OR (ph_laboratorio >= 2.00 AND ph_laboratorio <= 5.00)),
    CONSTRAINT ck_med_ferm_acidez_tot  CHECK (acidez_total_gl IS NULL OR acidez_total_gl > 0),
    CONSTRAINT ck_med_ferm_acidez_vol  CHECK (acidez_volatil_gl IS NULL OR acidez_volatil_gl >= 0),
    CONSTRAINT ck_med_ferm_azucar_res  CHECK (azucar_residual_gl IS NULL OR azucar_residual_gl >= 0)
);

CREATE TABLE trasiegos_movimientos (
    id                       UUID          PRIMARY KEY,
    sync_status              VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at               TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted               BOOLEAN       NOT NULL DEFAULT FALSE,
    lote_vino_origen_id      UUID          NOT NULL REFERENCES lotes_vino(id) ON DELETE RESTRICT,
    lote_vino_destino_id     UUID          NULL REFERENCES lotes_vino(id) ON DELETE RESTRICT,
    recipiente_origen_id     UUID          NOT NULL REFERENCES recipientes(id) ON DELETE RESTRICT,
    recipiente_destino_id    UUID          NOT NULL REFERENCES recipientes(id) ON DELETE RESTRICT,
    usuario_id               UUID          NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    tipo_operacion           VARCHAR(30)   NOT NULL,
    fecha_movimiento         TIMESTAMPTZ   NOT NULL,
    volumen_trasegado_litros NUMERIC(10,2) NOT NULL,
    merma_litros             NUMERIC(10,2) NOT NULL DEFAULT 0,
    porcentaje_corte         NUMERIC(5,2)  NULL,
    motivo_operacion         VARCHAR(250)  NOT NULL,

    CONSTRAINT ck_trasiegos_sync_status      CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_trasiegos_tipo_operacion   CHECK (tipo_operacion IN ('TRASIEGO_SIMPLE', 'CORTE_ENSAMBLAJE', 'DIVISION_LOTE')),
    CONSTRAINT ck_trasiegos_volumen          CHECK (volumen_trasegado_litros > 0),
    CONSTRAINT ck_trasiegos_merma            CHECK (merma_litros >= 0),
    CONSTRAINT ck_trasiegos_porcentaje_corte CHECK (porcentaje_corte IS NULL OR (porcentaje_corte > 0 AND porcentaje_corte <= 100)),
    CONSTRAINT ck_trasiegos_corte_destino    CHECK (tipo_operacion <> 'CORTE_ENSAMBLAJE' OR (lote_vino_destino_id IS NOT NULL AND lote_vino_destino_id <> lote_vino_origen_id)),
    CONSTRAINT ck_trasiegos_division_destino CHECK (tipo_operacion <> 'DIVISION_LOTE' OR (lote_vino_destino_id IS NOT NULL AND lote_vino_destino_id <> lote_vino_origen_id))
);

CREATE TABLE ordenes_embotellado (
    id                         UUID          PRIMARY KEY,
    sync_status                VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at                 TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at                 TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted                 BOOLEAN       NOT NULL DEFAULT FALSE,
    lote_vino_id               UUID          NOT NULL REFERENCES lotes_vino(id) ON DELETE RESTRICT,
    usuario_id                 UUID          NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    codigo_lote_embotellado    VARCHAR(60)   NOT NULL UNIQUE,
    fecha_embotellado          TIMESTAMPTZ   NOT NULL,
    volumen_envasado_litros    NUMERIC(10,2) NOT NULL,
    botellas_producidas        INTEGER       NOT NULL,
    merma_botellas             INTEGER       NOT NULL DEFAULT 0,
    merma_corchos              INTEGER       NOT NULL DEFAULT 0,
    grado_alcoholico_final     NUMERIC(5,2)  NOT NULL,
    ph_final                   NUMERIC(4,2)  NOT NULL,
    acidez_total_final_gl      NUMERIC(6,2)  NOT NULL,
    acidez_volatil_final_gl    NUMERIC(6,2)  NOT NULL,
    azucar_residual_final_gl   NUMERIC(6,2)  NOT NULL,
    so2_libre_final_mgl        NUMERIC(6,2)  NOT NULL,
    so2_total_final_mgl        NUMERIC(6,2)  NOT NULL,

    CONSTRAINT ck_embotellado_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_embotellado_volumen     CHECK (volumen_envasado_litros > 0),
    CONSTRAINT ck_embotellado_botellas    CHECK (botellas_producidas > 0),
    CONSTRAINT ck_embotellado_merma_bot   CHECK (merma_botellas >= 0),
    CONSTRAINT ck_embotellado_merma_cor   CHECK (merma_corchos >= 0),
    CONSTRAINT ck_embotellado_alcohol     CHECK (grado_alcoholico_final >= 5.0 AND grado_alcoholico_final <= 22.0),
    CONSTRAINT ck_embotellado_ph          CHECK (ph_final >= 2.00 AND ph_final <= 5.00),
    CONSTRAINT ck_embotellado_acidez_tot  CHECK (acidez_total_final_gl > 0),
    CONSTRAINT ck_embotellado_acidez_vol  CHECK (acidez_volatil_final_gl >= 0),
    CONSTRAINT ck_embotellado_azucar_res  CHECK (azucar_residual_final_gl >= 0),
    CONSTRAINT ck_embotellado_so2_libre   CHECK (so2_libre_final_mgl >= 0),
    CONSTRAINT ck_embotellado_so2_total   CHECK (so2_total_final_mgl >= 0),
    CONSTRAINT ck_embotellado_so2_orden   CHECK (so2_libre_final_mgl <= so2_total_final_mgl)
);

-- -----------------------------------------------------------------------------
-- 5. INVENTARIO TRANSACCIONAL FEFO Y ALERTAS EN EL BORDE
-- -----------------------------------------------------------------------------

CREATE TABLE insumos_catalogo (
    id                     UUID          PRIMARY KEY,
    sync_status            VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at             TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted             BOOLEAN       NOT NULL DEFAULT FALSE,
    nombre_insumo          VARCHAR(150)  NOT NULL UNIQUE,
    categoria              VARCHAR(30)   NOT NULL,
    unidad_base            VARCHAR(15)   NOT NULL,
    stock_minimo_alerta    NUMERIC(12,3) NOT NULL DEFAULT 0,
    -- Saldo negativo transitorio permitido por conciliacion offline FEFO (ADR-008)
    saldo_actual_calculado NUMERIC(12,3) NOT NULL DEFAULT 0,

    CONSTRAINT ck_insumos_sync_status  CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_insumos_categoria    CHECK (categoria IN ('ADITIVO_QUIMICO', 'MATERIAL_SECO')),
    CONSTRAINT ck_insumos_unidad_base  CHECK (unidad_base IN ('G', 'ML', 'UNIDAD')),
    CONSTRAINT ck_insumos_stock_minimo CHECK (stock_minimo_alerta >= 0)
);

CREATE TABLE lotes_insumo (
    id                    UUID          PRIMARY KEY,
    sync_status           VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at            TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted            BOOLEAN       NOT NULL DEFAULT FALSE,
    insumo_catalogo_id    UUID          NOT NULL REFERENCES insumos_catalogo(id) ON DELETE RESTRICT,
    codigo_lote_proveedor VARCHAR(80)   NOT NULL,
    fecha_ingreso         TIMESTAMPTZ   NOT NULL,
    fecha_vencimiento     DATE          NULL,
    cantidad_inicial      NUMERIC(12,3) NOT NULL,
    -- Saldo negativo transitorio permitido en operaciones offline (ADR-008)
    cantidad_disponible   NUMERIC(12,3) NOT NULL,

    CONSTRAINT uq_lotes_insumo_proveedor  UNIQUE (insumo_catalogo_id, codigo_lote_proveedor),
    CONSTRAINT ck_lotes_insumo_sync       CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_lotes_insumo_cant_ini   CHECK (cantidad_inicial > 0)
);

CREATE TABLE movimientos_inventario (
    id                     UUID          PRIMARY KEY,
    sync_status            VARCHAR(20)   NOT NULL DEFAULT 'SYNCED',
    created_at             TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    is_deleted             BOOLEAN       NOT NULL DEFAULT FALSE,
    lote_insumo_id         UUID          NOT NULL REFERENCES lotes_insumo(id) ON DELETE RESTRICT,
    lote_vino_id           UUID          NULL REFERENCES lotes_vino(id) ON DELETE RESTRICT,
    orden_embotellado_id   UUID          NULL REFERENCES ordenes_embotellado(id) ON DELETE RESTRICT,
    usuario_id             UUID          NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
    fecha_movimiento       TIMESTAMPTZ   NOT NULL,
    tipo_movimiento        VARCHAR(30)   NOT NULL,
    etapa_aplicacion       VARCHAR(30)   NULL,
    cantidad_delta         NUMERIC(12,3) NOT NULL,
    pendiente_conciliacion BOOLEAN       NOT NULL DEFAULT FALSE,
    motivo_observacion     TEXT          NULL,

    CONSTRAINT ck_mov_inv_sync_status     CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_mov_inv_tipo            CHECK (tipo_movimiento IN ('ENTRADA_COMPRA', 'SALIDA_DOSIFICACION', 'SALIDA_EMBOTELLADO', 'AJUSTE_CONCILIACION', 'BAJA_MERMA', 'BAJA_CADUCIDAD')),
    CONSTRAINT ck_mov_inv_etapa           CHECK (etapa_aplicacion IS NULL OR etapa_aplicacion IN ('RECEPCION', 'PREFERMENTACION', 'FERMENTACION', 'CLARIFICACION', 'CRIANZA', 'EMBOTELLADO')),
    CONSTRAINT ck_mov_inv_delta_no_cero   CHECK (cantidad_delta <> 0),
    CONSTRAINT ck_mov_inv_req_embotellado CHECK (tipo_movimiento <> 'SALIDA_EMBOTELLADO' OR orden_embotellado_id IS NOT NULL),
    CONSTRAINT ck_mov_inv_req_dosificacion CHECK (tipo_movimiento <> 'SALIDA_DOSIFICACION' OR lote_vino_id IS NOT NULL)
);

CREATE TABLE alertas_operativas (
    id                       UUID        PRIMARY KEY,
    sync_status              VARCHAR(20) NOT NULL DEFAULT 'SYNCED',
    created_at               TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    is_deleted               BOOLEAN     NOT NULL DEFAULT FALSE,
    medicion_fermentacion_id UUID        NULL REFERENCES mediciones_fermentacion(id) ON DELETE RESTRICT,
    lote_insumo_id           UUID        NULL REFERENCES lotes_insumo(id) ON DELETE RESTRICT,
    tipo_alerta              VARCHAR(35) NOT NULL,
    severidad                VARCHAR(20) NOT NULL,
    mensaje                  TEXT        NOT NULL,
    accion_sugerida          TEXT        NOT NULL,
    fecha_generacion         TIMESTAMPTZ NOT NULL,
    atendida                 BOOLEAN     NOT NULL DEFAULT FALSE,

    CONSTRAINT ck_alertas_sync_status CHECK (sync_status IN ('PENDING', 'SYNCED')),
    CONSTRAINT ck_alertas_tipo        CHECK (tipo_alerta IN ('TEMPERATURA_ALTA', 'TEMPERATURA_BAJA', 'ESTANCAMIENTO_DENSIDAD', 'INSUMO_PROXIMO_VENCER', 'INSUMO_VENCIDO', 'STOCK_CRITICO')),
    CONSTRAINT ck_alertas_severidad   CHECK (severidad IN ('INFO', 'ADVERTENCIA', 'CRITICA')),
    CONSTRAINT ck_alertas_origen      CHECK ((medicion_fermentacion_id IS NOT NULL) <> (lote_insumo_id IS NOT NULL))
);

-- -----------------------------------------------------------------------------
-- 6. INDICES ESTRATEGICOS (FEFO, TRAZABILIDAD RECURSIVA, SINCRONIZACION DELTA)
-- -----------------------------------------------------------------------------

-- Busqueda case-insensitive de correo y control de acceso BYOD
CREATE UNIQUE INDEX ix_usuarios_correo_lower
    ON usuarios (LOWER(correo))
    WHERE is_deleted = FALSE;

CREATE INDEX ix_dispositivos_usuario_estado
    ON dispositivos_autorizados (usuario_id, estado);

CREATE INDEX ix_sesiones_activas_usuario
    ON sesiones (usuario_id, dispositivo_id, fecha_expiracion)
    WHERE fecha_revocacion IS NULL;

-- Recepcion y muestreos
CREATE INDEX ix_muestreos_parcela_fecha
    ON muestreos_madurez (proveedor_parcela_id, fecha_muestreo DESC);

CREATE INDEX ix_recepciones_parcela_fecha
    ON recepciones_uva (proveedor_parcela_id, fecha_recepcion DESC);

CREATE INDEX ix_recepciones_lote_vino
    ON recepciones_uva (lote_vino_id)
    WHERE lote_vino_id IS NOT NULL;

CREATE INDEX ix_pesadas_recepcion_id
    ON pesadas_recepcion (recepcion_uva_id, numero_pesada);

-- Fermentacion y trazabilidad inversa (WITH RECURSIVE en lotes/trasiegos)
CREATE INDEX ix_lotes_vino_etapa_campana
    ON lotes_vino (etapa_actual, anio_campana DESC)
    WHERE is_deleted = FALSE;

CREATE INDEX ix_mediciones_lote_fecha
    ON mediciones_fermentacion (lote_vino_id, fecha_medicion DESC);

CREATE INDEX ix_trasiegos_origen_fecha
    ON trasiegos_movimientos (lote_vino_origen_id, fecha_movimiento DESC);

CREATE INDEX ix_trasiegos_destino_fecha
    ON trasiegos_movimientos (lote_vino_destino_id, fecha_movimiento DESC)
    WHERE lote_vino_destino_id IS NOT NULL;

CREATE INDEX ix_ordenes_embotellado_lote
    ON ordenes_embotellado (lote_vino_id, fecha_embotellado DESC);

-- Inventario FEFO y conciliacion offline
CREATE INDEX ix_lotes_insumo_fefo
    ON lotes_insumo (insumo_catalogo_id, fecha_vencimiento ASC NULLS LAST)
    WHERE is_deleted = FALSE;

CREATE INDEX ix_mov_inv_lote_insumo_fecha
    ON movimientos_inventario (lote_insumo_id, fecha_movimiento DESC);

CREATE INDEX ix_mov_inv_lote_vino
    ON movimientos_inventario (lote_vino_id, fecha_movimiento DESC)
    WHERE lote_vino_id IS NOT NULL;

CREATE INDEX ix_mov_inv_orden_embotellado
    ON movimientos_inventario (orden_embotellado_id)
    WHERE orden_embotellado_id IS NOT NULL;

CREATE INDEX ix_mov_inv_pendiente_conciliacion
    ON movimientos_inventario (fecha_movimiento DESC)
    WHERE pendiente_conciliacion = TRUE AND is_deleted = FALSE;

-- Alertas operativas activas
CREATE INDEX ix_alertas_pendientes_severidad
    ON alertas_operativas (atendida, severidad, fecha_generacion DESC)
    WHERE is_deleted = FALSE;

-- Sincronizacion incremental pull por updated_at
CREATE INDEX ix_usuarios_updated_at             ON usuarios (updated_at);
CREATE INDEX ix_proveedores_parcelas_updated_at ON proveedores_parcelas (updated_at);
CREATE INDEX ix_muestreos_madurez_updated_at    ON muestreos_madurez (updated_at);
CREATE INDEX ix_param_ferm_updated_at           ON parametros_fermentacion (updated_at);
CREATE INDEX ix_recipientes_updated_at          ON recipientes (updated_at);
CREATE INDEX ix_lotes_vino_updated_at           ON lotes_vino (updated_at);
CREATE INDEX ix_recepciones_uva_updated_at      ON recepciones_uva (updated_at);
CREATE INDEX ix_pesadas_recepcion_updated_at    ON pesadas_recepcion (updated_at);
CREATE INDEX ix_med_ferm_updated_at             ON mediciones_fermentacion (updated_at);
CREATE INDEX ix_trasiegos_updated_at            ON trasiegos_movimientos (updated_at);
CREATE INDEX ix_embotellado_updated_at          ON ordenes_embotellado (updated_at);
CREATE INDEX ix_insumos_catalogo_updated_at     ON insumos_catalogo (updated_at);
CREATE INDEX ix_lotes_insumo_updated_at         ON lotes_insumo (updated_at);
CREATE INDEX ix_mov_inv_updated_at              ON movimientos_inventario (updated_at);
CREATE INDEX ix_alertas_updated_at              ON alertas_operativas (updated_at);
