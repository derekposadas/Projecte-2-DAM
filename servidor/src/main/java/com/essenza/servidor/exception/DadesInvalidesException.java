package com.essenza.servidor.exception;

public class DadesInvalidesException extends RuntimeException {
    private final String codi;
    public DadesInvalidesException(String codi, String missatge) {
        super(missatge);
        this.codi = codi;
    }
    public String getCodi() { return codi; }
}