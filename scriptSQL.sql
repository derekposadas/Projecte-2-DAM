DROP TABLE categoria CASCADE CONSTRAINTS;

CREATE TABLE categoria (
	id	NUMBER GENERATED ALWAYS AS IDENTITY,
	nom	VARCHAR2(100 CHAR) CONSTRAINT nn_categoria_nom NOT NULL,

	CONSTRAINT pk_categoria PRIMARY KEY(id)
);

DROP TABLE iva CASCADE CONSTRAINTS;

CREATE TABLE iva (
	id	    NUMBER GENERATED ALWAYS AS IDENTITY,
	percent	NUMBER(5,2) CONSTRAINT nn_iva_percent NOT NULL,

	CONSTRAINT pk_iva PRIMARY KEY(id)
);

DROP TABLE usuari CASCADE CONSTRAINTS;

CREATE TABLE usuari (
	id          NUMBER GENERATED ALWAYS AS IDENTITY,
	email       VARCHAR2(100 CHAR) CONSTRAINT nn_usuari_email NOT NULL,
    nom         VARCHAR2(100 CHAR) CONSTRAINT nn_usuari_nom NOT NULL,
    contrasenya VARCHAR2(100 CHAR) CONSTRAINT nn_usuari_contrasenya NOT NULL,
    pais        VARCHAR2(100 CHAR),
    provincia   VARCHAR2(100 CHAR),
    codiPostal  NUMBER,
    ciutat      VARCHAR2(100 CHAR),
    direccio    VARCHAR2(150 CHAR),

	CONSTRAINT pk_usuari PRIMARY KEY(id)
);

DROP TABLE cistella CASCADE CONSTRAINTS;

CREATE TABLE cistella (
    id          NUMBER GENERATED ALWAYS AS IDENTITY,
    idUsuari    NUMBER,

    CONSTRAINT pk_cistella PRIMARY KEY(id),
    CONSTRAINT fk_cistella_usuari FOREIGN KEY(idUsuari) REFERENCES usuari(id)
);

DROP TABLE ingredient CASCADE CONSTRAINTS;

CREATE TABLE ingredient (
    id      NUMBER GENERATED ALWAYS AS IDENTITY,
    nom     VARCHAR2(100 CHAR) CONSTRAINT nn_ingredient_nom NOT NULL,

    CONSTRAINT pk_ingredient PRIMARY KEY(id)
);

DROP TABLE perfum CASCADE CONSTRAINTS;

CREATE TABLE perfum (
    id          NUMBER GENERATED ALWAYS AS IDENTITY,
    idCategoria NUMBER CONSTRAINT nn_perfum_categoria NOT NULL,
    nom         VARCHAR2(100 CHAR) CONSTRAINT nn_perfum_nom NOT NULL,
    descripcio  VARCHAR2(100 CHAR) CONSTRAINT nn_perfum_descripcio NOT NULL,
    preu        NUMBER(6,2) CONSTRAINT nn_perfum_preu NOT NULL,
    idIva       NUMBER CONSTRAINT nn_perfum_iva NOT NULL,
    -- El contingut sempre sera en mililitres
    contingut   NUMBER(4) CONSTRAINT nn_perfum_contingut NOT NULL,
    imatge      VARCHAR2(100 CHAR) CONSTRAINT nn_perfum_imatge NOT NULL,

    CONSTRAINT pk_perfum PRIMARY KEY(id),
    CONSTRAINT fk_perfum_categoria FOREIGN KEY(idCategoria) REFERENCES categoria(id),
    CONSTRAINT fk_perfum_iva FOREIGN KEY(idIva) REFERENCES iva(id)
);

DROP TABLE ingredient_perfum CASCADE CONSTRAINTS;

CREATE TABLE ingredient_perfum (
    idPerfum        NUMBER CONSTRAINT nn_ingredient_perfum_idPerfum NOT NULL,
    idIngredient    NUMBER CONSTRAINT nn_ingredient_perfum_idIngredient NOT NULL,
    quantitat       NUMBER(2) CONSTRAINT nn_ingredient_perfum_quantitat NOT NULL,

    CONSTRAINT pk_ingredient_perfum PRIMARY KEY(idPerfum, idIngredient),
    CONSTRAINT fk_ingredient_perfum_perfum FOREIGN KEY(idPerfum) REFERENCES perfum(id),
    CONSTRAINT fk_ingredient_perfum_ingredient FOREIGN KEY(idIngredient) REFERENCES ingredient(id)
);

DROP TABLE perfum_cistella CASCADE CONSTRAINTS;

CREATE TABLE perfum_cistella (
    idPerfum        NUMBER CONSTRAINT nn_perfum_cistella_idPerfum NOT NULL,
    idCistella      NUMBER CONSTRAINT nn_perfum_cistella_idCistella NOT NULL,
    quantitat       NUMBER(2) CONSTRAINT nn_perfum_cistella_quantitat NOT NULL,

    CONSTRAINT pk_perfum_cistella PRIMARY KEY(idPerfum, idIngredient),
    CONSTRAINT fk_perfum_cistella_perfum FOREIGN KEY(idPerfum) REFERENCES perfum(id),
    CONSTRAINT fk_perfum_cistella_cistella FOREIGN KEY(idCistella) REFERENCES cistella(id)
);