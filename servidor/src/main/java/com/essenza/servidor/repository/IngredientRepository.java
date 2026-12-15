package com.essenza.servidor.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.essenza.servidor.model.Ingredient;

public interface IngredientRepository extends JpaRepository<Ingredient, Long> { }