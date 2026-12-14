package com.essenza.servidor.model;

import jakarta.persistence.*;

@Entity
@Table(name = "ingredient")
public class Ingredient {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nom", nullable = false, length = 100)
    private String nom;

    protected Ingredient() { }
    public Long getId() { return id; }
    public String getNom() { return nom; }
}