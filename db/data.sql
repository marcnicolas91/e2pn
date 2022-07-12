-- rm -r app/__pycache__ __pycache__ app.db migrations
-- flask db init
-- flask db migrate
-- flask db upgrade
-- make db
-- >>> insert into …

-- Material
-- status IN ('inconnu', 'défectueux', 'défaillant', 'fonctionnel')
INSERT INTO material 
  (id, reference, type, status, id_brand)
VALUES
  (1, 'XY-33-AB', 12, 'fonctionnel', 7)
, (2, 'RT-10-VB', 3, 'fonctionnel', 23)
, (3, 'AZER-77', 15, 'inconnu', 5)
, (4, 'RT-2000', 10, 'fonctionnel', 7)
, (5, 'WX-CV-44', 8, 'défaillant', 11)
;


-- Stored
INSERT INTO Stored 
  (id_material, id_place, booked_on, who, why)
VALUES
  (1, 3, '2022-09-15', 'Marie', 'TP M1')
, (1, 2, '2022-10-10', '', '')
, (3, 1, '2022-01-01', '', '')
, (4, 4, '2022-09-05', 'Pierre', 'TD L2')
, (5, 4, '2022-09-15', 'Pierre', 'TD L2')
;

-- Place
INSERT INTO Place 
  (id, building, room)
VALUES
  (1, 'Bat.100', 'réserve')
, (2, 'Bat.100', 'réparation')
, (3, 'Bat.100', 'salle de manip 1')
, (4, 'Bat.100', 'salle de manip 2')
;

-- Comment
-- status IN ('', 'validé', 'archivé')
INSERT INTO Comment
  (id, id_material, comment_txt, ens_name, ens_mail, status, added_on)
VALUES
  (1, 1, 'Marche un coup sur deux', 'Marie', 'marie.tournelle@ipno.in2p3.fr', '', '2022-09-30')
;


-- Repair
-- status IN ('', 'en panne', 'en réparation', 'réparé')
INSERT INTO Repair
  (id, id_material, added, repaired, status)
VALUES
  (1, 2, '2022-09-01', NULL, 'en panne')
, (2, 2, '2022-09-01', '2022-09-10', 'réparé')
;


-- Brand
INSERT INTO Brand
  (id_brand, name)
VALUES
  ( 1, 'ORTEC')
, ( 2, 'SCHLUM B')
, ( 3, 'SAIP')
, ( 4, 'CAEN')
, ( 5, 'HARSHAW')
, ( 6, 'CRC')
, ( 7, 'CAMBERRA')
, ( 8, 'EG&G')
, ( 9, 'LPNHE')
, (10, 'LECROY')
, (11, 'BOITIER')
, (12, 'LRS')
, (13, 'CAMAC')
, (14, 'CERN')
, (15, 'IPN')
, (16, 'BERER')
, (17, 'SIN')
, (18, 'SEP')
, (19, 'INEL')
, (20, 'PHILIPS')
, (21, 'SEN')
, (22, 'IPN-SEP')
, (23, 'TEKTRONIX')
;


-- Type
INSERT INTO Type 
  (id_type, name, subtype_of)
VALUES
  (1, '', NULL)
, (2, 'Alimentation', 1)
, (3, 'Amplificator', 1)
, (4, 'Timing', 1)
, (5, '', 2)
, (6, 'HT G', 2)
, (7, 'HT J', 2)
, (8, '', 3)
, (9, 'Delay Line', 3)
, (10, 'Spectro', 3)
, (11, 'Quad', 3)
, (12, '', 4)
, (13, 'Filters', 4)
, (14, 'Amp', 13)
, (15, 'SCA', 4)
;


