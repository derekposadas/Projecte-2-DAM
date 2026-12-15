package com.essenza.servidor.exception;

public class RecursNoTrobatException extends RuntimeException {
    private final String codi;
    public RecursNoTrobatException(String codi, String missatge) {
        super(missatge);
        this.codi = codi;
    }
    public String getCodi() { return codi; }
}