using Enology.Domain.Common;
using Enology.Domain.Enums;

namespace Enology.Domain.Entities;

/// <summary>
/// Pesada individual perteneciente al agregado <see cref="RecepcionUva"/> (tabla <c>pesadas_recepcion</c>).
/// </summary>
public sealed class PesadaRecepcion : SyncableEntity
{
    public Guid RecepcionUvaId { get; private set; }
    public int NumeroPesada { get; private set; }
    public int UnidadesEnPesada { get; private set; }
    public decimal PesoBrutoKg { get; private set; }
    public decimal TaraAplicadaKg { get; private set; }
    public decimal PesoNetoKg { get; private set; }
    public DateTimeOffset FechaPesadaUtc { get; private set; }

    private PesadaRecepcion()
    {
    }

    private PesadaRecepcion(
        Guid? id,
        DateTimeOffset? nowUtc,
        Guid recepcionUvaId,
        int numeroPesada,
        int unidadesEnPesada,
        decimal pesoBrutoKg,
        decimal taraAplicadaKg,
        decimal pesoNetoKg,
        DateTimeOffset fechaPesadaUtc)
        : base(id, nowUtc)
    {
        RecepcionUvaId = recepcionUvaId;
        NumeroPesada = numeroPesada;
        UnidadesEnPesada = unidadesEnPesada;
        PesoBrutoKg = pesoBrutoKg;
        TaraAplicadaKg = taraAplicadaKg;
        PesoNetoKg = pesoNetoKg;
        FechaPesadaUtc = fechaPesadaUtc;
    }

    internal static PesadaRecepcion Crear(
        Guid recepcionUvaId,
        ModoPesajeBalanza modoPesaje,
        int numeroPesada,
        int unidadesEnPesada,
        decimal inputPesoKg,
        decimal taraReferenciaKg,
        DateTimeOffset fechaPesadaUtc,
        Guid? id = null,
        DateTimeOffset? nowUtc = null)
    {
        if (numeroPesada < 1)
        {
            throw new DomainException("PESADA_NUMERO_INVALIDO", "El número de pesada debe ser >= 1.");
        }
        if (unidadesEnPesada < 1)
        {
            throw new DomainException("PESADA_UNIDADES_INVALIDAS", "Las unidades en pesada deben ser >= 1.");
        }
        if (taraReferenciaKg < 0m)
        {
            throw new DomainException("PESADA_TARA_NEGATIVA", "La tara no puede ser negativa.");
        }
        if (inputPesoKg <= 0m)
        {
            throw new DomainException("PESADA_PESO_INVALIDO", "El peso ingresado debe ser mayor que 0 kg.");
        }

        decimal bruto;
        decimal tara = Math.Round(taraReferenciaKg, 3, MidpointRounding.AwayFromZero);
        decimal neto;

        if (modoPesaje == ModoPesajeBalanza.BalanzaTaradaNeto)
        {
            neto = Math.Round(inputPesoKg, 3, MidpointRounding.AwayFromZero);
            bruto = Math.Round(neto + tara, 3, MidpointRounding.AwayFromZero);
        }
        else if (modoPesaje == ModoPesajeBalanza.PesoBrutoMenosTara)
        {
            bruto = Math.Round(inputPesoKg, 3, MidpointRounding.AwayFromZero);
            if (bruto <= tara)
            {
                throw new DomainException(
                    "PESADA_BRUTO_MENOR_TARA",
                    $"El peso bruto ({bruto} kg) debe ser mayor que la tara ({tara} kg).");
            }
            neto = Math.Round(bruto - tara, 3, MidpointRounding.AwayFromZero);
        }
        else
        {
            throw new DomainException("RECEPCION_MODO_PESAJE_INVALIDO", $"Modo de pesaje inválido: {modoPesaje}.");
        }

        return new PesadaRecepcion(
            id,
            nowUtc,
            recepcionUvaId,
            numeroPesada,
            unidadesEnPesada,
            bruto,
            tara,
            neto,
            fechaPesadaUtc.ToUniversalTime());
    }
}
