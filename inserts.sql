-- =====================================================================
-- Projecte 2 - Botiga de perfums (ESSENZA)
-- Script de inserció de dades (Oracle)
-- =====================================================================

-- ---------------------------------------------------------------------
-- CATEGORIA
-- ---------------------------------------------------------------------
INSERT INTO categoria (nom) VALUES ('Jan Pol Guti');
INSERT INTO categoria (nom) VALUES ('Valentina');
INSERT INTO categoria (nom) VALUES ('Ines San Laura');
INSERT INTO categoria (nom) VALUES ('Xanel');
INSERT INTO categoria (nom) VALUES ('Dios');
INSERT INTO categoria (nom) VALUES ('Jorge Arman');
INSERT INTO categoria (nom) VALUES ('Greed');
INSERT INTO categoria (nom) VALUES ('Tom Audi');
INSERT INTO categoria (nom) VALUES ('Germes');
INSERT INTO categoria (nom) VALUES ('Karol Herrero');
INSERT INTO categoria (nom) VALUES ('Versachi');


-- ---------------------------------------------------------------------
-- IVA
-- ---------------------------------------------------------------------
INSERT INTO iva (percentatge) VALUES (21);
INSERT INTO iva (percentatge) VALUES (10);
INSERT INTO iva (percentatge) VALUES (4);

-- ---------------------------------------------------------------------
-- USUARI
-- ---------------------------------------------------------------------
INSERT INTO usuari (email, nom, contrasenya) VALUES ('usuari1@essenza.com', 'Pau Marmi', 'User1_1234!');
INSERT INTO usuari (email, nom, contrasenya) VALUES ('usuari2@essenza.com', 'Derek Posadas', 'User2_5678?');
INSERT INTO usuari (email, nom, contrasenya, pais, provincia, codi_postal, ciutat, direccio) VALUES ('usuari3@essenza.com', 'Laia Puig', 'User3_4821#', 'Espanya', 'Barcelona', '08700', 'Igualada', 'Carrer de Sant Josep, 12');
INSERT INTO usuari (email, nom, contrasenya, pais, provincia, codi_postal, ciutat, direccio) VALUES ('usuari4@essenza.com', 'Marc Soler', 'User4_9137$', 'Espanya', 'Barcelona', '08001', 'Barcelona', 'Carrer Nou de la Rambla, 45');
INSERT INTO usuari (email, nom, contrasenya, pais, provincia, codi_postal, ciutat, direccio) VALUES ('usuari5@essenza.com', 'Núria Vidal', 'User5_2765%', 'Espanya', 'Girona', '17001', 'Girona', 'Carrer Major, 3');
INSERT INTO usuari (email, nom, contrasenya, pais, provincia, codi_postal, ciutat, direccio) VALUES ('usuari6@essenza.com', 'Jordi Ferrer', 'User6_6402!', NULL, NULL, NULL, NULL, NULL);
INSERT INTO usuari (email, nom, contrasenya, pais, provincia, codi_postal, ciutat, direccio) VALUES ('usuari7@essenza.com', 'Aina Roca', 'User7_3519?', 'Espanya', 'Lleida', '25001', 'Lleida', 'Avinguda de Catalunya, 28');
INSERT INTO usuari (email, nom, contrasenya, pais, provincia, codi_postal, ciutat, direccio) VALUES ('usuari8@essenza.com', 'Pol Serra', 'User8_8854#', NULL, NULL, NULL, NULL, NULL);

-- ---------------------------------------------------------------------
-- CISTELLA
-- ---------------------------------------------------------------------
INSERT INTO cistella (id_usuari) VALUES (1);
INSERT INTO cistella (id_usuari) VALUES (2);
INSERT INTO cistella (id_usuari) VALUES (3);
INSERT INTO cistella (id_usuari) VALUES (4);
INSERT INTO cistella (id_usuari) VALUES (5);
INSERT INTO cistella (id_usuari) VALUES (6);
INSERT INTO cistella (id_usuari) VALUES (7);
INSERT INTO cistella (id_usuari) VALUES (8);

-- ---------------------------------------------------------------------
-- INGREDIENT
-- ---------------------------------------------------------------------
INSERT INTO ingredient (nom) VALUES ('Etanol');
INSERT INTO ingredient (nom) VALUES ('Aigua destilada');
INSERT INTO ingredient (nom) VALUES ('Fixador');
INSERT INTO ingredient (nom) VALUES ('Bergamota');
INSERT INTO ingredient (nom) VALUES ('Llimona');
INSERT INTO ingredient (nom) VALUES ('Taronja');
INSERT INTO ingredient (nom) VALUES ('Neroli');
INSERT INTO ingredient (nom) VALUES ('Lavanda');
INSERT INTO ingredient (nom) VALUES ('Rosa');
INSERT INTO ingredient (nom) VALUES ('Gessamí');
INSERT INTO ingredient (nom) VALUES ('Ylang-ylang');
INSERT INTO ingredient (nom) VALUES ('Violeta');
INSERT INTO ingredient (nom) VALUES ('Sàndal');
INSERT INTO ingredient (nom) VALUES ('Cedre');
INSERT INTO ingredient (nom) VALUES ('Vetiver');
INSERT INTO ingredient (nom) VALUES ('Pachulí');
INSERT INTO ingredient (nom) VALUES ('Encens');
INSERT INTO ingredient (nom) VALUES ('Mirra');
INSERT INTO ingredient (nom) VALUES ('Vainilla');
INSERT INTO ingredient (nom) VALUES ('Haba tonka');
INSERT INTO ingredient (nom) VALUES ('Canyella');
INSERT INTO ingredient (nom) VALUES ('Cardamom');
INSERT INTO ingredient (nom) VALUES ('Pebre');
INSERT INTO ingredient (nom) VALUES ('Mesc blanc');
INSERT INTO ingredient (nom) VALUES ('Ambroxan');
INSERT INTO ingredient (nom) VALUES ('Aldehids');
INSERT INTO ingredient (nom) VALUES ('ISO E Super');
INSERT INTO ingredient (nom) VALUES ('Mandarina');
INSERT INTO ingredient (nom) VALUES ('Aranja');
INSERT INTO ingredient (nom) VALUES ('Llima');
INSERT INTO ingredient (nom) VALUES ('Menta');
INSERT INTO ingredient (nom) VALUES ('Romaní');
INSERT INTO ingredient (nom) VALUES ('Farigola');
INSERT INTO ingredient (nom) VALUES ('Sàlvia');
INSERT INTO ingredient (nom) VALUES ('Alfàbrega');
INSERT INTO ingredient (nom) VALUES ('Gingebre');
INSERT INTO ingredient (nom) VALUES ('Clau');
INSERT INTO ingredient (nom) VALUES ('Nou moscada');
INSERT INTO ingredient (nom) VALUES ('Safrà');
INSERT INTO ingredient (nom) VALUES ('Iris');
INSERT INTO ingredient (nom) VALUES ('Muguet');
INSERT INTO ingredient (nom) VALUES ('Tuberosa');
INSERT INTO ingredient (nom) VALUES ('Gardènia');
INSERT INTO ingredient (nom) VALUES ('Magnòlia');
INSERT INTO ingredient (nom) VALUES ('Peònia');
INSERT INTO ingredient (nom) VALUES ('Orquídia');
INSERT INTO ingredient (nom) VALUES ('Flor de taronger');
INSERT INTO ingredient (nom) VALUES ('Gerani');
INSERT INTO ingredient (nom) VALUES ('Heliotrop');
INSERT INTO ingredient (nom) VALUES ('Cacau');
INSERT INTO ingredient (nom) VALUES ('Cafè');
INSERT INTO ingredient (nom) VALUES ('Mel');
INSERT INTO ingredient (nom) VALUES ('Caramel');
INSERT INTO ingredient (nom) VALUES ('Ametlla');
INSERT INTO ingredient (nom) VALUES ('Coco');
INSERT INTO ingredient (nom) VALUES ('Préssec');
INSERT INTO ingredient (nom) VALUES ('Pera');
INSERT INTO ingredient (nom) VALUES ('Poma');
INSERT INTO ingredient (nom) VALUES ('Pinya');
INSERT INTO ingredient (nom) VALUES ('Gerds');
INSERT INTO ingredient (nom) VALUES ('Cassis');
INSERT INTO ingredient (nom) VALUES ('Maduixa');
INSERT INTO ingredient (nom) VALUES ('Figa');
INSERT INTO ingredient (nom) VALUES ('Cuir');
INSERT INTO ingredient (nom) VALUES ('Tabac');
INSERT INTO ingredient (nom) VALUES ('Oud');
INSERT INTO ingredient (nom) VALUES ('Ambre');
INSERT INTO ingredient (nom) VALUES ('Benjuí');
INSERT INTO ingredient (nom) VALUES ('Làbdanum');
INSERT INTO ingredient (nom) VALUES ('Ciprès');
INSERT INTO ingredient (nom) VALUES ('Pi');
INSERT INTO ingredient (nom) VALUES ('Bedoll');
INSERT INTO ingredient (nom) VALUES ('Molsa de roure');
INSERT INTO ingredient (nom) VALUES ('Notes marines');
INSERT INTO ingredient (nom) VALUES ('Te verd');
INSERT INTO ingredient (nom) VALUES ('Te negre');
INSERT INTO ingredient (nom) VALUES ('Rom');

-- ---------------------------------------------------------------------
-- PERFUM
-- ---------------------------------------------------------------------
-- id_iva: 1 = 21%, 2 = 10%, 3 = 4%
-- 1. Jan Pol Guti
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (1, 'Le Mascle', 'Fragància masculina fresca i especiada amb lavanda, cardamom i un fons càlid de vainilla.', 89.00, 1, 125);
-- 2. Jan Pol Guti
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (1, 'Escàndol', 'Fragància femenina intensa amb gessamí, notes de taronja i un fons de pachulí.', 95.00, 1, 80);
-- 3. Valentina
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (2, 'Nascut a Roma', 'Perfum masculí modern amb vetiver, pebre i vainilla.', 110.00, 1, 100);
-- 4. Ines San Laura
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (3, 'Opi Negre', 'Fragància femenina addictiva amb vainilla, flors blanques i un toc de pebre.', 125.00, 1, 90);
-- 5. Ines San Laura
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (3, 'Lliure', 'Perfum femení floral amb lavanda, taronja i vainilla.', 99.00, 2, 50);
-- 6. Xanel
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (4, 'Nº 6', 'Clàssic floral amb aldehids, rosa, gessamí i ylang-ylang.', 150.00, 1, 100);
-- 7. Xanel
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (4, 'Blau de Xanel', 'Fragància masculina amb llimona, encens i fusta de cedre.', 135.00, 1, 100);
-- 8. Dios
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (5, 'Salvatge', 'Fragància masculina fresca amb bergamota, pebre i ambroxan.', 120.00, 1, 100);
-- 9. Dios
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (5, 'J''estimo', 'Perfum femení floral amb rosa, gessamí i ylang-ylang.', 105.00, 2, 50);
-- 10. Jorge Arman
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (6, 'Aigua de Jorge', 'Fragància aquàtica i cítrica amb bergamota, llimona i neroli.', 85.00, 3, 100);
-- 11. Greed
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (7, 'Aventures', 'Perfum masculí de luxe amb bergamota, cedre, pachulí i mesc blanc.', 295.00, 1, 100);
-- 12. Tom Audi
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (8, 'Tabac Vainilla', 'Fragància unisex càlida amb vainilla, haba tonka i canyella.', 240.00, 1, 50);
-- 13. Germes
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (9, 'Terra de Germes', 'Perfum masculí terrós amb taronja, vetiver i cedre.', 115.00, 2, 100);
-- 14. Karol Herrero
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (10, 'Bona Noia', 'Fragància femenina amb gessamí, rosa i haba tonka.', 118.00, 1, 80);
-- 15. Versachi
INSERT INTO perfum (id_categoria, nom, descripcio, preu, id_iva, contingut) VALUES (11, 'Cupido', 'Fragància masculina dolça amb llimona, haba tonka i vainilla.', 92.00, 3, 100);

-- ---------------------------------------------------------------------
-- IMATGE
-- ---------------------------------------------------------------------
-- JanPolGuti - Le Mascle
INSERT INTO imatge (id_perfum, url, ordre) VALUES (1, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (1, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310457/JanPolGuti-LeMascle1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (1, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310606/JanPolGuti-LeMascle2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (1, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310630/JanPolGuti-LeMascle3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (1, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310655/JanPolGuti-LeMascle4.png', 5);
-- JanPolGuti - Escandal
INSERT INTO imatge (id_perfum, url, ordre) VALUES (2, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (2, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310705/JanPolGuti-Escandol1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (2, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310706/JanPolGuti-Escandol2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (2, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310706/JanPolGuti-Escandol3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (2, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310706/JanPolGuti-Escandol4.png', 5);
-- Valentina - Nascut a Roma
INSERT INTO imatge (id_perfum, url, ordre) VALUES (3, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (3, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310772/Valentina-NascutARoma1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (3, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310771/Valentina-NascutARoma2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (3, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310771/Valentina-NascutARoma3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (3, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796310772/Valentina-NascutARoma4.png', 5);
-- Ines San Laura - Opi Negre
INSERT INTO imatge (id_perfum, url, ordre) VALUES (4, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (4, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311059/InesSanLaura-OpiNegre1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (4, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311060/InesSanLaura-OpiNegre2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (4, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311060/InesSanLaura-OpiNegre3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (4, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311059/InesSanLaura-OpiNegre4.png', 5);
-- Ines San Laura - Lliure
INSERT INTO imatge (id_perfum, url, ordre) VALUES (5, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (5, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311298/InesSanLaura-Lliure1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (5, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311298/InesSanLaura-Lliure2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (5, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311299/InesSanLaura-Lliure3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (5, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311297/InesSanLaura-Lliure4.png', 5);
-- Xanel - Nº 6
INSERT INTO imatge (id_perfum, url, ordre) VALUES (6, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (6, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311614/Xanel-N%C2%BA61.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (6, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311614/Xanel-N%C2%BA62.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (6, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311615/Xanel-N%C2%BA63.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (6, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311615/Xanel-N%C2%BA64.png', 5);
-- Xanel - Blau de Xanel
INSERT INTO imatge (id_perfum, url, ordre) VALUES (7, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (7, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311920/Xanel-BlauDeXanel1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (7, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311919/Xanel-BlauDeXanel2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (7, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311920/Xanel-BlauDeXanel3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (7, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796311920/Xanel-BlauDeXanel4.png', 5);
-- Dios - Salvatge
INSERT INTO imatge (id_perfum, url, ordre) VALUES (8, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (8, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312125/Dios-Salvatge1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (8, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312126/Dios-Salvatge2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (8, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312126/Dios-Salvatge3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (8, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312128/Dios-Salvatge4.png', 5);
-- Dios - J''estimo
INSERT INTO imatge (id_perfum, url, ordre) VALUES (9, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (9, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312445/Dios-J_estimo1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (9, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312446/Dios-J_estimo2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (9, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312447/Dios-J_estimo3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (9, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312444/Dios-J_estimo4.png', 5);
-- Jorge Arman - Aigua de Jorge
INSERT INTO imatge (id_perfum, url, ordre) VALUES (10, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (10, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312649/JorgeArman-AiguaDeJorge1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (10, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312646/JorgeArman-AiguaDeJorge2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (10, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312647/JorgeArman-AiguaDeJorge3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (10, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312648/JorgeArman-AiguaDeJorge4.png', 5);
-- Greed - Aventures
INSERT INTO imatge (id_perfum, url, ordre) VALUES (11, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (11, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312862/Greed-Aventures1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (11, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312864/Greed-Aventures2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (11, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312861/Greed-Aventures3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (11, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796312862/Greed-Aventures4.png', 5);
-- Tom Audi - Tabac Vainilla
INSERT INTO imatge (id_perfum, url, ordre) VALUES (12, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (12, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313082/TomAudi-TabacVainilla1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (12, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313083/TomAudi-TabacVainilla2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (12, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313083/TomAudi-TabacVainilla3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (12, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313084/TomAudi-TabacVainilla4.png', 5);
-- Germes - Terra de Germes
INSERT INTO imatge (id_perfum, url, ordre) VALUES (13, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (13, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313317/Germes-TerraDeGermes1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (13, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313319/Germes-TerraDeGermes2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (13, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313316/Germes-TerraDeGermes3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (13, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313317/Germes-TerraDeGermes4.png', 5);
-- Karol Herrero - Bona noia
INSERT INTO imatge (id_perfum, url, ordre) VALUES (14, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (14, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313557/KarolHerrero-BonaNoia1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (14, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313559/KarolHerrero-BonaNoia2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (14, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313556/KarolHerrero-BonaNoia3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (14, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313557/KarolHerrero-BonaNoia4.png', 5);
-- Verachi - Cupido
INSERT INTO imatge (id_perfum, url, ordre) VALUES (15, 'https://res.cloudinary.com/nrnw845x/image/upload/f_auto,q_auto/PerfumPerDefecte', 1);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (15, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313806/Versachi-Cupido1.png', 2);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (15, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313808/Versachi-Cupido2.png', 3);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (15, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313804/Versachi-Cupido3.png', 4);
INSERT INTO imatge (id_perfum, url, ordre) VALUES (15, 'https://res.cloudinary.com/nrnw845x/image/upload/v1796313805/Versachi-Cupido4.png', 5);

-- ---------------------------------------------------------------------
-- INGREDIENT_PERFUM
-- ---------------------------------------------------------------------
-- Le Mascle
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (1, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (1, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (1, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (1, 8);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (1, 22);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (1, 19);
-- Escàndol
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (2, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (2, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (2, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (2, 10);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (2, 6);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (2, 16);
-- Nascut a Roma
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (3, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (3, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (3, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (3, 15);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (3, 23);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (3, 19);
-- Opi Negre
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (4, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (4, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (4, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (4, 19);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (4, 10);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (4, 23);
-- Lliure
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (5, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (5, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (5, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (5, 8);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (5, 6);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (5, 19);
-- Nº 6
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 26);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 9);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 10);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (6, 11);
-- Blau de Xanel
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 5);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 17);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 14);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (7, 23);
-- Salvatge
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (8, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (8, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (8, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (8, 4);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (8, 23);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (8, 25);
-- J'estimo
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (9, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (9, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (9, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (9, 9);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (9, 10);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (9, 11);
-- Aigua de Jorge
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (10, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (10, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (10, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (10, 4);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (10, 5);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (10, 7);
-- Aventures
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 4);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 24);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 14);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (11, 16);
-- Tabac Vainilla
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (12, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (12, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (12, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (12, 19);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (12, 20);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (12, 21);
-- Terra de Germes
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (13, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (13, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (13, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (13, 6);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (13, 15);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (13, 14);
-- Bona Noia
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (14, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (14, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (14, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (14, 10);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (14, 20);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (14, 9);
-- Cupido
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (15, 1);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (15, 2);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (15, 3);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (15, 5);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (15, 20);
INSERT INTO ingredient_perfum (id_perfum, id_ingredient) VALUES (15, 19);

-- ---------------------------------------------------------------------
-- PERFUM_CISTELLA
-- ---------------------------------------------------------------------
INSERT INTO perfum_cistella (id_perfum, id_cistella, quantitat) VALUES (8, 1, 1);   -- Salvatge
INSERT INTO perfum_cistella (id_perfum, id_cistella, quantitat) VALUES (12, 1, 1);   -- Tabac Vainilla
INSERT INTO perfum_cistella (id_perfum, id_cistella, quantitat) VALUES (4, 2, 2);   -- Opi Negre

-- ---------------------------------------------------------------------
-- COMANDA
-- ---------------------------------------------------------------------
-- total = suma de (quantitat * preu_unitari * (1 + percentatge_iva / 100)) de les seves línies
INSERT INTO comanda (id_usuari, data, total) VALUES (1, TIMESTAMP '2026-11-15 18:30:00', 284.49);
INSERT INTO comanda (id_usuari, data, total) VALUES (2, TIMESTAMP '2026-11-20 11:05:00', 278.85);
INSERT INTO comanda (id_usuari, data, total) VALUES (1, TIMESTAMP '2026-11-28 20:45:00', 356.95);

-- ---------------------------------------------------------------------
-- LINIA_COMANDA
-- ---------------------------------------------------------------------
INSERT INTO linia_comanda (id_comanda, id_perfum, quantitat, preu_unitari, percentatge_iva) VALUES (1, 1, 1, 89.00, 21);   -- Le Mascle
INSERT INTO linia_comanda (id_comanda, id_perfum, quantitat, preu_unitari, percentatge_iva) VALUES (1, 10, 2, 85.00, 4);   -- Aigua de Jorge
INSERT INTO linia_comanda (id_comanda, id_perfum, quantitat, preu_unitari, percentatge_iva) VALUES (2, 9, 1, 105.00, 10);   -- J'estimo
INSERT INTO linia_comanda (id_comanda, id_perfum, quantitat, preu_unitari, percentatge_iva) VALUES (2, 7, 1, 135.00, 21);   -- Blau de Xanel
INSERT INTO linia_comanda (id_comanda, id_perfum, quantitat, preu_unitari, percentatge_iva) VALUES (3, 11, 1, 295.00, 21);   -- Aventures

COMMIT;