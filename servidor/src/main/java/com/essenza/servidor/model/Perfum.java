package com.essenza.servidor.model;

import java.math.BigDecimal;
import java.util.*;
import jakarta.persistence.*;

@Entity
@Table(name = "perfum")
public class Perfum {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nom", nullable = false, length = 100)
    private String nom;

    @Column(name = "descripcio", nullable = false, length = 500)
    private String descripcio;

    @Column(name = "preu", nullable = false, precision = 6, scale = 2)
    private BigDecimal preu; // Preu sense IVA

    @Column(name = "contingut", nullable = false)
    private Integer contingut;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "id_categoria")
    private Categoria categoria;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "id_iva")
    private Iva iva;

    @OneToMany
    @JoinColumn(name = "id_perfum")
    @OrderBy("ordre ASC")
    private List<Imatge> imatges = new ArrayList<>();

    @ManyToMany
    @JoinTable(name = "ingredient_perfum",
               joinColumns = @JoinColumn(name = "id_perfum"),
               inverseJoinColumns = @JoinColumn(name = "id_ingredient"))
    @OrderBy("nom ASC")
    private List<Ingredient> ingredients = new ArrayList<>();

    protected Perfum() { }

    public Long getId() { return id; }
    public String getNom() { return nom; }
    public String getDescripcio() { return descripcio; }
    public BigDecimal getPreu() { return preu; }
    public Integer getContingut() { return contingut; }
    public Categoria getCategoria() { return categoria; }
    public Iva getIva() { return iva; }
    public List<Imatge> getImatges() { return imatges; }
    public List<Ingredient> getIngredients() { return ingredients; }
}