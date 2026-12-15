package com.essenza.servidor.dto;

import jakarta.validation.constraints.*;

public record LiniaNovaDTO(
        @NotNull(message = "Cal indicar el perfum")
        Long perfumId,

        @NotNull(message = "Cal indicar la quantitat")
        @Min(value = 1, message = "La quantitat mínima és 1")
        @Max(value = 99, message = "La quantitat màxima és 99")   // La columna és NUMBER(2)
        Integer quantitat) { }