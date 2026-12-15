package com.essenza.servidor.repository;

import com.essenza.servidor.dto.FiltrePerfumsDTO;
import com.essenza.servidor.model.Ingredient;
import com.essenza.servidor.model.Iva;
import com.essenza.servidor.model.Perfum;
import jakarta.persistence.criteria.*;
import org.springframework.data.jpa.domain.Specification;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public final class PerfumSpecs {

    private PerfumSpecs() { }

    public static Specification<Perfum> ambFiltre(FiltrePerfumsDTO f) {
        // root = el perfum, query = la consulta, cb = "fàbrica" de condicions
        return (root, query, cb) -> {
            List<Predicate> condicions = new ArrayList<>();

            // 0. Nom: conté el text, sense distingir majúscules
            if (f.getNom() != null && !f.getNom().isBlank()) {
                condicions.add(cb.like(cb.lower(root.get("nom")),
                        "%" + f.getNom().trim().toLowerCase() + "%"));
            }

            // 1. Categories: categoria.id IN (...)
            if (f.getCategories() != null && !f.getCategories().isEmpty()) {
                condicions.add(root.get("categoria").get("id").in(f.getCategories()));
            }

            // 2. Ingredients: el perfum té ALGUN dels ingredients
            if (f.getIngredients() != null && !f.getIngredients().isEmpty()) {
                Join<Perfum, Ingredient> ingredient = root.join("ingredients");
                condicions.add(ingredient.get("id").in(f.getIngredients()));
                query.distinct(true);   // Si té 2 ingredients dels seleccionats, que no surti 2 vegades
            }

            // 3. Preu amb IVA: ROUND(preu * (100 + percentatge) / 100, 2)
            if (f.preuMinim() != null || f.preuMaxim() != null) {
                Join<Perfum, Iva> iva = root.join("iva");
                Expression<BigDecimal> preu = root.get("preu");
                Expression<BigDecimal> percentatge = iva.get("percentatge");
                Expression<Number> preuAmbIva = cb.round(
                        cb.quot(cb.prod(preu, cb.sum(percentatge, BigDecimal.valueOf(100))),
                                BigDecimal.valueOf(100)),
                        2);

                if (f.preuMinim() != null) condicions.add(cb.ge(preuAmbIva, f.preuMinim()));
                if (f.preuMaxim() != null) condicions.add(cb.le(preuAmbIva, f.preuMaxim()));
            }

            // Totes les condicions s'han de complir (AND)
            return cb.and(condicions.toArray(new Predicate[0]));
        };
    }
}