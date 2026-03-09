-- 1. Alimentation de la table P09_Piece
INSERT INTO P09_Piece (piece_lib, piece_val_mon) VALUES
('1 centime', 0.01),
('2 centimes', 0.02),
('5 centimes', 0.05),
('10 centimes', 0.10),
('20 centimes', 0.20),
('50 centimes', 0.50),
('1 euro', 1.00),
('2 euros', 2.00);

-- 2. Alimentation de la table P09_Pays
INSERT INTO P09_Pays (pays_nom, pays_emetteur, pays_iso, pays_etat, pays_adopt_euro) VALUES
('Allemagne', TRUE, 'DE', 'ETAT MEMBRE', 1999),
('France', TRUE, 'FR', 'ETAT MEMBRE', 1999),
('Italie', TRUE, 'IT', 'ETAT MEMBRE', 1999),
('Espagne', TRUE, 'ES', 'ETAT MEMBRE', 1999),
('Belgique', TRUE, 'BE', 'ETAT MEMBRE', 1999),
('Vatican', TRUE, 'VA', 'MICRO-ETAT', 2002),
('Portugal', TRUE, 'PT', 'ETAT MEMBRE', 1999),
('Grece',    TRUE, 'GR', 'ETAT MEMBRE', 2001),
('Finlande', TRUE, 'FI', 'ETAT MEMBRE', 1999);

-- 3. Alimentation de la table P09_Collectionneur
INSERT INTO P09_Collectionneur (collect_nom, collect_prenom) VALUES
('Dubois', 'Marc'),
('Lefevre', 'Sophie'),
('Garcia', 'Antonio'),
('Muller', 'Erika');

-- 4. Alimentation de la table P09_Emission
INSERT INTO P09_Emission (emiss_nom, emiss_annee, emiss_atelier, emiss_qtt) VALUES
('Standard 2002', '2002', 'Paris', 5000000),
('J. Chirac', '2008', 'Rome', 1000000),
('50 ans Traité de Rome', '2007', 'Berlin', 2000000),
('Commune de Paris', '2021', 'Madrid', 50000),
('Jeux Olympiques Athenes 2004', '2004', 'Athenes', 34500000),
('Elargissement UE 2004',        '2004', 'Helsinki', 995000),
('Serie standard 2002 Portugal', '2002', 'Lisbonne', 3000000);

-- 5. Alimentation de la table P09_Version
INSERT INTO P09_Version (piece_id, pays_id, vers_ed_lim, vers_descrip, vers_type, vers_diam_pc, vers_met_pc, vers_tranc_pc, vers_mass_pc) VALUES
((SELECT piece_id FROM P09_Piece where piece_lib ='2 euros'),(SELECT pays_id  FROM P09_Pays  WHERE pays_nom  = 'France'), FALSE, 'Design Marianne, version standard', 'STANDARD', 2575, 'CuNi/CuAlNi', 'Cannelée fine', 8.50),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '1 euro'),(SELECT pays_id  FROM P09_Pays  WHERE pays_nom  = 'Allemagne'), FALSE, 'Aigle héraldique, version standard', 'STANDARD', 2325, 'CuNi/CuAlNi', 'Cannelée', 7.50),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '50 centimes'),(SELECT pays_id  FROM P09_Pays  WHERE pays_nom  = 'Italie'), FALSE, 'Statue de Marc Aurèle', 'STANDARD', 2425, 'Nordic Gold', 'Cannelée', 7.80),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '2 euros'),(SELECT pays_id  FROM P09_Pays  WHERE pays_nom  = 'Espagne'), TRUE, 'Commémorative 50 ans Traité de Rome', 'COMMEMORATIVE', 2575, 'CuNi/CuAlNi', 'Inscription', 8.50),
((SELECT piece_id FROM P09_Piece WHERE piece_lib = '1 centime'),(SELECT pays_id  FROM P09_Pays  WHERE pays_nom  = 'Belgique'),FALSE, 'Portrait du Roi Philippe', 'STANDARD', 1625, 'Acier cuivré', 'Lisse', 2.30);

-- 6. Alimentation de la table P09_VERSION_EMISS
INSERT INTO P09_Version_Emiss (emiss_id, vers_id) VALUES
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'),(SELECT vers_id  FROM P09_Version  WHERE vers_descrip = 'Design Marianne, version standard')), -- Version 1 (2 euros France) a été émise lors de 'Standard 2002' (ID 1)
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'),(SELECT vers_id  FROM P09_Version  WHERE vers_descrip = 'Aigle héraldique, version standard')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'),(SELECT vers_id  FROM P09_Version  WHERE vers_descrip = 'Statue de Marc Aurèle')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = '50 ans Traité de Rome'),(SELECT vers_id  FROM P09_Version  WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome')),
((SELECT emiss_id FROM P09_Emission WHERE emiss_nom = 'Standard 2002'),(SELECT vers_id  FROM P09_Version  WHERE vers_descrip = 'Portrait du Roi Philippe'));

-- 7. Alimentation de la table P09_Collection
INSERT INTO P09_Collection (collect_id, vers_id, collect_qtt) VALUES
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),(SELECT vers_id FROM P09_Version  WHERE vers_descrip = 'Design Marianne, version standard'),  5),
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Dubois' AND collect_prenom = 'Marc'),(SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Portrait du Roi Philippe'),10),
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'),(SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Aigle héraldique, version standard'),2),
((SELECT collect_id FROM P09_Collectionneur WHERE collect_nom = 'Lefevre' AND collect_prenom = 'Sophie'),(SELECT vers_id FROM P09_Version WHERE vers_descrip = 'Commémorative 50 ans Traité de Rome'),1);
