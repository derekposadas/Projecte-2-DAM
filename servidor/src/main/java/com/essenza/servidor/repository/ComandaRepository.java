package com.essenza.servidor.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.essenza.servidor.model.Comanda;

public interface ComandaRepository extends JpaRepository<Comanda, Long> { }