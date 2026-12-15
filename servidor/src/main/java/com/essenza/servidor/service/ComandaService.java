package com.essenza.servidor.service;

import java.math.BigDecimal;
import java.util.*;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.essenza.servidor.dto.*;
import com.essenza.servidor.exception.*;
import com.essenza.servidor.model.*;
import com.essenza.servidor.repository.*;


@Service
public class ComandaService {

    private final ComandaRepository comandaRepository;
    private final PerfumRepository perfumRepository;
    private final UsuariRepository usuariRepository;

    public ComandaService(ComandaRepository comandaRepository,
                          PerfumRepository perfumRepository,
                          UsuariRepository usuariRepository) {
        this.comandaRepository = comandaRepository;
        this.perfumRepository = perfumRepository;
        this.usuariRepository = usuariRepository;
    }

    // @Transactional: o es desa TOT (comanda + totes les línies) o NO es desa res.
    // Si qualsevol cosa falla a mig camí, es fa rollback automàtic.
    @Transactional
    public ComandaDTO crear(NovaComandaDTO dades) {
        Usuari usuari = usuariRepository.findById(dades.usuariId())
                .orElseThrow(() -> new DadesInvalidesException(
                        "USUARI_NO_TROBAT", "No existeix cap usuari amb id " + dades.usuariId()));

        Comanda comanda = new Comanda(usuari);
        Set<Long> perfumsVistos = new HashSet<>();
        BigDecimal total = BigDecimal.ZERO;

        for (LiniaNovaDTO l : dades.linies()) {
            // La clau primària és (comanda, perfum): un perfum no pot sortir en dues línies
            if (!perfumsVistos.add(l.perfumId())) {
                throw new DadesInvalidesException("PERFUM_DUPLICAT",
                        "El perfum " + l.perfumId() + " apareix més d'una vegada a la comanda");
            }
            Perfum perfum = perfumRepository.findById(l.perfumId())
                    .orElseThrow(() -> new DadesInvalidesException(
                            "PERFUM_NO_TROBAT", "No existeix cap perfum amb id " + l.perfumId()));

            LiniaComanda linia = new LiniaComanda(comanda, perfum, l.quantitat());
            comanda.afegirLinia(linia);
            total = total.add(linia.getImportAmbIva());
        }

        comanda.setTotal(total);
        return aDTO(comandaRepository.save(comanda));
    }

    @Transactional(readOnly = true)
    public ComandaDTO obtenir(Long id) {
        Comanda comanda = comandaRepository.findById(id)
                .orElseThrow(() -> new RecursNoTrobatException(
                        "COMANDA_NO_TROBADA", "No existeix cap comanda amb id " + id));
        return aDTO(comanda);
    }

    private ComandaDTO aDTO(Comanda c) {
        List<LiniaComandaDTO> linies = c.getLinies().stream()
                .map(l -> new LiniaComandaDTO(
                        l.getPerfum().getId(), l.getPerfum().getNom(), l.getQuantitat(),
                        l.getPreuUnitari(), l.getPercentatgeIva(), l.getImportAmbIva()))
                .toList();
        return new ComandaDTO(c.getId(), c.getData(), c.getUsuari().getId(), c.getTotal(), linies);
    }
}