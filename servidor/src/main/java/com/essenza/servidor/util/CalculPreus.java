package com.essenza.servidor.util;

import java.math.*;

public final class CalculPreus {
    private CalculPreus() { }

    // import * (1 + percentatge/100), arrodonit a 2 decimals
    public static BigDecimal ambIva(BigDecimal import_, BigDecimal percentatge) {
        return import_.multiply(BigDecimal.valueOf(100).add(percentatge))
                .divide(BigDecimal.valueOf(100), 2, RoundingMode.HALF_UP);
    }
}