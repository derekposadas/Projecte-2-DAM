package com.essenza.servidor.repository;

import java.math.BigDecimal;
import java.util.List;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import com.essenza.servidor.model.Perfum;

public interface PerfumRepository extends JpaRepository<Perfum, Long> {
    // Cada filtre és opcional: si el paràmetre és null, la condició es compleix sempre.
    @Query("""
        SELECT p FROM Perfum p
        WHERE (:categoriaId IS NULL OR p.categoria.id = :categoriaId)
          AND (:preuMin IS NULL OR ROUND(p.preu * (100 + p.iva.percentatge) / 100, 2) >= :preuMin)
          AND (:preuMax IS NULL OR ROUND(p.preu * (100 + p.iva.percentatge) / 100, 2) <= :preuMax)
          AND (:text IS NULL OR LOWER(p.nom) LIKE LOWER(CONCAT('%', :text, '%')))
        ORDER BY p.nom
        """)
    List<Perfum> cercar(@Param("categoriaId") Long categoriaId,
                        @Param("preuMin") BigDecimal preuMin,
                        @Param("preuMax") BigDecimal preuMax,
                        @Param("text") String text);
}