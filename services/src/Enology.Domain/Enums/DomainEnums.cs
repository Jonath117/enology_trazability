namespace Enology.Domain.Enums;

public enum SyncStatus
{
    Pending = 0,
    Synced = 1
}

public enum RolUsuario
{
    Operario = 0,
    EnologoJefe = 1
}

public enum EstadoUsuario
{
    Activo = 0,
    Inactivo = 1,
    Bloqueado = 2
}

public enum EstiloVino
{
    Blanco = 0,
    Rosado = 1,
    TintoJoven = 2,
    TintoCrianza = 3,
    Espumoso = 4,
    DulceNatural = 5
}

public enum TipoRecipiente
{
    TanqueAcero = 0,
    GrupoBarricas = 1,
    CubaHormigon = 2
}

public enum MaterialRecipiente
{
    AceroInox = 0,
    RobleFrances = 1,
    RobleAmericano = 2,
    RobleMixto = 3
}

public enum EstadoRecipiente
{
    Disponible = 0,
    Ocupado = 1,
    EnLimpieza = 2,
    Mantenimiento = 3
}

public enum ModoPesajeBalanza
{
    BalanzaTaradaNeto = 0,
    PesoBrutoMenosTara = 1
}

public enum TipoContenedorPesaje
{
    CajaEstandar = 0,
    TachoTrasvase = 1,
    Otro = 2
}

public enum EstadoRecepcion
{
    EnPesaje = 0,
    Cerrada = 1
}

public enum EtapaEnologica
{
    Recepcion = 0,
    Prefermentacion = 1,
    Fermentacion = 2,
    Clarificacion = 3,
    Crianza = 4,
    Embotellado = 5
}

public enum TipoAlerta
{
    TemperaturaAlta = 0,
    TemperaturaBaja = 1,
    EstancamientoDensidad = 2,
    InsumoProximoVencer = 3,
    InsumoVencido = 4,
    StockCritico = 5
}

public enum SeveridadAlerta
{
    Info = 0,
    Advertencia = 1,
    Critica = 2
}

public enum TipoTrasiego
{
    TrasiegoSimple = 0,
    CorteEnsamblaje = 1,
    DivisionLote = 2
}

public enum CategoriaInsumo
{
    AditivoQuimico = 0,
    MaterialSeco = 1
}

public enum UnidadMedida
{
    Gramo = 0,
    Mililitro = 1,
    Unidad = 2
}

public enum TipoMovimientoKardex
{
    EntradaCompra = 0,
    SalidaDosificacion = 1,
    SalidaEmbotellado = 2,
    AjusteConciliacion = 3,
    BajaMerma = 4,
    BajaCaducidad = 5
}
