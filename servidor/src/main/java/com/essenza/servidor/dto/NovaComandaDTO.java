package com.essenza.servidor.dto;

import java.util.List;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;

public record NovaComandaDTO(
        @NotNull(message = "Cal indicar l'usuari")
        Long usuariId,

        @NotEmpty(message = "La comanda ha de tenir almenys una línia")
        List<@Valid LiniaNovaDTO> linies) { }