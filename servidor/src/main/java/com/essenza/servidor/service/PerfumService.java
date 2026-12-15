package com.essenza.servidor.service;

import java.math.*;
import java.util.*;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import com.essenza.servidor.model.*;
import com.essenza.servidor.repository.PerfumRepository;
import com.essenza.servidor.dto.*;

@Service
@Transactional(readOnly = true)   // Manté la connexió oberta mentre es converteix a DTO (per al LAZY)
public class PerfumService {

    private final PerfumRepository perfumRepository;

    public PerfumService(PerfumRepository perfumRepository) {
        this.perfumRepository = perfumRepository;
    }

    public List<PerfumResumDTO> cercar(Long categoriaId, BigDecimal preuMin,
                                       BigDecimal preuMax, String text) {
        return perfumRepository.cercar(categoriaId, preuMin, preuMax, text)
                .stream()
                .map(this::aResum)
                .toList();
    }

    public PerfumDetallDTO obtenir(Long id) {
        Perfum p = perfumRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "No existeix cap perfum amb id " + id));
        return aDetall(p);
    }

    // preu * (1 + percentatge/100), arrodonit a 2 decimals
    public static BigDecimal preuAmbIva(BigDecimal preu, BigDecimal percentatge) {
        BigDecimal factor = BigDecimal.ONE.add(
                percentatge.divide(BigDecimal.valueOf(100)));
        return preu.multiply(factor).setScale(2, RoundingMode.HALF_UP);
    }

    private PerfumResumDTO aResum(Perfum p) {
        BigDecimal pct = p.getIva().getPercentatge();
        String imatgePrincipal = p.getImatges().isEmpty() ? null : p.getImatges().get(0).getUrl();
        return new PerfumResumDTO(p.getId(), p.getNom(), p.getCategoria().getNom(),
                p.getPreu(), pct, preuAmbIva(p.getPreu(), pct), p.getContingut(), imatgePrincipal);
    }

    private PerfumDetallDTO aDetall(Perfum p) {
        BigDecimal pct = p.getIva().getPercentatge();
        return new PerfumDetallDTO(p.getId(), p.getNom(), p.getDescripcio(),
                new CategoriaDTO(p.getCategoria().getId(), p.getCategoria().getNom()),
                p.getPreu(), pct, preuAmbIva(p.getPreu(), pct), p.getContingut(),
                p.getImatges().stream().map(Imatge::getUrl).toList(),
                p.getIngredients().stream().map(Ingredient::getNom).toList());
    }
}