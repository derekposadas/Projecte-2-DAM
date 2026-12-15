package com.essenza.servidor.model;

import java.math.BigDecimal;

import com.essenza.servidor.util.CalculPreus;

import jakarta.persistence.*;

@Entity
@Table(name = "linia_comanda")
public class LiniaComanda {

    @EmbeddedId
    private LiniaComandaId id = new LiniaComandaId();

    // @MapsId: la part "idComanda" de la clau s'omple amb l'id de la comanda
    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("idComanda")
    @JoinColumn(name = "id_comanda")
    private Comanda comanda;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("idPerfum")
    @JoinColumn(name = "id_perfum")
    private Perfum perfum;

    @Column(name = "quantitat", nullable = false)
    private Integer quantitat;

    // Còpia del preu i de l'IVA en el moment de la compra (preu històric)
    @Column(name = "preu_unitari", nullable = false, precision = 6, scale = 2)
    private BigDecimal preuUnitari;

    @Column(name = "percentatge_iva", nullable = false, precision = 5, scale = 2)
    private BigDecimal percentatgeIva;

    protected LiniaComanda() { }

    public LiniaComanda(Comanda comanda, Perfum perfum, int quantitat) {
        this.comanda = comanda;
        this.perfum = perfum;
        this.quantitat = quantitat;
        this.preuUnitari = perfum.getPreu();
        this.percentatgeIva = perfum.getIva().getPercentatge();
    }

    // quantitat * preu, amb IVA
    public BigDecimal getImportAmbIva() {
        return CalculPreus.ambIva(preuUnitari.multiply(BigDecimal.valueOf(quantitat)), percentatgeIva);
    }

    public Perfum getPerfum() { return perfum; }
    public Integer getQuantitat() { return quantitat; }
    public BigDecimal getPreuUnitari() { return preuUnitari; }
    public BigDecimal getPercentatgeIva() { return percentatgeIva; }
}