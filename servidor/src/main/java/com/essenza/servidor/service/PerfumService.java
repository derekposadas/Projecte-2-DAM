package com.essenza.servidor.service;

import java.math.*;
import java.util.*;

import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.essenza.servidor.model.*;
import com.essenza.servidor.repository.PerfumRepository;
import com.essenza.servidor.repository.PerfumSpecs;
import com.essenza.servidor.util.CalculPreus;
import com.essenza.servidor.dto.*;
import com.essenza.servidor.exception.DadesInvalidesException;
import com.essenza.servidor.exception.RecursNoTrobatException;

@Service
@Transactional(readOnly = true)   // Manté la connexió oberta mentre es converteix a DTO (per al LAZY)
public class PerfumService {

    private final PerfumRepository perfumRepository;

    public PerfumService(PerfumRepository perfumRepository) {
        this.perfumRepository = perfumRepository;
    }

    public List<PerfumResumDTO> llistarTots() {
        return perfumRepository.findAll(Sort.by("nom"))
                .stream().map(this::aResum).toList();
    }

    public List<PerfumResumDTO> cercar(FiltrePerfumsDTO filtre) {
        BigDecimal min = filtre.preuMinim();
        BigDecimal max = filtre.preuMaxim();
        if (min != null && max != null && min.compareTo(max) > 0) {
            throw new DadesInvalidesException("PREU_INVALID",
                    "El preu mínim no pot ser més gran que el màxim");
        }
        return perfumRepository.findAll(PerfumSpecs.ambFiltre(filtre), Sort.by("nom"))
                .stream().map(this::aResum).toList();
    }
    
    public PerfumDetallDTO obtenir(Long id) {
        Perfum p = perfumRepository.findById(id)
                .orElseThrow(() -> new RecursNoTrobatException(
                    "PERFUM_NO_TROBAT", "No existeix cap perfum amb id " + id));
        return aDetall(p);
    }

    private PerfumResumDTO aResum(Perfum p) {
        BigDecimal pct = p.getIva().getPercentatge();
        String imatgePrincipal = p.getImatges().isEmpty() ? null : p.getImatges().get(0).getUrl();
        return new PerfumResumDTO(p.getId(), p.getNom(), p.getCategoria().getNom(),
                p.getPreu(), pct, CalculPreus.ambIva(p.getPreu(), pct), p.getContingut(), imatgePrincipal);
    }

    private PerfumDetallDTO aDetall(Perfum p) {
        BigDecimal pct = p.getIva().getPercentatge();
        return new PerfumDetallDTO(p.getId(), p.getNom(), p.getDescripcio(),
                new CategoriaDTO(p.getCategoria().getId(), p.getCategoria().getNom()),
                p.getPreu(), pct, CalculPreus.ambIva(p.getPreu(), pct), p.getContingut(),
                p.getImatges().stream().map(Imatge::getUrl).toList(),
                p.getIngredients().stream().map(Ingredient::getNom).toList());
    }
}