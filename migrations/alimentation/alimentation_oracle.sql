

-- 1. Alimentation de la table P09_PIECE
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('1 centime', 0.01);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('2 centimes', 0.02);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('5 centimes', 0.05);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('10 centimes', 0.10);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('20 centimes', 0.20);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('50 centimes', 0.50);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('1 euro', 1.00);
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES ('2 euros', 2.00);


-- 2. Alimentation de la table P09_PAYS
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Allemagne', 1, 'DE', 'ETAT MEMBRE', 1999);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('France', 1, 'FR', 'ETAT MEMBRE', 1999);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Italie', 1, 'IT', 'ETAT MEMBRE', 1999);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Espagne', 1, 'ES', 'ETAT MEMBRE', 1999);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Belgique', 1, 'BE', 'ETAT MEMBRE', 1999);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Vatican', 1, 'VA', 'MICRO-ETAT', 2002);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Portugal', 1, 'PT', 'ETAT MEMBRE', 1999);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Grece',    1, 'GR', 'ETAT MEMBRE', 2001);
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES ('Finlande', 1, 'FI', 'ETAT MEMBRE', 1999);



-- 3. Alimentation de la table P09_COLLECTIONNEUR
INSERT INTO P09_COLLECTIONNEUR (collect_nom, collect_prenom) VALUES ('Dubois', 'Marc');        
INSERT INTO P09_COLLECTIONNEUR (collect_nom, collect_prenom) VALUES ('Lefevre', 'Sophie');      
INSERT INTO P09_COLLECTIONNEUR (collect_nom, collect_prenom) VALUES ('Garcia', 'Antonio');      
INSERT INTO P09_COLLECTIONNEUR (collect_nom, collect_prenom) VALUES ('Muller', 'Erika');        


-- 4. Alimentation de la table P09_EMISSIONS
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES ('Série Standard 2002', '2002', 'Paris', 5000000);
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES ('50 ans Traité de Rome', '2007', 'Berlin', 2000000);
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES ('Commémorative 2024', '2024', 'Rome', 50000); 
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES ('25 ans de l''Euro', '2024', 'Madrid', 300000);     
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES('Jeux Olympiques Athenes 2004', '2004', 'Athenes', 34500000);
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES('Elargissement UE 2004', '2004', 'Helsinki', 995000);
INSERT INTO P09_EMISSIONS (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES('Serie standard 2002 Portugal', '2002', 'Lisbonne', 3000000);
 


-- 5. Alimentation de la table P09_VERSION
INSERT INTO P09_VERSION
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)VALUES
  ((SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),(SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'France'),0,'Design Marianne (2 euros France)','STANDARD',25.75,'CuNi/CuAlNi','Cannelée fine',8.50);

INSERT INTO P09_VERSION
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)VALUES 
((SELECT piece_id FROM P09_PIECE WHERE piece_lib = '1 euro'),(SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Allemagne'),0,'Aigle héraldique (1 euro Allemagne)','STANDARD',23.25,'CuAlNi/CuNi','Cannelée interrompue',7.50);

INSERT INTO P09_VERSION
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)VALUES
 ((SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),(SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Espagne'),1,'Commémorative 50 ans Traité de Rome (2 euros Espagne)','COMMEMORATIVE',25.75,'CuNi/CuAlNi','Inscription',8.50);

INSERT INTO P09_VERSION(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)VALUES
  ((SELECT piece_id FROM P09_PIECE WHERE piece_lib = '50 centimes'), (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Italie'),0,'Statue de Marc Aurèle (50 centimes Italie)','STANDARD', 24.25,'Nordic Gold','Cannelée',7.80);

INSERT INTO P09_VERSION(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)VALUES
 ((SELECT piece_id FROM P09_PIECE WHERE piece_lib = '1 centime'),(SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Belgique'),0,'Portrait du Roi (1 centime Belgique)','STANDARD',16.25,'Acier cuivré','Lisse',2.30);

INSERT INTO P09_VERSION 
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,
 vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)
VALUES (
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Grece'),
    1,
    '2 euros Grece 2004 - Jeux Olympiques d''Athenes',
    'COMMEMORATIVE',
    25.75,
    'CuNi/CuAlNi',
    'Cannelee',
    8.50
);

INSERT INTO P09_VERSION 
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,
 vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)
VALUES (
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Finlande'),
    1,
    '2 euros Finlande 2004 - Elargissement de l''UE',
    'COMMEMORATIVE',
    25.75,
    'CuNi/CuAlNi',
    'Cannelee',
    8.50
);

INSERT INTO P09_VERSION
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,
 vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)
VALUES (
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Portugal'),
    0,
    '2 euros Portugal - type standard',
    'STANDARD',
    25.75,
    'CuNi/CuAlNi',
    'Cannelee',
    8.50
);



-- 6. Alimentation de la table P09_COLLECTION
-- Dubois Marc → 5 exemplaires de "Design Marianne (2 euros France)"
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Design Marianne (2 euros France)'),
    5
);

-- Dubois Marc → 10 exemplaires de "Portrait du Roi (1 centime Belgique)"
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Portrait du Roi (1 centime Belgique)'),
    10
);

-- Lefevre Sophie → 2 exemplaires de "Aigle héraldique (1 euro Allemagne)"
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Aigle héraldique (1 euro Allemagne)'),
    2
);

-- Lefevre Sophie → 1 exemplaire de "Commémorative 50 ans Traité de Rome (2 euros Espagne)"
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome (2 euros Espagne)'),
    1
);

-- Garcia Antonio → 3 exemplaires de "Statue de Marc Aurèle (50 centimes Italie)"
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Garcia' AND collect_prenom = 'Antonio'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Statue de Marc Aurèle (50 centimes Italie)'),
    3
);
-- Erika Muller possède 4 pièces Finlande élargissement UE
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Muller' AND collect_prenom = 'Erika'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Finlande 2004 - Elargissement de l''UE'),
    4
);

-- Antonio Garcia possède 3 pièces Grèce JO 2004
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Garcia' AND collect_prenom = 'Antonio'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Grece 2004 - Jeux Olympiques d''Athenes'),
    3
);

-- Marc Dubois possède 2 pièces Portugal standard
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt)
VALUES (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Portugal - type standard'),
    2
);


-- 7. Alimentation de la table P09_VERSION_EMISS
-- "Design Marianne (2 euros France)" émise dans "Série Standard 2002"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Série Standard 2002'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Design Marianne (2 euros France)')
);

-- "Aigle héraldique (1 euro Allemagne)" émise dans "Série Standard 2002"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Série Standard 2002'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Aigle héraldique (1 euro Allemagne)')
);

-- "Commémorative 50 ans Traité de Rome (2 euros Espagne)" émise dans "50 ans Traité de Rome"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = '50 ans Traité de Rome'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome (2 euros Espagne)')
);

-- "Statue de Marc Aurèle (50 centimes Italie)" émise dans "Série Standard 2002"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Série Standard 2002'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Statue de Marc Aurèle (50 centimes Italie)')
);

-- "Portrait du Roi (1 centime Belgique)" émise dans "Série Standard 2002"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Série Standard 2002'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Portrait du Roi (1 centime Belgique)')
);

-- "Design Marianne (2 euros France)" aussi liée à "25 ans de l'Euro"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = '25 ans de l''Euro'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = 'Design Marianne (2 euros France)')
);
-- 2 € Grece 2004 JO Athens ↔ "Jeux Olympiques Athenes 2004"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Jeux Olympiques Athenes 2004'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Grece 2004 - Jeux Olympiques d''Athenes')
);

-- 2 € Finlande 2004 UE ↔ "Elargissement UE 2004"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Elargissement UE 2004'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Finlande 2004 - Elargissement de l''UE')
);

-- 2 € Portugal standard ↔ "Serie standard 2002 Portugal"
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id)
VALUES (
    (SELECT emiss_id FROM P09_EMISSIONS
     WHERE emiss_nom = 'Serie standard 2002 Portugal'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Portugal - type standard')
);


COMMIT;
