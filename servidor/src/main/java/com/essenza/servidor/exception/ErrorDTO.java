package com.essenza.servidor.exception;

import java.util.Map;

public record ErrorDTO(String codi, String missatge, Map<String, String> camps) {
    public ErrorDTO(String codi, String missatge) {
        this(codi, missatge, Map.of());      // Sense errors de camps
    }
}