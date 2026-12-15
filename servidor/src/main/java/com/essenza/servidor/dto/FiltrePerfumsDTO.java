package com.essenza.servidor.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import jakarta.validation.constraints.PositiveOrZero;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.util.List;

// shape = ARRAY: el JSON arriba com un array i cada posició s'assigna a un camp,
// en l'ordre que indica @JsonPropertyOrder
@JsonFormat(shape = JsonFormat.Shape.ARRAY)
@JsonPropertyOrder({"nom", "categories", "ingredients", "preu"})
public class FiltrePerfumsDTO {

    private String nom;                                   // posició 0
    private List<Long> categories;                        // posició 1
    private List<Long> ingredients;                       // posició 2

    @Size(min = 2, max = 2, message = "El filtre de preu ha de tenir exactament 2 posicions [mínim, màxim]")
    private List<@PositiveOrZero(message = "El preu no pot ser negatiu") BigDecimal> preu;   // posició 3

    public FiltrePerfumsDTO() { }   // Jackson necessita un constructor buit

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public List<Long> getCategories() { return categories; }
    public void setCategories(List<Long> categories) { this.categories = categories; }
    public List<Long> getIngredients() { return ingredients; }
    public void setIngredients(List<Long> ingredients) { this.ingredients = ingredients; }
    public List<BigDecimal> getPreu() { return preu; }
    public void setPreu(List<BigDecimal> preu) { this.preu = preu; }

    // No comencen per "get" a propòsit: si no, Jackson les tractaria com a posicions noves de l'array
    public BigDecimal preuMinim() { return preu == null ? null : preu.get(0); }
    public BigDecimal preuMaxim() { return preu == null ? null : preu.get(1); }
}