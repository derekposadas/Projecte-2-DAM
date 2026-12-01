-- =====================================================================
-- Projecte 2 - Botiga de perfums (ESSENZA)
-- Script de creació de taules (Oracle)
-- =====================================================================

-- ---------------------------------------------------------------------
-- Esborrat de taules (de filles a pares)
-- La primera vegada donaran ORA-00942 perquè no existeixen: és normal.
-- ---------------------------------------------------------------------
DROP TABLE linia_comanda     CASCADE CONSTRAINTS;
DROP TABLE comanda           CASCADE CONSTRAINTS;
DROP TABLE perfum_cistella   CASCADE CONSTRAINTS;
DROP TABLE ingredient_perfum CASCADE CONSTRAINTS;
DROP TABLE imatge            CASCADE CONSTRAINTS;
DROP TABLE perfum           CASCADE CONSTRAINTS;
DROP TABLE ingredient        CASCADE CONSTRAINTS;
DROP TABLE cistella          CASCADE CONSTRAINTS;
DROP TABLE usuari            CASCADE CONSTRAINTS;
DROP TABLE iva               CASCADE CONSTRAINTS;
DROP TABLE categoria         CASCADE CONSTRAINTS;

-- ---------------------------------------------------------------------
-- CATEGORIA
-- ---------------------------------------------------------------------
CREATE TABLE categoria (
    id  NUMBER GENERATED ALWAYS AS IDENTITY,
    nom VARCHAR2(100 CHAR) CONSTRAINT nn_categoria_nom NOT NULL,

    CONSTRAINT pk_categoria     PRIMARY KEY (id),
    CONSTRAINT uq_categoria_nom UNIQUE (nom)
);

-- ---------------------------------------------------------------------
-- IVA
-- ---------------------------------------------------------------------
CREATE TABLE iva (
    id          NUMBER GENERATED ALWAYS AS IDENTITY,
    percentatge NUMBER(5,2) CONSTRAINT nn_iva_percentatge NOT NULL,

    CONSTRAINT pk_iva             PRIMARY KEY (id),
    CONSTRAINT uq_iva_percentatge UNIQUE (percentatge),
    CONSTRAINT ck_iva_percentatge CHECK (percentatge BETWEEN 0 AND 100)
);

-- ---------------------------------------------------------------------
-- USUARI
-- ---------------------------------------------------------------------
CREATE TABLE usuari (
    id          NUMBER GENERATED ALWAYS AS IDENTITY,
    email       VARCHAR2(100 CHAR) CONSTRAINT nn_usuari_email NOT NULL,
    nom         VARCHAR2(100 CHAR) CONSTRAINT nn_usuari_nom NOT NULL,
    -- Es guardarà el hash (p. ex. BCrypt, 60 caràcters), mai la contrasenya en clar
    contrasenya VARCHAR2(100 CHAR) CONSTRAINT nn_usuari_contrasenya NOT NULL,
    pais        VARCHAR2(100 CHAR),
    provincia   VARCHAR2(100 CHAR),
    codi_postal VARCHAR2(10 CHAR),
    ciutat      VARCHAR2(100 CHAR),
    direccio    VARCHAR2(150 CHAR),

    CONSTRAINT pk_usuari       PRIMARY KEY (id),
    CONSTRAINT uq_usuari_email UNIQUE (email)
);

-- ---------------------------------------------------------------------
-- CISTELLA (1:1 amb USUARI)
-- ---------------------------------------------------------------------
CREATE TABLE cistella (
    id        NUMBER GENERATED ALWAYS AS IDENTITY,
    id_usuari NUMBER CONSTRAINT nn_cistella_id_usuari NOT NULL,

    CONSTRAINT pk_cistella           PRIMARY KEY (id),
    CONSTRAINT uq_cistella_id_usuari UNIQUE (id_usuari),
    CONSTRAINT fk_cistella_usuari    FOREIGN KEY (id_usuari)
        REFERENCES usuari(id) ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- INGREDIENT
-- ---------------------------------------------------------------------
CREATE TABLE ingredient (
    id  NUMBER GENERATED ALWAYS AS IDENTITY,
    nom VARCHAR2(100 CHAR) CONSTRAINT nn_ingredient_nom NOT NULL,

    CONSTRAINT pk_ingredient     PRIMARY KEY (id),
    CONSTRAINT uq_ingredient_nom UNIQUE (nom)
);

-- ---------------------------------------------------------------------
-- PERFUM
-- ---------------------------------------------------------------------
CREATE TABLE perfum (
    id           NUMBER GENERATED ALWAYS AS IDENTITY,
    id_categoria NUMBER CONSTRAINT nn_perfum_id_categoria NOT NULL,
    nom          VARCHAR2(100 CHAR) CONSTRAINT nn_perfum_nom NOT NULL,
    descripcio   VARCHAR2(500 CHAR) CONSTRAINT nn_perfum_descripcio NOT NULL,
    -- Preu sense IVA
    preu         NUMBER(6,2) CONSTRAINT nn_perfum_preu NOT NULL,
    id_iva       NUMBER CONSTRAINT nn_perfum_id_iva NOT NULL,
    -- El contingut sempre serà en mil·lilitres
    contingut    NUMBER(4) CONSTRAINT nn_perfum_contingut NOT NULL,

    CONSTRAINT pk_perfum           PRIMARY KEY (id),
    CONSTRAINT fk_perfum_categoria FOREIGN KEY (id_categoria) REFERENCES categoria(id),
    CONSTRAINT fk_perfum_iva       FOREIGN KEY (id_iva) REFERENCES iva(id),
    CONSTRAINT ck_perfum_preu      CHECK (preu >= 0),
    CONSTRAINT ck_perfum_contingut CHECK (contingut > 0)
);

-- ---------------------------------------------------------------------
-- IMATGE (relació "mostra" amb PERFUM, 1:N)
-- ordre = posició de la imatge a la fitxa; la d'ordre 1 és la principal
-- (la que es mostra al catàleg).
-- ---------------------------------------------------------------------
CREATE TABLE imatge (
    id        NUMBER GENERATED ALWAYS AS IDENTITY,
    id_perfum NUMBER CONSTRAINT nn_imatge_id_perfum NOT NULL,
    url       VARCHAR2(300 CHAR) CONSTRAINT nn_imatge_url NOT NULL,
    ordre     NUMBER(2) CONSTRAINT nn_imatge_ordre NOT NULL,

    CONSTRAINT pk_imatge              PRIMARY KEY (id),
    CONSTRAINT fk_imatge_perfum       FOREIGN KEY (id_perfum)
        REFERENCES perfum(id) ON DELETE CASCADE,
    CONSTRAINT uq_imatge_perfum_ordre UNIQUE (id_perfum, ordre),
    CONSTRAINT ck_imatge_ordre        CHECK (ordre > 0)
);

-- ---------------------------------------------------------------------
-- INGREDIENT_PERFUM (relació "té", N:M)
-- ---------------------------------------------------------------------
CREATE TABLE ingredient_perfum (
    id_perfum     NUMBER CONSTRAINT nn_ing_perf_id_perfum NOT NULL,
    id_ingredient NUMBER CONSTRAINT nn_ing_perf_id_ingredient NOT NULL,
    quantitat     NUMBER(2) CONSTRAINT nn_ing_perf_quantitat NOT NULL,

    CONSTRAINT pk_ingredient_perfum PRIMARY KEY (id_perfum, id_ingredient),
    CONSTRAINT fk_ing_perf_perfum     FOREIGN KEY (id_perfum)
        REFERENCES perfum(id) ON DELETE CASCADE,
    CONSTRAINT fk_ing_perf_ingredient FOREIGN KEY (id_ingredient)
        REFERENCES ingredient(id),
    CONSTRAINT ck_ing_perf_quantitat  CHECK (quantitat > 0)
);

-- ---------------------------------------------------------------------
-- PERFUM_CISTELLA (relació "conté", N:M)
-- ---------------------------------------------------------------------
CREATE TABLE perfum_cistella (
    id_perfum   NUMBER CONSTRAINT nn_perf_cist_id_perfum NOT NULL,
    id_cistella NUMBER CONSTRAINT nn_perf_cist_id_cistella NOT NULL,
    quantitat   NUMBER(2) CONSTRAINT nn_perf_cist_quantitat NOT NULL,

    CONSTRAINT pk_perfum_cistella   PRIMARY KEY (id_perfum, id_cistella),
    CONSTRAINT fk_perf_cist_perfum   FOREIGN KEY (id_perfum)
        REFERENCES perfum(id) ON DELETE CASCADE,
    CONSTRAINT fk_perf_cist_cistella FOREIGN KEY (id_cistella)
        REFERENCES cistella(id) ON DELETE CASCADE,
    CONSTRAINT ck_perf_cist_quantitat CHECK (quantitat > 0)
);

-- ---------------------------------------------------------------------
-- COMANDA (relació "fa" amb USUARI, 1:N)
-- ---------------------------------------------------------------------
CREATE TABLE comanda (
    id        NUMBER GENERATED ALWAYS AS IDENTITY,
    id_usuari NUMBER CONSTRAINT nn_comanda_id_usuari NOT NULL,
    data      TIMESTAMP DEFAULT SYSTIMESTAMP CONSTRAINT nn_comanda_data NOT NULL,
    -- Total amb IVA, calculat pel servidor a partir de les línies
    total     NUMBER(10,2) CONSTRAINT nn_comanda_total NOT NULL,

    CONSTRAINT pk_comanda        PRIMARY KEY (id),
    CONSTRAINT fk_comanda_usuari FOREIGN KEY (id_usuari) REFERENCES usuari(id),
    CONSTRAINT ck_comanda_total  CHECK (total >= 0)
);

-- ---------------------------------------------------------------------
-- LINIA_COMANDA (relació "inclou", N:M)
-- Es copien preu i IVA del moment de la compra per conservar
-- el total històric encara que canviï el catàleg.
-- ---------------------------------------------------------------------
CREATE TABLE linia_comanda (
    id_comanda      NUMBER CONSTRAINT nn_lin_com_id_comanda NOT NULL,
    id_perfum       NUMBER CONSTRAINT nn_lin_com_id_perfum NOT NULL,
    quantitat       NUMBER(2) CONSTRAINT nn_lin_com_quantitat NOT NULL,
    preu_unitari    NUMBER(6,2) CONSTRAINT nn_lin_com_preu_unitari NOT NULL,
    percentatge_iva NUMBER(5,2) CONSTRAINT nn_lin_com_percentatge_iva NOT NULL,

    CONSTRAINT pk_linia_comanda     PRIMARY KEY (id_comanda, id_perfum),
    CONSTRAINT fk_lin_com_comanda   FOREIGN KEY (id_comanda)
        REFERENCES comanda(id) ON DELETE CASCADE,
    CONSTRAINT fk_lin_com_perfum    FOREIGN KEY (id_perfum) REFERENCES perfum(id),
    CONSTRAINT ck_lin_com_quantitat CHECK (quantitat > 0),
    CONSTRAINT ck_lin_com_preu      CHECK (preu_unitari >= 0),
    CONSTRAINT ck_lin_com_iva       CHECK (percentatge_iva BETWEEN 0 AND 100)
);