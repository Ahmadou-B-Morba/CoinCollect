
--- 1. Alimentation de la table P09_PIECE
INSERT INTO P09_PIECE (piece_lib, piece_val_mon) VALUES
('1 centime', 0.01),
('2 centimes', 0.02),
('5 centimes', 0.05),
('10 centimes', 0.10),
('20 centimes', 0.20),
('50 centimes', 0.50),
('1 euro', 1.00),
('2 euros', 2.00);

--- 2. Alimentation de la table P09_PAYS
INSERT INTO P09_PAYS (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES
('Allemagne', TRUE, 'DE', 'ETAT MEMBRE', 1999),
('France', TRUE, 'FR', 'ETAT MEMBRE', 1999),
('Italie', TRUE, 'IT', 'ETAT MEMBRE', 1999),
('Espagne', TRUE, 'ES', 'ETAT MEMBRE', 1999),
('Belgique', TRUE, 'BE', 'ETAT MEMBRE', 1999),
('Vatican', TRUE, 'VA', 'MICRO-ETAT', 2002),
('Portugal', TRUE, 'PT', 'ETAT MEMBRE', 1999),   
('Grece',    TRUE, 'GR', 'ETAT MEMBRE', 2001),   
('Finlande', TRUE, 'FI', 'ETAT MEMBRE', 1999);   
--- 3. Alimentation de la table P09_COLLECTIONNEUR
INSERT INTO P09_COLLECTIONNEUR (collect_nom, collect_prenom) VALUES
('Dubois', 'Marc'),
('Lefevre', 'Sophie'),
('Garcia', 'Antonio'),
('Muller', 'Erika');

--- 4. Alimentation de la table P09_EMISSION
INSERT INTO P09_EMISSION (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES
('Standard 2002', '2002', 'Paris', 5000000),
('J. Chirac', '2008', 'Rome', 1000000),
('50 ans Traité de Rome', '2007', 'Berlin', 2000000),
('Commune de Paris', '2021', 'Madrid', 50000),
('Jeux Olympiques Athenes 2004', '2004', 'Athenes', 34500000),
('Elargissement UE 2004',        '2004', 'Helsinki', 995000),
('Serie standard 2002 Portugal', '2002', 'Lisbonne', 3000000);


--- 5. Alimentation de la table P09_VERSION
INSERT INTO P09_VERSION 
(piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type,vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc)
VALUES
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'France'),
    FALSE,
    'Design Marianne, version standard',
    'STANDARD',
    2575,
    'CuNi/CuAlNi',
    'Cannelée fine',
    8.50
),
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '1 euro'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Allemagne'),
    FALSE,
    'Aigle héraldique, version standard',
    'STANDARD',
    2325,
    'CuNi/CuAlNi',
    'Cannelée',
    7.50
),
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '50 centimes'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Italie'),
    FALSE,
    'Statue de Marc Aurèle',
    'STANDARD',
    2425,
    'Nordic Gold',
    'Cannelée',
    7.80
),
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Espagne'),
    TRUE,
    'Commémorative 50 ans Traité de Rome',
    'COMMEMORATIVE',
    2575,
    'CuNi/CuAlNi',
    'Inscription',
    8.50
),
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '1 centime'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Belgique'),
    FALSE,
    'Portrait du Roi Philippe',
    'STANDARD',
    1625,
    'Acier cuivré',
    'Lisse',
    2.30
),
(    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Grece'),
    TRUE,
    '2 euros Grece 2004 - Jeux Olympiques d''Athenes',
    'COMMEMORATIVE',
    2575,
    'CuNi/CuAlNi',
    'Cannelee',
    8.50
),
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Finlande'),
    TRUE,
    '2 euros Finlande 2004 - Elargissement de l''UE',
    'COMMEMORATIVE',
    2575,
    'CuNi/CuAlNi',
    'Cannelee',
    8.50
),
(
    (SELECT piece_id FROM P09_PIECE WHERE piece_lib = '2 euros'),
    (SELECT pays_id  FROM P09_PAYS  WHERE pays_nom  = 'Portugal'),
    FALSE,
    '2 euros Portugal - type standard',
    'STANDARD',
    2575,
    'CuNi/CuAlNi',
    'Cannelee',
    8.50
);


--- 6. Alimentation de la table P09_VERSION_EMISS
INSERT INTO P09_VERSION_EMISS (emiss_id, vers_id) VALUES
(
    (SELECT emiss_id FROM P09_EMISSION WHERE emiss_nom = 'Standard 2002'),
    (SELECT vers_id  FROM P09_VERSION WHERE vers_descrip = 'Design Marianne, version standard')
),
(
    (SELECT emiss_id FROM P09_EMISSION WHERE emiss_nom = 'Standard 2002'),
    (SELECT vers_id  FROM P09_VERSION WHERE vers_descrip = 'Aigle héraldique, version standard')
),
(
    (SELECT emiss_id FROM P09_EMISSION WHERE emiss_nom = 'Standard 2002'),
    (SELECT vers_id  FROM P09_VERSION WHERE vers_descrip = 'Statue de Marc Aurèle')
),
(
    (SELECT emiss_id FROM P09_EMISSION WHERE emiss_nom = '50 ans Traité de Rome'),
    (SELECT vers_id  FROM P09_VERSION WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome')
),
(
    (SELECT emiss_id FROM P09_EMISSION WHERE emiss_nom = 'Standard 2002'),
    (SELECT vers_id  FROM P09_VERSION WHERE vers_descrip = 'Portrait du Roi Philippe')
),
 (
    (SELECT emiss_id FROM P09_EMISSION
     WHERE emiss_nom = 'Jeux Olympiques Athenes 2004'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Grece 2004 - Jeux Olympiques d''Athenes')
),
 (
    (SELECT emiss_id FROM P09_EMISSION
     WHERE emiss_nom = 'Elargissement UE 2004'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Finlande 2004 - Elargissement de l''UE')
),
 (
    (SELECT emiss_id FROM P09_EMISSION
     WHERE emiss_nom = 'Serie standard 2002 Portugal'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Portugal - type standard')
);


--- 7. Alimentation de la table P09_COLLECTION
INSERT INTO P09_COLLECTION (collect_id, vers_id, collect_qtt) VALUES
(
    (SELECT collect_id FROM P09_COLLECTIONNEUR WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),
    (SELECT vers_id FROM P09_VERSION WHERE vers_descrip = 'Design Marianne, version standard'),
    5
),
(
    (SELECT collect_id FROM P09_COLLECTIONNEUR WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),
    (SELECT vers_id FROM P09_VERSION WHERE vers_descrip = 'Portrait du Roi Philippe'),
    10
),
(
    (SELECT collect_id FROM P09_COLLECTIONNEUR WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'),
    (SELECT vers_id FROM P09_VERSION WHERE vers_descrip = 'Aigle héraldique, version standard'),
    2
),
(
    (SELECT collect_id FROM P09_COLLECTIONNEUR WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'),
    (SELECT vers_id FROM P09_VERSION WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome'),
    1
),
(
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Muller' AND collect_prenom = 'Erika'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Finlande 2004 - Elargissement de l''UE'),
    4
),
 (
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Garcia' AND collect_prenom = 'Antonio'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Grece 2004 - Jeux Olympiques d''Athenes'),
    3
),
(
    (SELECT collect_id FROM P09_COLLECTIONNEUR
     WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),
    (SELECT vers_id FROM P09_VERSION
     WHERE vers_descrip = '2 euros Portugal - type standard'),
    2
);



SELECT * from P09_COLLECTIONNEUR;