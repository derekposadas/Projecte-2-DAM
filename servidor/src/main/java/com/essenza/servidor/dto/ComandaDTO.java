package com.essenza.servidor.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public record ComandaDTO(Long id, LocalDateTime data, Long usuariId,
                         BigDecimal total, List<LiniaComandaDTO> linies) { }