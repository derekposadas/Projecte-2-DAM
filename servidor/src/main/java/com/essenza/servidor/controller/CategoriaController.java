package com.essenza.servidor.controller;

import com.essenza.servidor.dto.CategoriaDTO;
import com.essenza.servidor.repository.CategoriaRepository;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController                      // Retorna JSON (no pàgines HTML)
@RequestMapping("/api/categories")   // Ruta base de tots els mètodes d'aquesta classe
public class CategoriaController {

    private final CategoriaRepository categoriaRepository;

    // Injecció de dependències: Spring crea el repositori i te'l passa aquí
    public CategoriaController(CategoriaRepository categoriaRepository) {
        this.categoriaRepository = categoriaRepository;
    }

    @GetMapping                      // GET /api/categories
    public List<CategoriaDTO> llistar() {
        return categoriaRepository.findAll(Sort.by("nom"))   // Ordenades per nom
                .stream()
                .map(c -> new CategoriaDTO(c.getId(), c.getNom()))
                .toList();
    }
}