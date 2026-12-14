package com.essenza.servidor.controller;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.web.bind.annotation.*;

import com.essenza.servidor.dto.*;
import com.essenza.servidor.service.PerfumService;

@RestController
@RequestMapping("/api/perfums")
public class PerfumController {

    private final PerfumService perfumService;

    public PerfumController(PerfumService perfumService) {
        this.perfumService = perfumService;
    }

    // GET /api/perfums?categoria=1&preuMin=50&preuMax=150&text=mascle  (tots opcionals)
    @GetMapping
    public List<PerfumResumDTO> llistar(
            @RequestParam(name = "categoria", required = false) Long categoriaId,
            @RequestParam(required = false) BigDecimal preuMin,
            @RequestParam(required = false) BigDecimal preuMax,
            @RequestParam(required = false) String text) {
        return perfumService.cercar(categoriaId, preuMin, preuMax, text);
    }

    // GET /api/perfums/1
    @GetMapping("/{id}")
    public PerfumDetallDTO detall(@PathVariable Long id) {
        return perfumService.obtenir(id);
    }
}