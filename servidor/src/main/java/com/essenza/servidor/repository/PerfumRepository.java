package com.essenza.servidor.repository;

import org.springframework.data.jpa.repository.*;
import com.essenza.servidor.model.Perfum;

public interface PerfumRepository extends JpaRepository<Perfum, Long>,
                                          JpaSpecificationExecutor<Perfum> {
}