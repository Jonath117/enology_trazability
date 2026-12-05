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
