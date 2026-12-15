package com.essenza.servidor.model;

import java.io.Serializable;
import java.util.Objects;

import jakarta.persistence.*;

@Embeddable
public class LiniaComandaId implements Serializable {

    @Column(name = "id_comanda")
    private Long idComanda;

    @Column(name = "id_perfum")
    private Long idPerfum;

    protected LiniaComandaId() { }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof LiniaComandaId that)) return false;
        return Objects.equals(idComanda, that.idComanda) && Objects.equals(idPerfum, that.idPerfum);
    }

    @Override
    public int hashCode() { return Objects.hash(idComanda, idPerfum); }
}