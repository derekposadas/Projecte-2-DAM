package com.essenza.servidor.model;

import jakarta.persistence.*;

@Entity
@Table(name = "imatge")
public class Imatge {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "url", nullable = false, length = 300)
    private String url;

    @Column(name = "ordre", nullable = false)
    private Integer ordre;

    protected Imatge() { }
    public Long getId() { return id; }
    public String getUrl() { return url; }
    public Integer getOrdre() { return ordre; }
}
