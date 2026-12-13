-- =============================================================================
-- Enology Traceability — Datos iniciales de desarrollo (usuarios demo)
-- Idempotente: seguro para re-ejecutar en instancias ya inicializadas.
-- Contraseña demo: 'uvairenda123' (BCrypt work factor 11 via pgcrypto)
-- =============================================================================

INSERT INTO usuarios (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    nombre,
    apellido,
    correo,
    password_hash,
    rol,
    estado,
    requiere_cambio_password,
    password_updated_at
)
VALUES
    (
        '11111111-1111-4111-8111-111111111111',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'Elena',
        'Vargas',
        'enologo@uvairenda.bo',
        crypt('uvairenda123', gen_salt('bf', 11)),
        'ENOLOGO_JEFE',
        'ACTIVO',
        FALSE,
        NOW()
    ),
    (
        '11111111-1111-4111-8111-111111111112',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'Carlos',
        'Méndez',
        'operario@uvairenda.bo',
        crypt('uvairenda123', gen_salt('bf', 11)),
        'OPERARIO',
        'ACTIVO',
        FALSE,
        NOW()
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO parametros_fermentacion (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    nombre_perfil,
    estilo_vino,
    temp_min_c,
    temp_max_c,
    delta_densidad_min_diaria,
    frecuencia_medicion_horas
)
VALUES
    (
        '33333333-3333-4333-8333-333333333301',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'Tinto Crianza Altura',
        'TINTO_CRIANZA',
        22.00,
        28.00,
        4.00,
        8
    ),
    (
        '33333333-3333-4333-8333-333333333302',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'Blanco Aromático',
        'BLANCO',
        14.00,
        18.00,
        3.50,
        8
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO recipientes (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    codigo_recipiente,
    tipo,
    material_roble,
    cantidad_unidades,
    capacidad_litros,
    volumen_ocupado_litros,
    estado
)
VALUES
    (
        '44444444-4444-4444-8444-444444444401',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'TQ-INOX-01',
        'TANQUE_ACERO',
        'ACERO_INOX',
        1,
        5000.00,
        3200.00,
        'OCUPADO'
    ),
    (
        '44444444-4444-4444-8444-444444444402',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'TQ-INOX-02',
        'TANQUE_ACERO',
        'ACERO_INOX',
        1,
        5000.00,
        0.00,
        'DISPONIBLE'
    ),
    (
        '44444444-4444-4444-8444-444444444403',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'BAR-RF-01',
        'GRUPO_BARRICAS',
        'ROBLE_FRANCES',
        8,
        1800.00,
        0.00,
        'DISPONIBLE'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO proveedores_parcelas (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    nombre_proveedor,
    codigo_parcela,
    ubicacion_vinedo,
    variedad_principal
)
VALUES
    (
        '22222222-2222-4222-8222-222222222201',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'Finca Altura Samaipata',
        'PAR-SAM-01',
        'Samaipata 1750 msnm',
        'Tannat'
    ),
    (
        '22222222-2222-4222-8222-222222222202',
        'SYNCED',
        NOW(),
        NOW(),
        FALSE,
        'Viñedo El Fuerte',
        'PAR-SAM-02',
        'Samaipata 1820 msnm',
        'Syrah'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO muestreos_madurez (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    proveedor_parcela_id,
    usuario_id,
    fecha_muestreo,
    variedad_uva,
    grados_brix,
    ph,
    acidez_total_gl,
    estado_sanitario,
    autorizado_cosecha,
    observaciones
)
VALUES
    (
        'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaa001',
        'SYNCED',
        NOW() - INTERVAL '5 days',
        NOW() - INTERVAL '5 days',
        FALSE,
        '22222222-2222-4222-8222-222222222201',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '5 days',
        'Tannat',
        23.80,
        3.45,
        6.10,
        'Óptimo — Sin botritis',
        TRUE,
        'Madurez fenólica completa en parcela alta'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO lotes_vino (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    parametro_fermentacion_id,
    recipiente_actual_id,
    codigo_lote,
    anio_campana,
    variedad_uva,
    etapa_actual,
    rendimiento_mosto_litros,
    correccion_azucar_gl,
    correccion_acidez_gl,
    volumen_actual_litros,
    fecha_inicio
)
VALUES
    (
        '55555555-5555-4555-8555-555555555501',
        'SYNCED',
        NOW() - INTERVAL '4 days',
        NOW() - INTERVAL '4 days',
        FALSE,
        '33333333-3333-4333-8333-333333333301',
        '44444444-4444-4444-8444-444444444401',
        '1Sy26',
        2026,
        'Syrah',
        'FERMENTACION',
        3200.00,
        0.00,
        0.00,
        3200.00,
        NOW() - INTERVAL '4 days'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO recepciones_uva (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    proveedor_parcela_id,
    muestreo_madurez_id,
    lote_vino_id,
    usuario_id,
    fecha_recepcion,
    variedad_uva,
    modo_pesaje,
    tipo_contenedor,
    tara_referencia_contenedor_kg,
    cantidad_unidades_totales,
    peso_bruto_total_kg,
    tara_total_kg,
    peso_neto_total_kg,
    brix_ingreso,
    ph_ingreso,
    acidez_ingreso_gl,
    estado_sanitario,
    estado
)
VALUES
    (
        '66666666-6666-4666-8666-666666666601',
        'SYNCED',
        NOW() - INTERVAL '4 days',
        NOW() - INTERVAL '4 days',
        FALSE,
        '22222222-2222-4222-8222-222222222202',
        NULL,
        '55555555-5555-4555-8555-555555555501',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '4 days',
        'Syrah',
        'BALANZA_TARADA_NETO',
        'CAJA_ESTANDAR',
        2.70,
        6,
        98.10,
        8.10,
        90.00,
        24.20,
        3.52,
        5.80,
        'Óptimo — Vendimia manual',
        'CERRADA'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO pesadas_recepcion (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    recepcion_uva_id,
    numero_pesada,
    unidades_en_pesada,
    peso_bruto_kg,
    tara_aplicada_kg,
    peso_neto_kg,
    fecha_pesada
)
VALUES
    (
        '77777777-7777-4777-8777-777777777701',
        'SYNCED',
        NOW() - INTERVAL '4 days',
        NOW() - INTERVAL '4 days',
        FALSE,
        '66666666-6666-4666-8666-666666666601',
        1,
        2,
        32.70,
        2.70,
        30.00,
        NOW() - INTERVAL '4 days'
    ),
    (
        '77777777-7777-4777-8777-777777777702',
        'SYNCED',
        NOW() - INTERVAL '4 days',
        NOW() - INTERVAL '4 days',
        FALSE,
        '66666666-6666-4666-8666-666666666601',
        2,
        2,
        33.40,
        2.70,
        30.70,
        NOW() - INTERVAL '4 days'
    ),
    (
        '77777777-7777-4777-8777-777777777703',
        'SYNCED',
        NOW() - INTERVAL '4 days',
        NOW() - INTERVAL '4 days',
        FALSE,
        '66666666-6666-4666-8666-666666666601',
        3,
        2,
        32.00,
        2.70,
        29.30,
        NOW() - INTERVAL '4 days'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO mediciones_fermentacion (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    lote_vino_id,
    usuario_id,
    fecha_medicion,
    temperatura_c,
    densidad_gl,
    frio_activado,
    observaciones
)
VALUES
    (
        '88888888-8888-4888-8888-888888888801',
        'SYNCED',
        NOW() - INTERVAL '4 days',
        NOW() - INTERVAL '4 days',
        FALSE,
        '55555555-5555-4555-8555-555555555501',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '4 days',
        22.50,
        1095.00,
        FALSE,
        'Inicio de fermentación'
    ),
    (
        '88888888-8888-4888-8888-888888888802',
        'SYNCED',
        NOW() - INTERVAL '3 days',
        NOW() - INTERVAL '3 days',
        FALSE,
        '55555555-5555-4555-8555-555555555501',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '3 days',
        25.00,
        1078.00,
        FALSE,
        'Arranque vigoroso'
    ),
    (
        '88888888-8888-4888-8888-888888888803',
        'SYNCED',
        NOW() - INTERVAL '2 days',
        NOW() - INTERVAL '2 days',
        FALSE,
        '55555555-5555-4555-8555-555555555501',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '2 days',
        27.20,
        1058.00,
        FALSE,
        'Control vespertino'
    ),
    (
        '88888888-8888-4888-8888-888888888804',
        'SYNCED',
        NOW() - INTERVAL '1 day',
        NOW() - INTERVAL '1 day',
        FALSE,
        '55555555-5555-4555-8555-555555555501',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '1 day',
        29.40,
        1041.00,
        TRUE,
        'Pico térmico, se activa frío'
    ),
    (
        '88888888-8888-4888-8888-888888888805',
        'SYNCED',
        NOW() - INTERVAL '6 hours',
        NOW() - INTERVAL '6 hours',
        FALSE,
        '55555555-5555-4555-8555-555555555501',
        '11111111-1111-4111-8111-111111111111',
        NOW() - INTERVAL '6 hours',
        28.80,
        1039.00,
        TRUE,
        'Densidad desacelerando'
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO alertas_operativas (
    id,
    sync_status,
    created_at,
    updated_at,
    is_deleted,
    medicion_fermentacion_id,
    lote_insumo_id,
    tipo_alerta,
    severidad,
    mensaje,
    accion_sugerida,
    fecha_generacion,
    atendida
)
VALUES
    (
        '99999999-9999-4999-8999-999999999901',
        'SYNCED',
        NOW() - INTERVAL '1 day',
        NOW() - INTERVAL '1 day',
        FALSE,
        '88888888-8888-4888-8888-888888888804',
        NULL,
        'TEMPERATURA_ALTA',
        'CRITICA',
        'Lote 1Sy26 superó 28.0 °C (29.4 °C). Riesgo de estrés de levaduras.',
        'Mantener camisa de frío activa y evaluar remontado.',
        NOW() - INTERVAL '1 day',
        FALSE
    )
ON CONFLICT (id) DO NOTHING;
