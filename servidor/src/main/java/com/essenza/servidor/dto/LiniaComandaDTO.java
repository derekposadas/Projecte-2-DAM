package com.essenza.servidor.dto;

import java.math.BigDecimal;

public record LiniaComandaDTO(Long perfumId, String nom, Integer quantitat,
                              BigDecimal preuUnitari, BigDecimal percentatgeIva,
                              BigDecimal importAmbIva) { }