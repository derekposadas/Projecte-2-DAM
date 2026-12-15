package com.essenza.servidor.controller;

import java.net.URI;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.essenza.servidor.dto.*;
import com.essenza.servidor.service.ComandaService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/comandes")
public class ComandaController {

    private final ComandaService comandaService;

    public ComandaController(ComandaService comandaService) {
        this.comandaService = comandaService;
    }

    // @Valid activa les validacions del DTO; si fallen, salta el GestorErrors
    @PostMapping
    public ResponseEntity<ComandaDTO> crear(@Valid @RequestBody NovaComandaDTO dades) {
        ComandaDTO creada = comandaService.crear(dades);
        return ResponseEntity
                .created(URI.create("/api/comandes/" + creada.id()))   // 201 Created
                .body(creada);
    }

    @GetMapping("/{id}")
    public ComandaDTO obtenir(@PathVariable Long id) {
        return comandaService.obtenir(id);
    }
}