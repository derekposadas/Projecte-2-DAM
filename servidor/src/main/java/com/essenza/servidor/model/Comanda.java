package com.essenza.servidor.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

import jakarta.persistence.*;

@Entity
@Table(name = "comanda")
public class Comanda {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "id_usuari")
    private Usuari usuari;

    @Column(name = "data", nullable = false)
    private LocalDateTime data;

    @Column(name = "total", nullable = false, precision = 10, scale = 2)
    private BigDecimal total;

    // cascade = ALL: quan es desa la comanda, també se'n desen les línies
    @OneToMany(mappedBy = "comanda", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<LiniaComanda> linies = new ArrayList<>();

    protected Comanda() { }

    public Comanda(Usuari usuari) {
        this.usuari = usuari;
        this.data = LocalDateTime.now();   // Important: veure la nota de sota
        this.total = BigDecimal.ZERO;
    }

    public void afegirLinia(LiniaComanda linia) { linies.add(linia); }
    public void setTotal(BigDecimal total) { this.total = total; }

    public Long getId() { return id; }
    public Usuari getUsuari() { return usuari; }
    public LocalDateTime getData() { return data; }
    public BigDecimal getTotal() { return total; }
    public List<LiniaComanda> getLinies() { return linies; }
}