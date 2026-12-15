package com.essenza.servidor.model;

import java.math.BigDecimal;
import jakarta.persistence.*;

@Entity
@Table(name = "iva")
public class Iva {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "percentatge", nullable = false, precision = 5, scale = 2)
    private BigDecimal percentatge;

    protected Iva() { }
    public Long getId() { return id; }
    public BigDecimal getPercentatge() { return percentatge; }
}