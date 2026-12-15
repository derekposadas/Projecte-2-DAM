package com.essenza.servidor.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.essenza.servidor.model.Usuari;

public interface UsuariRepository extends JpaRepository<Usuari, Long> { }