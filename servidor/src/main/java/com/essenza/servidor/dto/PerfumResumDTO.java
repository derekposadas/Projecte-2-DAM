package com.essenza.servidor.dto;

import java.math.BigDecimal;

public record PerfumResumDTO(Long id, String nom, String categoria, BigDecimal preu,
                             BigDecimal percentatgeIva, BigDecimal preuAmbIva,
                             Integer contingut, String imatge) { }