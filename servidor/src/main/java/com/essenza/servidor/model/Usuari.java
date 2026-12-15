package com.essenza.servidor.model;

import jakarta.persistence.*;

@Entity
@Table(name="usuari")
public class Usuari {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nom", nullable = false)
    private String nom;

    @Column(name = "email", nullable = false)
    private String email;

    protected Usuari() { }
    public Long getId() { return id; }
    public String getNom() { return nom; }
    public String getEmail() { return email; }
}
