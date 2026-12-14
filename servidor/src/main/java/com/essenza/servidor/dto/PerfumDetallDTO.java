package com.essenza.servidor.dto;

import java.math.BigDecimal;
import java.util.List;

public record PerfumDetallDTO(Long id, String nom, String descripcio, CategoriaDTO categoria,
                              BigDecimal preu, BigDecimal percentatgeIva, BigDecimal preuAmbIva,
                              Integer contingut, List<String> imatges, List<String> ingredients) { }