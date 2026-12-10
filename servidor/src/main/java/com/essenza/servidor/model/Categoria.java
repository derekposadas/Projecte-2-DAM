package com.essenza.servidor.model;

import jakarta.persistence.*;

@Entity
@Table(name = "categoria")
public class Categoria {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nom", nullable = false, length = 100)
    private String nom;

    protected Categoria() { }    // JPA necessita un constructor buit

    public Categoria(String nom) { this.nom = nom; }

    public Long getId()   { return id; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
}