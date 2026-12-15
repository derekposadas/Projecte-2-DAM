package com.essenza.servidor.controller;

import java.util.List;

import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;

import com.essenza.servidor.dto.IngredientDTO;
import com.essenza.servidor.repository.IngredientRepository;

@RestController
@RequestMapping("/api/ingredients")
public class IngredientController {

    private final IngredientRepository ingredientRepository;

    public IngredientController(IngredientRepository ingredientRepository) {
        this.ingredientRepository = ingredientRepository;
    }

    @GetMapping
    public List<IngredientDTO> llistar() {
        return ingredientRepository.findAll(Sort.by("nom")).stream()
                .map(i -> new IngredientDTO(i.getId(), i.getNom()))
                .toList();
    }
}