package com.essenza.servidor.controller;

import java.util.List;

import org.springframework.web.bind.annotation.*;

import com.essenza.servidor.dto.*;
import com.essenza.servidor.service.PerfumService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/perfums")
public class PerfumController {

    private final PerfumService perfumService;

    public PerfumController(PerfumService perfumService) {
        this.perfumService = perfumService;
    }

    // GET /api/perfums → tots els perfums
    @GetMapping
    public List<PerfumResumDTO> llistar() {
        return perfumService.llistarTots();
    }

    // POST /api/perfums/cerca → perfums filtrats
    @PostMapping("/cerca")
    public List<PerfumResumDTO> cercar(@Valid @RequestBody FiltrePerfumsDTO filtre) {
        return perfumService.cercar(filtre);
    }

    // GET /api/perfums/1
    @GetMapping("/{id}")
    public PerfumDetallDTO detall(@PathVariable Long id) {
        return perfumService.obtenir(id);
    }
}