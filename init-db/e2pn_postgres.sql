-- Import PostgreSQL - e2pn (généré depuis SQLite)
BEGIN;

SET session_replication_role = replica;  -- désactive les FK pendant l'import

-- Owner
CREATE TABLE Owner (
	id_owner	SERIAL PRIMARY KEY
,	name	VARCHAR(15)
);
INSERT INTO Owner VALUES(1,'Paris 11');
INSERT INTO Owner VALUES(2,'Paris 6');
INSERT INTO Owner VALUES(3,'Paris 7');
INSERT INTO Owner VALUES(4,'Paris Saclay');
INSERT INTO Owner VALUES(5,'Plateforme');
INSERT INTO Owner VALUES(6,'LPNHE');
INSERT INTO Owner VALUES(7,'Tandem ??');
INSERT INTO Owner VALUES(8,'TP IPN');

-- Brand
CREATE TABLE IF NOT EXISTS Brand (
	id_brand	SERIAL PRIMARY KEY,
	name	TEXT NOT NULL DEFAULT ''
);
INSERT INTO Brand VALUES(1,'BRANDS');
INSERT INTO Brand VALUES(2,'BERER');
INSERT INTO Brand VALUES(3,'BOITIER');
INSERT INTO Brand VALUES(4,'CAEN');
INSERT INTO Brand VALUES(5,'CAMAC');
INSERT INTO Brand VALUES(6,'CAMBERRA');
INSERT INTO Brand VALUES(7,'CERN');
INSERT INTO Brand VALUES(8,'CERN-NP');
INSERT INTO Brand VALUES(9,'CRC');
INSERT INTO Brand VALUES(10,'EG&G');
INSERT INTO Brand VALUES(11,'ELSCINT');
INSERT INTO Brand VALUES(12,'Harshaw');
INSERT INTO Brand VALUES(13,'INEL');
INSERT INTO Brand VALUES(14,'IPN');
INSERT INTO Brand VALUES(15,'IPN-SEP');
INSERT INTO Brand VALUES(16,'LECROY');
INSERT INTO Brand VALUES(17,'LPNHE');
INSERT INTO Brand VALUES(18,'LRS');
INSERT INTO Brand VALUES(19,'NONAME');
INSERT INTO Brand VALUES(20,'ORTEC');
INSERT INTO Brand VALUES(21,'PHILIPS SC.B358');
INSERT INTO Brand VALUES(22,'SAIP');
INSERT INTO Brand VALUES(23,'SCHLUM B');
INSERT INTO Brand VALUES(24,'SCN');
INSERT INTO Brand VALUES(25,'SEN');
INSERT INTO Brand VALUES(26,'SFC');
INSERT INTO Brand VALUES(27,'SIN');
INSERT INTO Brand VALUES(28,'Tektronix');
INSERT INTO Brand VALUES(29,'TENELEC');

-- Role
CREATE TABLE IF NOT EXISTS Role (
	id	INTEGER,
	name	VARCHAR,
	description	VARCHAR
, permissions VARCHAR, update_datetime TIMESTAMP, PRIMARY KEY(id));
INSERT INTO Role VALUES(1,'superadmin','',NULL,NULL);
INSERT INTO Role VALUES(2,'admin','',NULL,NULL);
INSERT INTO Role VALUES(3,'enseignant','',NULL,NULL);

-- Type
CREATE TABLE IF NOT EXISTS Type (
	id_type	INTEGER,
	name	TEXT NOT NULL DEFAULT '',
	subtype_of	INT, ref_prefix TEXT DEFAULT NULL,
	CONSTRAINT pk_type PRIMARY KEY(id_type)
);
INSERT INTO Type VALUES(1,'',NULL,NULL);
INSERT INTO Type VALUES(2,'ALIMENTATION',1,'ALIM-HT');
INSERT INTO Type VALUES(3,'AMPLI',1,'AMP-DIV');
INSERT INTO Type VALUES(4,'ANALYSER',1,NULL);
INSERT INTO Type VALUES(5,'ATTENUATOR',1,'ATTEN');
INSERT INTO Type VALUES(6,'BASIC LOGIC',1,NULL);
INSERT INTO Type VALUES(7,'CABLE',1,'CA');
INSERT INTO Type VALUES(8,'COMPTEUR',1,'COMP');
INSERT INTO Type VALUES(9,'DELAY',1,'DEL');
INSERT INTO Type VALUES(10,'DISCRIMINATOR',1,'DIS-CF');
INSERT INTO Type VALUES(11,'DISTRIBUTEUR',1,'DISTR');
INSERT INTO Type VALUES(12,'DIVISEUR ANALOGIQUE',1,'AN-DIVIS');
INSERT INTO Type VALUES(13,'DUAL LIMITEUR',1,'LIM-DUAL');
INSERT INTO Type VALUES(14,'FAN-IN FAN-OUT',1,'FIFO-LIN');
INSERT INTO Type VALUES(15,'GENERATEUR',1,'GEN');
INSERT INTO Type VALUES(16,'INVERSEUR',1,'INV');
INSERT INTO Type VALUES(17,'MELANGEUR',1,NULL);
INSERT INTO Type VALUES(18,'MULTIPLICITY LOGIC',1,'MULT');
INSERT INTO Type VALUES(19,'OSCILLOSCOPE',1,'OSC');
INSERT INTO Type VALUES(20,'PMT',1,NULL);
INSERT INTO Type VALUES(21,'PREAMP JONCTION',1,'PAMP-JONC');
INSERT INTO Type VALUES(22,'PULSE STRETCHER',1,'PUL-STR');
INSERT INTO Type VALUES(23,'SANS DESIGNATION',1,NULL);
INSERT INTO Type VALUES(24,'SCALER',1,NULL);
INSERT INTO Type VALUES(25,'SELECTEUR MONOCAL',1,'SEL-MON');
INSERT INTO Type VALUES(26,'TIMING',1,'TIM-DIV');
INSERT INTO Type VALUES(27,'TRANSLATEUR',1,'TRAN');
INSERT INTO Type VALUES(28,'',2,NULL);
INSERT INTO Type VALUES(29,'HT',2,'ALIM-HT');
INSERT INTO Type VALUES(30,'HT G',2,'ALIM-HT');
INSERT INTO Type VALUES(31,'HT J',2,'ALIM-HT');
INSERT INTO Type VALUES(32,'',3,NULL);
INSERT INTO Type VALUES(33,'DELAY',3,'DEL');
INSERT INTO Type VALUES(34,'DELAY LINE',3,NULL);
INSERT INTO Type VALUES(35,'QUAD',3,'AMP-QUAD');
INSERT INTO Type VALUES(36,'SPECTRO',3,'AMP-SPE');
INSERT INTO Type VALUES(37,'',4,NULL);
INSERT INTO Type VALUES(38,'Position Sensitive Detector',4,'ANA-POS');
INSERT INTO Type VALUES(39,'PULSE SHAPE',4,'ANA-PUL');
INSERT INTO Type VALUES(40,'SCA',4,NULL);
INSERT INTO Type VALUES(41,'Strobe SCA',4,NULL);
INSERT INTO Type VALUES(42,'',5,'ATTEN');
INSERT INTO Type VALUES(43,'20dB',5,'ATTEN');
INSERT INTO Type VALUES(44,'DUAL',5,'ATTEN');
INSERT INTO Type VALUES(45,'',6,NULL);
INSERT INTO Type VALUES(46,'AND/OR',6,'BL-AND');
INSERT INTO Type VALUES(47,'COINCIDENCE UNIT',6,'BL-COINC');
INSERT INTO Type VALUES(48,'DUAL 3 FOLD  MAJ COINC',6,'BL-COINC');
INSERT INTO Type VALUES(49,'DUAL LINEAR GATE',6,'BL-GATE');
INSERT INTO Type VALUES(50,'FAST COINCIDENCE UNIT ',6,'BL-COINC');
INSERT INTO Type VALUES(51,'FAST LINEAR GATE',6,'BL-GATE');
INSERT INTO Type VALUES(52,'GATE',6,'BL-GATE');
INSERT INTO Type VALUES(53,'LINEAR GATE',6,'BL-GATE');
INSERT INTO Type VALUES(54,'LINEAR GATE STRETCHER',6,'BL-GATE');
INSERT INTO Type VALUES(55,'OR',6,'BL-OR');
INSERT INTO Type VALUES(56,'PROGRAMMABLE',6,'BL-PROG');
INSERT INTO Type VALUES(57,'',7,'CA');
INSERT INTO Type VALUES(58,'NEW PREAMP',7,'CA');
INSERT INTO Type VALUES(59,'',9,'DEL');
INSERT INTO Type VALUES(60,'BOX',9,'DEL-BOX');
INSERT INTO Type VALUES(61,'Q RETARD',9,'DEL');
INSERT INTO Type VALUES(62,'',10,'DIS-CF');
INSERT INTO Type VALUES(63,'CONSTANT FRACTION',10,'DIS-CF');
INSERT INTO Type VALUES(64,'DUAL CONSTANT FRACTION',10,'DIS-CF');
INSERT INTO Type VALUES(65,'FAST',10,'DIS-CF');
INSERT INTO Type VALUES(66,'OCTAL',10,'DIS-CF');
INSERT INTO Type VALUES(67,'SEUIL',10,'DIS-CF');
INSERT INTO Type VALUES(68,'',11,'DISTR');
INSERT INTO Type VALUES(69,'ANALOGIQUE',11,'DISTR');
INSERT INTO Type VALUES(70,'BASSE TENSION',11,'DISTR');
INSERT INTO Type VALUES(71,'HAUTE TENSION',11,'DISTR');
INSERT INTO Type VALUES(72,'PREAMP',11,'DISTR');
INSERT INTO Type VALUES(73,'',14,'FIFO-LIN');
INSERT INTO Type VALUES(74,'LINEAR',14,'FIFO-LIN');
INSERT INTO Type VALUES(75,'LOGIC',14,'FIFO-LIN');
INSERT INTO Type VALUES(76,'OCTAL',14,'FIFO-LIN');
INSERT INTO Type VALUES(77,'TRIPLE TWOFOLD',14,'FIFO-LIN');
INSERT INTO Type VALUES(78,'',16,'INV');
INSERT INTO Type VALUES(79,'TTL',16,'INV');
INSERT INTO Type VALUES(80,'',17,NULL);
INSERT INTO Type VALUES(81,'TRIPLE TWOFLOD MIX',17,'MEL-2F');
INSERT INTO Type VALUES(82,'ANALOGIQUE',17,'MEL-AN');
INSERT INTO Type VALUES(83,'',20,NULL);
INSERT INTO Type VALUES(84,'EMBASE',20,'PMT-EMB');
INSERT INTO Type VALUES(85,'',21,'PAMP-JONC');
INSERT INTO Type VALUES(86,'NEW',21,'PAMP-JONC');
INSERT INTO Type VALUES(87,'OLD',21,'PAMP-JONC');
INSERT INTO Type VALUES(88,'',26,'TIM-DIV');
INSERT INTO Type VALUES(89,'CALIBRATOR',26,'TIM-CAL');
INSERT INTO Type VALUES(90,'DUAL',26,'TIM-DUAL');
INSERT INTO Type VALUES(91,'DUAL PICK OFF',26,'TIM-DUAL');
INSERT INTO Type VALUES(92,'FILTER AMP',26,'TIM-FILT');
INSERT INTO Type VALUES(93,'FILTERS',26,'TIM-FILT');
INSERT INTO Type VALUES(94,'FILTERS AMP',26,'TIM-FILT');
INSERT INTO Type VALUES(95,'HORLOGE',26,'TIM-HORL');
INSERT INTO Type VALUES(96,'OCTAL MEANTIMER',26,'TIM-DIV');
INSERT INTO Type VALUES(97,'PICK OFF',26,'TIM-PO');
INSERT INTO Type VALUES(98,'SCA',26,'TIM-SCA');
INSERT INTO Type VALUES(99,'TAC',26,'TIM-TAC');
INSERT INTO Type VALUES(100,'TAC/SCA',26,'TIM-TAC');
INSERT INTO Type VALUES(101,'Time to pulse height',26,'TIM-DIV');
INSERT INTO Type VALUES(102,'',27,'TRAN');
INSERT INTO Type VALUES(103,'TTL-NIM',27,'TRAN');
INSERT INTO Type VALUES(104,'TEST RAJOUT',2,NULL);

-- Place
CREATE TABLE IF NOT EXISTS Place (
	id	SERIAL NOT NULL,
	building	TEXT DEFAULT 'Bat.100',
	room	TEXT DEFAULT 'réserve', id_reservation INTEGER,
	PRIMARY KEY(id)
);
INSERT INTO Place VALUES(1,'Bat.100','réserve',NULL);
INSERT INTO Place VALUES(2,'Bat.100','réparation',NULL);
INSERT INTO Place VALUES(3,'Bat.100','salle de manip 1',NULL);
INSERT INTO Place VALUES(4,'Bat.100','915',NULL);
INSERT INTO Place VALUES(5,'Bat.100','916',NULL);
INSERT INTO Place VALUES(6,'Bat.100','917',NULL);
INSERT INTO Place VALUES(7,'Bat.100','M929',NULL);

-- user
CREATE TABLE IF NOT EXISTS "user" (
	id	SERIAL NOT NULL,
	username	VARCHAR(64),
	email	VARCHAR(120),
	role_id	INT,
	password	VARCHAR(255),
	active	SMALLINT,
	last_login	TIMESTAMP,
	previous_login	TIMESTAMP, fs_uniquifier TEXT, last_login_at TIMESTAMP, current_login_at TIMESTAMP, last_login_ip VARCHAR(100), current_login_ip VARCHAR(100), login_count INTEGER, confirmed_at TIMESTAMP, tf_primary_method VARCHAR, tf_totp_secret VARCHAR(255), tf_phone_number VARCHAR(128), create_datetime TIMESTAMP, update_datetime TIMESTAMP, us_totp_secrets VARCHAR, us_phone_number VARCHAR(64),
	PRIMARY KEY(id),
	CONSTRAINT fk_role_user FOREIGN KEY(role_id) REFERENCES role(id)
);
INSERT INTO "user" VALUES(1,'antoine','antoine.perus@gmail.com',2,'$2b$12$pZhVuLo58AgPplzU98tIPeaKsfC8eniTiemlTbdjzzrGc7gco33q6',1,'2022-12-15 13:39:23.925558','2022-12-15 11:10:53.672069','37b45fa7a91b4506948a54527d2c2121',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO "user" VALUES(2,'marc','marc.nicolas@ijclab.in2p3.fr',1,'$2b$12$oyieyYmjBGk4X6n6y7NxfuaN6FgMGQfOH.l6HBuyGljCTK4FrgslK',1,'2023-03-17 18:52:31.416058','2023-03-17 10:07:52.599704','37b45fa7a91b4506948a54527d2c3214',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO "user" VALUES(3,'thoudy','thibaut.houdy@ijclab.in2p3.fr',1,'$2b$12$JfiQMY8e2.nIDDKV3rKKfuSNufE1AdatD2MaBTUY1gjcADJZZoFwa',1,'2023-03-16 13:55:53.000000','2023-03-16 13:52:30.000000','37b45fa7a91b4506948a57527d2c2121',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2023-03-17 19:23:00.000000','2023-03-17 19:23:00.000000',NULL,NULL);
INSERT INTO "user" VALUES(4,'ens2026','ens2025@ijclab.in2p3.fr',NULL,'$2b$12$gIGwu18E3yVsjqbZeev/bOLB0dTy5HVZdG8jBhKdlGVxOSc3/hPli',1,'2023-02-02 10:01:17.000000','2023-01-06 10:46:36.000000','37b45fa9a91b4506948a54527d2c2121',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2023-03-17 19:22:00.000000','2026-02-03 13:42:39.674214',NULL,NULL);
INSERT INTO "user" VALUES(5,'admin','admin@ijclab.in2p3.fr',NULL,'$2b$12$9Oe8EUsTFVjLYEeFdJiC7.WapKHMW4T3c2YmDLJHCp52P.LPhDWw6',1,'2023-02-02 10:01:45.150708','2023-01-30 15:55:08.688933','37b45fa7a91b4506948a54527d2c2149',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-06-28 14:12:30.012561',NULL,NULL);
INSERT INTO "user" VALUES(8,'cgaulard','gaulard@ijclab.in2p3.fr',NULL,'$2b$12$iA1QZhXQ6gBXordZKzRUEOar1oDC6cQ3/ZFg4caczJG4nQnEYRCYK',1,'2023-03-06 12:51:09.000000','2023-02-01 13:33:25.000000','37b45fa7a91b4506848a54527d2c2121',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2023-03-17 19:22:00.000000','2024-06-28 09:29:00.077767',NULL,NULL);
INSERT INTO "user" VALUES(9,'imatea','iolanda.matea@ijclab.in2p3.fr',NULL,'$2b$12$wpHm8aqxp7JkyDc9NoibN.vPcTuKkNv.MRSXuJSmcC7dfEwj5D0Ga',1,'2023-02-06 12:51:40.000000',NULL,'30b45fa7a91b4506948a54527d2c2121',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2023-03-17 19:22:00.000000','2024-06-28 09:29:13.980406',NULL,NULL);
INSERT INTO "user" VALUES(10,'test','nicolas@ijclab.in2p3.fr',NULL,'$2b$12$vwH5ownNKqsAfIEdq7vc1.OksuDXS2d0uB5lncTgVPDArMndco7Tu',1,NULL,NULL,'37h75fa9a91b4506948a54527d2c2121',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2023-03-17 20:38:00.000000','2023-03-18 00:34:15.221993',NULL,NULL);
INSERT INTO "user" VALUES(11,'mlebois','lebois@ijclab.in2p3.fr',NULL,'$2b$12$.jgL61BE8WQUMU7M15ObduTy7zTge3ycTMbsHL3qzKkVrZD58R8LK',1,NULL,NULL,'f64c02881e9c4425af1f584b4608aed4',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-06-28 09:31:20.344609',NULL,NULL);
INSERT INTO "user" VALUES(12,'jbiteau','biteau@ijclab.in2p3.fr',NULL,'$2b$12$wup298gbE.5lZ4wX3T0OAOCjfDIADJfjhVO/C23RgERVIzHIq7XK6',1,NULL,NULL,'cf64686839004a18be0151ff6a1891c8',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-06-28 09:32:08.831946',NULL,NULL);
INSERT INTO "user" VALUES(13,'jfledu','jean-francois.le-du@ijclab.in2p3.fr',NULL,'$2b$12$v4SFqVPgdp8GTEjOHGsUk.X/k81vgjPuyu6x118VGU0/rKYCpnIPC',1,NULL,NULL,'82a37bd0e8884c17b06f58c75d0eb4f2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-07-02 14:01:30.888158',NULL,NULL);
INSERT INTO "user" VALUES(14,'adinkov','atanas.dinkov@ijclab.in2p3.fr',NULL,'$2b$12$fsk5nhmZKgMlpp/gt6.iKuzi2vJquBY1.SIRjsh/tVWymcsQZcxFi',1,NULL,NULL,'4e133e8320c949c9b52d16a2be8ec6c4',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-09-26 15:01:09.118590',NULL,NULL);

-- roles_users
CREATE TABLE IF NOT EXISTS roles_users (
	id	SERIAL PRIMARY KEY,
	user_id	INT,
	role_id	INT
);
INSERT INTO roles_users VALUES(1,1,2);
INSERT INTO roles_users VALUES(2,2,1);
INSERT INTO roles_users VALUES(3,3,1);
INSERT INTO roles_users VALUES(4,4,3);
INSERT INTO roles_users VALUES(8,8,2);
INSERT INTO roles_users VALUES(9,9,2);
INSERT INTO roles_users VALUES(10,10,3);
INSERT INTO roles_users VALUES(11,11,2);
INSERT INTO roles_users VALUES(12,12,2);
INSERT INTO roles_users VALUES(13,5,2);
INSERT INTO roles_users VALUES(14,13,2);
INSERT INTO roles_users VALUES(15,14,2);

-- Formation
CREATE TABLE IF NOT EXISTS Formation (
	id	SERIAL NOT NULL,
	name	TEXT NOT NULL,
	responsable	TEXT NOT NULL,
	status	TEXT,
	level	TEXT, color TEXT,
	PRIMARY KEY(id)
);
INSERT INTO Formation VALUES(1,'General Physics','Carole GAULARD','Active','M1','#FF3333');
INSERT INTO Formation VALUES(2,'PhyFonda - Magistère&Master','Carole Gaulard','Active','M1','#83FF33');
INSERT INTO Formation VALUES(3,'NPAC','Iolanda Matea','Active','M2','#168db9');
INSERT INTO Formation VALUES(4,'Physique Appliquée','Matthieu Lebois','Active','M1','#D3FF99');
INSERT INTO Formation VALUES(5,'PhyFonda - ENS Projet Exp','I. Matea','Actif','M1','#90acc6');
INSERT INTO Formation VALUES(6,'Nuclear Energy','Matthieu Lebois','Actif','M1','#d7c4be');
INSERT INTO Formation VALUES(7,'PhyFonda - ENS TP','Thibaut Houdy','','M1','#69a5c3');
INSERT INTO Formation VALUES(8,'IUT Mesures Physiques','GAULARD/LEBOIS','Actif','L2','#133ec7');
INSERT INTO Formation VALUES(9,'Autres','Iolanda Matea','','testes/stages','#15cc75');

-- Material
CREATE TABLE IF NOT EXISTS Material (
	id	SERIAL NOT NULL,
	reference	TEXT,
	type	INT NOT NULL DEFAULT 1,
	status	VARCHAR(45) NOT NULL DEFAULT 'inconnu',
	id_brand	INT,
	comment	VARCHAR(150),
	serial_id	TEXT,
	added_on	TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	inventory_date	VARCHAR(15),
	id_owner	INT,
	id_place	INT,
	model	VARCHAR(15),
	qrcode_path	VARCHAR(250) UNIQUE,
	CONSTRAINT ck_status CHECK(status IN ('inconnu','défectueux','défaillant','fonctionnel')),
	CONSTRAINT fk_material_brand FOREIGN KEY(id_brand) REFERENCES brand(id_brand),
	CONSTRAINT fk_material_type FOREIGN KEY(type) REFERENCES type(id_type),
	CONSTRAINT fk_material_owner FOREIGN KEY(id_owner) REFERENCES owner(id_owner),
	CONSTRAINT fk_material_place FOREIGN KEY(id_place) REFERENCES place(id),
	CONSTRAINT pk_material PRIMARY KEY(id)
);
INSERT INTO Material VALUES(1,'ALIM-HT-01',29,'fonctionnel',9,NULL,'271','2022-10-12 12:05:55','2014',NULL,NULL,'7051','qrcode/material_id_1.png');
INSERT INTO Material VALUES(2,'ALIM-HT-02',29,'fonctionnel',12,NULL,'2031','2022-10-12 12:05:55',NULL,5,NULL,'NV-25A','qrcode/material_id_2.png');
INSERT INTO Material VALUES(3,'ALIM-HT-03',29,'fonctionnel',20,'','BK952','2022-10-12 12:05:55','2023',5,5,'456','qrcode/material_id_3.png');
INSERT INTO Material VALUES(4,'ALIM-HT-04',29,'fonctionnel',20,NULL,'BK956','2022-10-12 12:05:55','2023',5,1,'456','qrcode/material_id_4.png');
INSERT INTO Material VALUES(5,'ALIM-HT-05',29,'fonctionnel',20,'','142-29','2022-10-12 12:05:55','2023',5,7,'456','qrcode/material_id_5.png');
INSERT INTO Material VALUES(6,'ALIM-HT-06',29,'fonctionnel',20,'','BK951','2022-10-12 12:05:55','2023',5,7,'456','qrcode/material_id_6.png');
INSERT INTO Material VALUES(7,'ALIM-HT-07',29,'défectueux',20,'','BK949','2022-10-12 12:05:55','2023',5,2,'456','qrcode/material_id_7.png');
INSERT INTO Material VALUES(8,'ALIM-HT-08',29,'défectueux',20,'','BK955','2022-10-12 12:05:55','2023',5,2,'456','qrcode/material_id_8.png');
INSERT INTO Material VALUES(9,'ALIM-HT-09',29,'inconnu',20,'JUS?? 01/10/12','IR0255-24','2022-10-12 12:05:55','',NULL,NULL,'456','qrcode/material_id_9.png');
INSERT INTO Material VALUES(10,'ALIM-HT-10',29,'fonctionnel',20,NULL,'458','2022-10-12 12:05:55','2023',5,1,'459','qrcode/material_id_10.png');
INSERT INTO Material VALUES(11,'ALIM-HT-11',29,'fonctionnel',20,'','22332795','2022-10-12 12:05:55','2023',5,1,'556','qrcode/material_id_11.png');
INSERT INTO Material VALUES(12,'ALIM-HT-12',29,'fonctionnel',20,'','0728-3869','2022-10-12 12:05:55','2023',2,5,'556','qrcode/material_id_12.png');
INSERT INTO Material VALUES(13,'ALIM-HT-13',29,'défectueux',20,'','243','2022-10-12 12:05:55','2023',2,2,'556','qrcode/material_id_13.png');
INSERT INTO Material VALUES(14,'ALIM-HT-14',29,'fonctionnel',20,'','8114319','2022-10-12 12:05:55','',3,NULL,'556','qrcode/material_id_14.png');
INSERT INTO Material VALUES(15,'ALIM-HT-15',29,'fonctionnel',20,'','3592-33','2022-10-12 12:05:55','2023',1,1,'556','qrcode/material_id_15.png');
INSERT INTO Material VALUES(16,'ALIM-HT-16',29,'fonctionnel',20,'','20290522','2022-10-12 12:05:55','2023',4,5,'556','qrcode/material_id_16.png');
INSERT INTO Material VALUES(17,'ALIM-HT-17',29,'fonctionnel',20,'','20272571','2022-10-12 12:05:55','2023',4,6,'556','qrcode/material_id_17.png');
INSERT INTO Material VALUES(18,'ALIM-HT-18',29,'fonctionnel',20,'','20287148','2022-10-12 12:05:55','2020',4,1,'556','qrcode/material_id_18.png');
INSERT INTO Material VALUES(19,'ALIM-HT-19',29,'fonctionnel',20,'','22319108','2022-10-12 12:05:55','2023',5,1,'556','qrcode/material_id_19.png');
INSERT INTO Material VALUES(20,'ALIM-HT-20',29,'défectueux',20,'','IR1241 -29','2022-10-12 12:05:55','',5,NULL,'556','qrcode/material_id_20.png');
INSERT INTO Material VALUES(21,'ALIM-HT-21',29,'fonctionnel',20,'','352680','2022-10-12 12:05:55','2023',5,1,'556','qrcode/material_id_21.png');
INSERT INTO Material VALUES(22,'ALIM-HT-22',29,'fonctionnel',20,'','BK954','2022-10-12 12:05:55','2023',5,6,'556','qrcode/material_id_22.png');
INSERT INTO Material VALUES(23,'ALIM-HT-23',29,'fonctionnel',20,'POLAREdéfectueux','IR 1263 29','2022-10-12 12:05:55','2023',5,7,'556','qrcode/material_id_23.png');
INSERT INTO Material VALUES(24,'ALIM-HT-24',29,'fonctionnel',20,'','08 11 43 19','2022-10-12 12:05:55','2023',NULL,6,'556','qrcode/material_id_24.png');
INSERT INTO Material VALUES(25,'ALIM-HT-25',29,'fonctionnel',20,'','242','2022-10-12 12:05:55','2023',NULL,1,'556','qrcode/material_id_25.png');
INSERT INTO Material VALUES(26,'ALIM-HT-26',29,'fonctionnel',20,'','22348379','2022-10-12 12:05:55','2023',5,1,'556','qrcode/material_id_26.png');
INSERT INTO Material VALUES(27,'ALIM-HT-27',29,'fonctionnel',20,'','87F287','2022-10-12 12:05:55','2013/2014',NULL,NULL,'556','qrcode/material_id_27.png');
INSERT INTO Material VALUES(28,'ALIM-HT-28',29,'défectueux',22,'','522','2022-10-12 12:05:55','2023',5,1,'7061','qrcode/material_id_28.png');
INSERT INTO Material VALUES(29,'ALIM-HT-29',29,'défectueux',23,'','349','2022-10-12 12:05:55','2023',5,2,'7161','qrcode/material_id_29.png');
INSERT INTO Material VALUES(30,'ALIM-HT-30',30,'fonctionnel',4,'','151','2022-10-12 12:05:55','2023',5,1,'N471','qrcode/material_id_30.png');
INSERT INTO Material VALUES(31,'ALIM-HT-31',30,'fonctionnel',4,'','327','2022-10-12 12:05:55','2023',5,1,'N471','qrcode/material_id_31.png');
INSERT INTO Material VALUES(32,'ALIM-HT-32',30,'défectueux',20,'','IR0549-50','2022-10-12 12:05:55','2023',1,2,'459','qrcode/material_id_32.png');
INSERT INTO Material VALUES(33,'ALIM-HT-33',30,'fonctionnel',20,'POLAREdéfectueux','073 77','2022-10-12 12:05:55','2023',5,1,'459','qrcode/material_id_33.png');
INSERT INTO Material VALUES(34,'ALIM-HT-34',30,'défectueux',20,'','082-12','2022-10-12 12:05:55','2023',5,2,'459','qrcode/material_id_34.png');
INSERT INTO Material VALUES(35,'ALIM-HT-35',30,'fonctionnel',20,'','IR 163','2022-10-12 12:05:55','2023',2,1,'659','qrcode/material_id_35.png');
INSERT INTO Material VALUES(36,'ALIM-HT-36',30,'fonctionnel',20,'','IR0782A','2022-10-12 12:05:55','2023',5,1,'659','qrcode/material_id_36.png');
INSERT INTO Material VALUES(37,'ALIM-HT-37',31,'fonctionnel',20,'','15 30 97 93','2022-10-12 12:05:55','2023',1,1,'428','qrcode/material_id_37.png');
INSERT INTO Material VALUES(38,'ALIM-HT-38',31,'fonctionnel',20,'','13 24 68 04','2022-10-12 12:05:55','2023',1,6,'428','qrcode/material_id_38.png');
INSERT INTO Material VALUES(39,'ALIM-HT-39',31,'fonctionnel',20,'','16194197','2022-10-12 12:05:55','2023',1,5,'428','qrcode/material_id_39.png');
INSERT INTO Material VALUES(40,'ALIM-HT-40',31,'fonctionnel',20,'','16194198','2022-10-12 12:05:55','2023',1,1,'428','qrcode/material_id_40.png');
INSERT INTO Material VALUES(41,'ALIM-HT-41',31,'fonctionnel',20,'','16194196','2022-10-12 12:05:55','2023',1,5,'428','qrcode/material_id_41.png');
INSERT INTO Material VALUES(42,'ALIM-HT-42',31,'défectueux',23,'','77','2022-10-12 12:05:55','2023',1,2,'7170','qrcode/material_id_42.png');
INSERT INTO Material VALUES(43,'ALIM-HT-43',31,'fonctionnel',23,'','94','2022-10-12 12:05:55','2023',1,1,'7170','qrcode/material_id_43.png');
INSERT INTO Material VALUES(44,'ALIM-HT-44',31,'défectueux',23,'','25','2022-10-12 12:05:55','2023',1,2,'7170','qrcode/material_id_44.png');
INSERT INTO Material VALUES(45,'AMP-DEL-01',33,'fonctionnel',20,'','11227168','2022-10-12 12:05:55','2023',3,1,'427A','qrcode/material_id_45.png');
INSERT INTO Material VALUES(46,'AMP-DEL-02',33,'fonctionnel',20,'','11227167','2022-10-12 12:05:55','2023',3,1,'427A','qrcode/material_id_46.png');
INSERT INTO Material VALUES(47,'AMP-DEL-03',33,'fonctionnel',20,'','324','2022-10-12 12:05:55','2023',1,1,'427A','qrcode/material_id_47.png');
INSERT INTO Material VALUES(48,'AMP-DEL-04',33,'fonctionnel',20,'','1001','2022-10-12 12:05:55','2023',5,1,'427','qrcode/material_id_48.png');
INSERT INTO Material VALUES(49,'AMP-DEL-05',33,'fonctionnel',20,'','4396-R','2022-10-12 12:05:55','2023',5,1,'427A','qrcode/material_id_49.png');
INSERT INTO Material VALUES(50,'AMP-DEL-06',33,'fonctionnel',20,'','352','2022-10-12 12:05:55','2023',5,1,'427A','qrcode/material_id_50.png');
INSERT INTO Material VALUES(51,'AMP-DEL-07',33,'fonctionnel',20,'','351','2022-10-12 12:05:55','2023',5,1,'427A','qrcode/material_id_51.png');
INSERT INTO Material VALUES(52,'AMP-DEL-08',33,'fonctionnel',20,'','350','2022-10-12 12:05:55','2023',5,1,'427A','qrcode/material_id_52.png');
INSERT INTO Material VALUES(53,'AMP-DEL-09',33,'inconnu',20,'','752','2022-10-12 12:05:55','',NULL,NULL,'427','qrcode/material_id_53.png');
INSERT INTO Material VALUES(54,'AMP-DEL-10',33,'inconnu',20,'','803','2022-10-12 12:05:55','',NULL,NULL,'427','qrcode/material_id_54.png');
INSERT INTO Material VALUES(55,'AMP-DEL-11',33,'inconnu',20,'','229','2022-10-12 12:05:55','',NULL,NULL,'427','qrcode/material_id_55.png');
INSERT INTO Material VALUES(56,'AMP-DEL-12',34,'fonctionnel',20,'','IR011-36','2022-10-12 12:05:55','2023',2,7,'460','qrcode/material_id_56.png');
INSERT INTO Material VALUES(57,'AMP-DEL-13',34,'fonctionnel',20,'','IR0064-36','2022-10-12 12:05:55','2023',2,1,'460','qrcode/material_id_57.png');
INSERT INTO Material VALUES(58,'AMP-DEL-14',34,'défectueux',20,'','2719-38','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_58.png');
INSERT INTO Material VALUES(59,'AMP-DEL-15',34,'fonctionnel',20,'','2723-38','2022-10-12 12:05:55','2023',2,6,'460','qrcode/material_id_59.png');
INSERT INTO Material VALUES(60,'AMP-DEL-16',34,'défectueux',20,'','IR0177-38','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_60.png');
INSERT INTO Material VALUES(61,'AMP-DEL-17',34,'fonctionnel',20,'','1636-25','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_61.png');
INSERT INTO Material VALUES(62,'AMP-DEL-18',34,'fonctionnel',20,'','28-49-39','2022-10-12 12:05:55','2023',1,5,'460','qrcode/material_id_62.png');
INSERT INTO Material VALUES(63,'AMP-DEL-19',34,'fonctionnel',20,'','2775-38','2022-10-12 12:05:55','2023',1,1,'460','qrcode/material_id_63.png');
INSERT INTO Material VALUES(64,'AMP-DEL-20',34,'fonctionnel',20,'','16307558','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_64.png');
INSERT INTO Material VALUES(65,'AMP-DEL-21',34,'fonctionnel',20,'','2086-31','2022-10-12 12:05:55','',NULL,NULL,'460','qrcode/material_id_65.png');
INSERT INTO Material VALUES(66,'AMP-DEL-22',34,'défectueux',20,'','20058153','2022-10-12 12:05:55','2020',4,NULL,'460','qrcode/material_id_66.png');
INSERT INTO Material VALUES(67,'AMP-DEL-23',34,'fonctionnel',20,'','2064-31','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_67.png');
INSERT INTO Material VALUES(68,'AMP-DEL-24',34,'fonctionnel',20,'','IR0012-36','2022-10-12 12:05:55','2023',5,7,'460','qrcode/material_id_68.png');
INSERT INTO Material VALUES(69,'AMP-DEL-25',34,'fonctionnel',20,'','07 17 19 93','2022-10-12 12:05:55','2023',5,7,'460','qrcode/material_id_69.png');
INSERT INTO Material VALUES(70,'AMP-DEL-26',34,'fonctionnel',20,'','2080-31','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_70.png');
INSERT INTO Material VALUES(71,'AMP-DEL-27',34,'fonctionnel',20,'','IR0161-38','2022-10-12 12:05:55','2023',5,5,'460','qrcode/material_id_71.png');
INSERT INTO Material VALUES(72,'AMP-DEL-28',34,'fonctionnel',20,'','2069-31','2022-10-12 12:05:55','2023',5,5,'460','qrcode/material_id_72.png');
INSERT INTO Material VALUES(73,'AMP-DEL-29',34,'fonctionnel',20,'','1831-28','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_73.png');
INSERT INTO Material VALUES(74,'AMP-DEL-30',34,'fonctionnel',20,'','IR0250-38','2022-10-12 12:05:55','',5,NULL,'460','qrcode/material_id_74.png');
INSERT INTO Material VALUES(75,'AMP-DEL-31',34,'fonctionnel',20,'','1422-20','2022-10-12 12:05:55','',NULL,NULL,'460','qrcode/material_id_75.png');
INSERT INTO Material VALUES(76,'AMP-DEL-32',34,'fonctionnel',20,'','22339468','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_76.png');
INSERT INTO Material VALUES(77,'AMP-DEL-33',34,'fonctionnel',20,'','22335379','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_77.png');
INSERT INTO Material VALUES(78,'AMP-DEL-34',34,'inconnu',20,'','16293054','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_78.png');
INSERT INTO Material VALUES(79,'AMP-DEL-35',34,'inconnu',20,'','16293055','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_79.png');
INSERT INTO Material VALUES(80,'AMP-DEL-36',34,'fonctionnel',20,'','22346016','2022-10-12 12:05:55','2023',5,1,'460','qrcode/material_id_80.png');
INSERT INTO Material VALUES(81,'AMP-DEL-37',34,'inconnu',20,'','16347577','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_81.png');
INSERT INTO Material VALUES(82,'AMP-DEL-38',34,'inconnu',20,'','15285918','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_82.png');
INSERT INTO Material VALUES(83,'AMP-DEL-39',34,'inconnu',20,'','15252885','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_83.png');
INSERT INTO Material VALUES(84,'AMP-DEL-40',34,'inconnu',20,'','15285917','2022-10-12 12:05:55','',2,NULL,'460','qrcode/material_id_84.png');
INSERT INTO Material VALUES(85,'AMP-DEL-41',34,'inconnu',20,'','11120851','2022-10-12 12:05:55','',8,NULL,'460','qrcode/material_id_85.png');
INSERT INTO Material VALUES(86,'AMP-DEL-42',34,'défaillant',20,'Split pole (Io)','2673-14','2022-10-12 12:05:55','',NULL,NULL,'485','qrcode/material_id_86.png');
INSERT INTO Material VALUES(87,'AMP-DEL-43',36,'fonctionnel',20,'','1186-19','2022-10-12 12:05:55','2023',5,1,'571','qrcode/material_id_87.png');
INSERT INTO Material VALUES(88,'AMP-DEL-44',34,'fonctionnel',20,'','IR0941','2022-10-12 12:05:55','',NULL,NULL,'572','qrcode/material_id_88.png');
INSERT INTO Material VALUES(89,'AMP-DEL-45',34,'fonctionnel',23,'','593','2022-10-12 12:05:55','',NULL,NULL,'7129','qrcode/material_id_89.png');
INSERT INTO Material VALUES(90,'AMP-DEL-46',34,'fonctionnel',23,'','606','2022-10-12 12:05:55','',NULL,NULL,'7129','qrcode/material_id_90.png');
INSERT INTO Material VALUES(91,'AMP-DIV-01',3,'défectueux',6,'','49214','2022-10-12 12:05:55','',1,NULL,'816','qrcode/material_id_91.png');
INSERT INTO Material VALUES(92,'AMP-DIV-02',3,'fonctionnel',20,'','22341728','2022-10-12 12:05:55','2023',5,1,'572A','qrcode/material_id_92.png');
INSERT INTO Material VALUES(93,'AMP-DIV-03',3,'fonctionnel',9,'','12','2022-10-12 12:05:55','',1,NULL,'7085','qrcode/material_id_93.png');
INSERT INTO Material VALUES(94,'AMP-DIV-04',3,'fonctionnel',9,'','1063','2022-10-12 12:05:55','',1,NULL,'7129','qrcode/material_id_94.png');
INSERT INTO Material VALUES(95,'AMP-DIV-05',3,'défectueux',20,'','BK117','2022-10-12 12:05:55','',5,NULL,'570','qrcode/material_id_95.png');
INSERT INTO Material VALUES(96,'AMP-DIV-06',3,'fonctionnel',20,'','12333308','2022-10-12 12:05:55','',2,NULL,'570','qrcode/material_id_96.png');
INSERT INTO Material VALUES(97,'AMP-DIV-07',3,'fonctionnel',20,'','14317926','2022-10-12 12:05:55','',2,NULL,'570','qrcode/material_id_97.png');
INSERT INTO Material VALUES(98,'AMP-DIV-08',3,'fonctionnel',20,'','14315704','2022-10-12 12:05:55','',2,NULL,'570','qrcode/material_id_98.png');
INSERT INTO Material VALUES(99,'AMP-DIV-09',3,'fonctionnel',20,'','IR0582-26','2022-10-12 12:05:55','2023',5,6,'571','qrcode/material_id_99.png');
INSERT INTO Material VALUES(100,'AMP-DIV-10',3,'défectueux',20,'','1188-19','2022-10-12 12:05:55','2023',5,6,'571','qrcode/material_id_100.png');
INSERT INTO Material VALUES(101,'AMP-DIV-11',3,'fonctionnel',20,'','IR0941','2022-10-12 12:05:55','2023',6,1,'572','qrcode/material_id_101.png');
INSERT INTO Material VALUES(102,'AMP-DIV-12',3,'fonctionnel',20,'','IR1038-41','2022-10-12 12:05:55','2023',5,1,'572','qrcode/material_id_102.png');
INSERT INTO Material VALUES(103,'AMP-DIV-13',3,'fonctionnel',20,'','15 29 36 68','2022-10-12 12:05:55','2023',3,6,'572A','qrcode/material_id_103.png');
INSERT INTO Material VALUES(104,'AMP-DIV-14',3,'fonctionnel',20,'BEDO (Carole)','13287497','2022-10-12 12:05:55','2023',1,1,'572A','qrcode/material_id_104.png');
INSERT INTO Material VALUES(105,'AMP-DIV-15',3,'fonctionnel',20,'BEDO (Carole)','13287499','2022-10-12 12:05:55','2023',1,1,'572A','qrcode/material_id_105.png');
INSERT INTO Material VALUES(106,'AMP-DIV-16',3,'défectueux',20,'','13270941','2022-10-12 12:05:55','',1,NULL,'572A','qrcode/material_id_106.png');
INSERT INTO Material VALUES(107,'AMP-DIV-17',3,'fonctionnel',20,'','16196311','2022-10-12 12:05:55','2023',1,5,'572A','qrcode/material_id_107.png');
INSERT INTO Material VALUES(108,'AMP-DIV-18',3,'fonctionnel',20,'BEDO (Carole)','13287498','2022-10-12 12:05:55','2023',1,1,'572A','qrcode/material_id_108.png');
INSERT INTO Material VALUES(109,'AMP-DIV-19',3,'fonctionnel',23,'','622','2022-10-12 12:05:55','2023',1,1,'7129','qrcode/material_id_109.png');
INSERT INTO Material VALUES(110,'AMP-DIV-20',3,'fonctionnel',23,'','265','2022-10-12 12:05:55','2023',1,1,'7129','qrcode/material_id_110.png');
INSERT INTO Material VALUES(111,'AMP-DIV-21',3,'défectueux',23,'','260','2022-10-12 12:05:55','',1,NULL,'7129','qrcode/material_id_111.png');
INSERT INTO Material VALUES(112,'AMP-DIV-22',3,'fonctionnel',23,'','452','2022-10-12 12:05:55','2023',1,1,'7129','qrcode/material_id_112.png');
INSERT INTO Material VALUES(113,'AMP-QUAD-01',35,'défectueux',10,'','14914','2022-10-12 12:05:55','',5,NULL,'AN201','qrcode/material_id_113.png');
INSERT INTO Material VALUES(114,'AMP-SPE-01',36,'défectueux',6,'','19324','2022-10-12 12:05:55','2023',1,1,'1417','qrcode/material_id_114.png');
INSERT INTO Material VALUES(115,'AMP-SPE-02',36,'défectueux',6,'','19323','2022-10-12 12:05:55','2023',1,1,'1417','qrcode/material_id_115.png');
INSERT INTO Material VALUES(116,'AN-DIVIS-01',12,'inconnu',19,'','','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_116.png');
INSERT INTO Material VALUES(117,'ANA-POS-01',38,'fonctionnel',20,'','493','2022-10-12 12:05:55','2023',5,1,'464','qrcode/material_id_117.png');
INSERT INTO Material VALUES(118,'ANA-POS-02',38,'inconnu',20,'','492','2022-10-12 12:05:55','2023',5,1,'464','qrcode/material_id_118.png');
INSERT INTO Material VALUES(119,'ANA-PUL-01',39,'fonctionnel',20,'','415','2022-10-12 12:05:55','2023',5,1,'458','qrcode/material_id_119.png');
INSERT INTO Material VALUES(120,'ANA-SCA-01',40,'fonctionnel',20,'','1984','2022-10-12 12:05:55','2023',5,1,'406A','qrcode/material_id_120.png');
INSERT INTO Material VALUES(121,'ANA-SCA-02',41,'fonctionnel',20,'','272','2022-10-12 12:05:55','2023',5,1,'413','qrcode/material_id_121.png');
INSERT INTO Material VALUES(122,'ATTEN-01',43,'inconnu',3,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_122.png');
INSERT INTO Material VALUES(123,'ATTEN-02',43,'inconnu',3,'','2','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_123.png');
INSERT INTO Material VALUES(124,'ATTEN-03',43,'inconnu',3,'','3','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_124.png');
INSERT INTO Material VALUES(125,'ATTEN-04',43,'inconnu',3,'','4','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_125.png');
INSERT INTO Material VALUES(126,'ATTEN-05',43,'inconnu',3,'','5','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_126.png');
INSERT INTO Material VALUES(127,'ATTEN-06',44,'fonctionnel',4,'','404','2022-10-12 12:05:55','2023',5,1,'N110','qrcode/material_id_127.png');
INSERT INTO Material VALUES(128,'ATTEN-07',44,'fonctionnel',4,'','414','2022-10-12 12:05:55','2023',5,1,'N110','qrcode/material_id_128.png');
INSERT INTO Material VALUES(129,'ATTEN-08',44,'fonctionnel',4,'','418','2022-10-12 12:05:55','2023',5,1,'N110','qrcode/material_id_129.png');
INSERT INTO Material VALUES(130,'ATTEN-09',5,'inconnu',16,'','1','2022-10-12 12:05:55','',1,NULL,'A101','qrcode/material_id_130.png');
INSERT INTO Material VALUES(131,'ATTEN-10',5,'inconnu',16,'','2','2022-10-12 12:05:55','',1,NULL,'A101','qrcode/material_id_131.png');
INSERT INTO Material VALUES(132,'ATTEN-11',5,'inconnu',16,'','3','2022-10-12 12:05:55','',1,NULL,'A101','qrcode/material_id_132.png');
INSERT INTO Material VALUES(133,'BL-AND-01',46,'fonctionnel',17,'','1','2022-10-12 12:05:55','2023',5,1,NULL,'qrcode/material_id_133.png');
INSERT INTO Material VALUES(134,'BL-AND-02',46,'fonctionnel',17,'','2','2022-10-12 12:05:55','2023',5,1,NULL,'qrcode/material_id_134.png');
INSERT INTO Material VALUES(135,'BL-COINC-01',47,'fonctionnel',6,'','1972','2022-10-12 12:05:55','2023',1,1,'840','qrcode/material_id_135.png');
INSERT INTO Material VALUES(136,'BL-COINC-02',47,'fonctionnel',17,'','1','2022-10-12 12:05:55','2023',2,1,NULL,'qrcode/material_id_136.png');
INSERT INTO Material VALUES(137,'BL-COINC-03',47,'défectueux',18,'','55534','2022-10-12 12:05:55','2023',5,2,'622','qrcode/material_id_137.png');
INSERT INTO Material VALUES(138,'BL-COINC-04',47,'défectueux',18,'','44965','2022-10-12 12:05:55','2023',5,2,'622','qrcode/material_id_138.png');
INSERT INTO Material VALUES(139,'BL-COINC-05',47,'inconnu',18,'','disponible','2022-10-12 12:05:55','2023',NULL,NULL,'Code disponible','qrcode/material_id_139.png');
INSERT INTO Material VALUES(140,'BL-COINC-06',47,'défectueux',20,'','120','2022-10-12 12:05:55','2023',1,2,'409','qrcode/material_id_140.png');
INSERT INTO Material VALUES(141,'BL-COINC-07',47,'fonctionnel',20,'','15 27 39 64','2022-10-12 12:05:55','',3,NULL,'414','qrcode/material_id_141.png');
INSERT INTO Material VALUES(142,'BL-COINC-08',47,'fonctionnel',20,'','454','2022-10-12 12:05:55','',5,NULL,'414','qrcode/material_id_142.png');
INSERT INTO Material VALUES(143,'BL-COINC-09',47,'fonctionnel',20,'','105','2022-10-12 12:05:55','2023',5,1,'414','qrcode/material_id_143.png');
INSERT INTO Material VALUES(144,'BL-COINC-10',47,'fonctionnel',20,'','283','2022-10-12 12:05:55','2023',5,1,'414','qrcode/material_id_144.png');
INSERT INTO Material VALUES(145,'BL-COINC-11',47,'fonctionnel',20,'Gaetan','124','2022-10-12 12:05:55','2023',NULL,1,'414','qrcode/material_id_145.png');
INSERT INTO Material VALUES(146,'BL-COINC-12',47,'fonctionnel',20,'','16089868','2022-10-12 12:05:55','',2,NULL,'414A','qrcode/material_id_146.png');
INSERT INTO Material VALUES(147,'BL-COINC-13',47,'fonctionnel',20,'','15273963','2022-10-12 12:05:55','',2,NULL,'414A','qrcode/material_id_147.png');
INSERT INTO Material VALUES(148,'BL-COINC-14',47,'fonctionnel',20,'','22249286','2022-10-12 12:05:55','23/03/2026',4,1,'414A','qrcode/material_id_148.png');
INSERT INTO Material VALUES(149,'BL-COINC-15',47,'fonctionnel',20,'','16089866','2022-10-12 12:05:55','',1,NULL,'414A','qrcode/material_id_149.png');
INSERT INTO Material VALUES(150,'BL-COINC-16',47,'défectueux',20,'','1442-26','2022-10-12 12:05:55','',5,NULL,'414A','qrcode/material_id_150.png');
INSERT INTO Material VALUES(151,'BL-COINC-17',47,'fonctionnel',20,'','1218-24','2022-10-12 12:05:55','2023',5,1,'414A','qrcode/material_id_151.png');
INSERT INTO Material VALUES(152,'BL-COINC-18',47,'fonctionnel',20,'','273','2022-10-12 12:05:55','2023',5,1,'414A','qrcode/material_id_152.png');
INSERT INTO Material VALUES(153,'BL-COINC-19',47,'fonctionnel',20,'','1217-24','2022-10-12 12:05:55','2023',5,1,'414A','qrcode/material_id_153.png');
INSERT INTO Material VALUES(154,'BL-COINC-20',47,'fonctionnel',20,'','346','2022-10-12 12:05:55','2023',5,1,'414A','qrcode/material_id_154.png');
INSERT INTO Material VALUES(155,'BL-COINC-21',47,'fonctionnel',23,'','87','2022-10-12 12:05:55','2023',5,1,'7144','qrcode/material_id_155.png');
INSERT INTO Material VALUES(156,'BL-COINC-22',47,'fonctionnel',23,'','85','2022-10-12 12:05:55','2023',5,1,'7144','qrcode/material_id_156.png');
INSERT INTO Material VALUES(157,'BL-COINC-23',47,'défectueux',26,'','11903','2022-10-12 12:05:55','',5,NULL,'N-1','qrcode/material_id_157.png');
INSERT INTO Material VALUES(158,'BL-COINC-24',48,'inconnu',10,'','13378','2022-10-12 12:05:55','',5,NULL,'203','qrcode/material_id_158.png');
INSERT INTO Material VALUES(159,'BL-COINC-25',50,'fonctionnel',20,'','16125167','2022-10-12 12:05:55','',5,NULL,'414A','qrcode/material_id_159.png');
INSERT INTO Material VALUES(160,'BL-GATE-01',49,'inconnu',6,'','69171','2022-10-12 12:05:55','',5,NULL,'1450','qrcode/material_id_160.png');
INSERT INTO Material VALUES(161,'BL-GATE-02',49,'fonctionnel',6,'','29155','2022-10-12 12:05:55','2023',5,1,'1450','qrcode/material_id_161.png');
INSERT INTO Material VALUES(162,'BL-GATE-03',51,'fonctionnel',23,'','43','2022-10-12 12:05:55','2023',5,1,'7033','qrcode/material_id_162.png');
INSERT INTO Material VALUES(163,'BL-GATE-04',51,'fonctionnel',23,'','19','2022-10-12 12:05:55','2023',5,1,'7033','qrcode/material_id_163.png');
INSERT INTO Material VALUES(164,'BL-GATE-05',51,'fonctionnel',23,'','41','2022-10-12 12:05:55','2023',5,1,'7033','qrcode/material_id_164.png');
INSERT INTO Material VALUES(165,'BL-GATE-06',52,'fonctionnel',20,'','111-20851-1  81312-7126','2022-10-12 12:05:55','23/03/2026',3,1,'416A','qrcode/material_id_165.png');
INSERT INTO Material VALUES(166,'BL-GATE-07',52,'fonctionnel',20,'','08 27 41 46','2022-10-12 12:05:55','23/03/2026',1,1,'416A','qrcode/material_id_166.png');
INSERT INTO Material VALUES(167,'BL-GATE-08',52,'fonctionnel',20,'','08 31 57 19','2022-10-12 12:05:55','23/03/2026',1,1,'416A','qrcode/material_id_167.png');
INSERT INTO Material VALUES(168,'BL-GATE-09',52,'fonctionnel',20,'','7491-3-100-11','2022-10-12 12:05:55','23/03/2026',3,1,'416A','qrcode/material_id_168.png');
INSERT INTO Material VALUES(169,'BL-GATE-10',52,'fonctionnel',20,'','143','2022-10-12 12:05:55','23/03/2026',5,1,'416A','qrcode/material_id_169.png');
INSERT INTO Material VALUES(170,'BL-GATE-11',52,'inconnu',20,'','441','2022-10-12 12:05:55','',5,NULL,'416A','qrcode/material_id_170.png');
INSERT INTO Material VALUES(171,'BL-GATE-12',52,'fonctionnel',20,'','BK326','2022-10-12 12:05:55','23/03/2026',5,1,'416A','qrcode/material_id_171.png');
INSERT INTO Material VALUES(172,'BL-GATE-13',52,'fonctionnel',20,'','BK332','2022-10-12 12:05:55','23/03/2026',5,1,'416A','qrcode/material_id_172.png');
INSERT INTO Material VALUES(173,'BL-GATE-14',52,'fonctionnel',20,'','BK327','2022-10-12 12:05:55','23/03/2026',5,1,'416A','qrcode/material_id_173.png');
INSERT INTO Material VALUES(174,'BL-GATE-15',52,'fonctionnel',20,'','BK331','2022-10-12 12:05:55','23/03/2026',5,1,'416A','qrcode/material_id_174.png');
INSERT INTO Material VALUES(175,'BL-GATE-16',52,'inconnu',20,'','BK330','2022-10-12 12:05:55','',NULL,NULL,'416A','qrcode/material_id_175.png');
INSERT INTO Material VALUES(176,'BL-GATE-17',52,'inconnu',20,'','IR0634-34','2022-10-12 12:05:55','2014',NULL,NULL,'416A','qrcode/material_id_176.png');
INSERT INTO Material VALUES(177,'BL-GATE-18',52,'fonctionnel',22,'','35','2022-10-12 12:05:55','23/03/2026',1,1,'7007','qrcode/material_id_177.png');
INSERT INTO Material VALUES(178,'BL-GATE-19',52,'fonctionnel',22,'','12','2022-10-12 12:05:55','2023',1,1,'7007','qrcode/material_id_178.png');
INSERT INTO Material VALUES(179,'BL-GATE-20',52,'inconnu',22,'','1201-22','2022-10-12 12:05:55','',NULL,NULL,'7007','qrcode/material_id_179.png');
INSERT INTO Material VALUES(180,'BL-GATE-21',53,'fonctionnel',23,'','204','2022-10-12 12:05:55','2023',5,1,'7050','qrcode/material_id_180.png');
INSERT INTO Material VALUES(181,'BL-GATE-22',53,'fonctionnel',29,'','190','2022-10-12 12:05:55','2023',1,1,'TC304','qrcode/material_id_181.png');
INSERT INTO Material VALUES(182,'BL-GATE-23',54,'fonctionnel',10,'','452-13','2022-10-12 12:05:55','2023',5,1,'LG105','qrcode/material_id_182.png');
INSERT INTO Material VALUES(183,'BL-GATE-24',54,'fonctionnel',10,'','454-13','2022-10-12 12:05:55','2023',5,1,'LG105','qrcode/material_id_183.png');
INSERT INTO Material VALUES(184,'BL-GATE-25',54,'fonctionnel',20,'','1292-16','2022-10-12 12:05:55','2023',5,1,'442','qrcode/material_id_184.png');
INSERT INTO Material VALUES(185,'BL-GATE-26',54,'fonctionnel',20,'','421','2022-10-12 12:05:55','2023',5,1,'442','qrcode/material_id_185.png');
INSERT INTO Material VALUES(186,'BL-GATE-27',54,'fonctionnel',20,'','08 27 63 91','2022-10-12 12:05:55','2023',2,1,'542','qrcode/material_id_186.png');
INSERT INTO Material VALUES(187,'BL-GATE-28',54,'fonctionnel',20,'','08 29 06 70','2022-10-12 12:05:55','2023',2,1,'542','qrcode/material_id_187.png');
INSERT INTO Material VALUES(188,'BL-GATE-29',54,'fonctionnel',20,'','1232-15','2022-10-12 12:05:55','2023',2,1,'542','qrcode/material_id_188.png');
INSERT INTO Material VALUES(189,'BL-GATE-30',54,'fonctionnel',20,'','36303','2022-10-12 12:05:55','2014',2,NULL,'542','qrcode/material_id_189.png');
INSERT INTO Material VALUES(190,'BL-GATE-31',54,'fonctionnel',20,'','15288157','2022-10-12 12:05:55','',2,NULL,'542','qrcode/material_id_190.png');
INSERT INTO Material VALUES(191,'BL-GATE-32',54,'fonctionnel',20,'','15288158','2022-10-12 12:05:55','',2,NULL,'542','qrcode/material_id_191.png');
INSERT INTO Material VALUES(192,'BL-GATE-33',54,'fonctionnel',20,'','15288156','2022-10-12 12:05:55','',2,NULL,'542','qrcode/material_id_192.png');
INSERT INTO Material VALUES(193,'BL-GATE-34',54,'fonctionnel',20,'','15288159','2022-10-12 12:05:55','',2,NULL,'542','qrcode/material_id_193.png');
INSERT INTO Material VALUES(194,'BL-GATE-35',54,'défectueux',20,'','1289-16','2022-10-12 12:05:55','',3,NULL,'542','qrcode/material_id_194.png');
INSERT INTO Material VALUES(195,'BL-GATE-36',54,'fonctionnel',20,'','4201','2022-10-12 12:05:55','2023',1,1,'542','qrcode/material_id_195.png');
INSERT INTO Material VALUES(196,'BL-GATE-37',54,'fonctionnel',20,'','11 25 83 64','2022-10-12 12:05:55','',1,NULL,'542','qrcode/material_id_196.png');
INSERT INTO Material VALUES(197,'BL-GATE-38',54,'défectueux',20,'','36105','2022-10-12 12:05:55','',5,NULL,'542','qrcode/material_id_197.png');
INSERT INTO Material VALUES(198,'BL-GATE-39',54,'fonctionnel',20,'','1096-13','2022-10-12 12:05:55','2023',5,1,'542','qrcode/material_id_198.png');
INSERT INTO Material VALUES(199,'BL-GATE-40',54,'fonctionnel',20,'','36505','2022-10-12 12:05:55','2023',5,1,'542','qrcode/material_id_199.png');
INSERT INTO Material VALUES(200,'BL-GATE-41',54,'fonctionnel',20,'','364','2022-10-12 12:05:55','',NULL,NULL,'542','qrcode/material_id_200.png');
INSERT INTO Material VALUES(201,'BL-GATE-42',54,'fonctionnel',20,'','2473-21','2022-10-12 12:05:55','',NULL,NULL,'542','qrcode/material_id_201.png');
INSERT INTO Material VALUES(202,'BL-GATE-43',54,'fonctionnel',20,'','12334169','2022-10-12 12:05:55','',2,NULL,'543','qrcode/material_id_202.png');
INSERT INTO Material VALUES(203,'BL-GATE-44',54,'défectueux',22,'','24','2022-10-12 12:05:55','2023',1,1,'7008','qrcode/material_id_203.png');
INSERT INTO Material VALUES(204,'BL-GATE-45',54,'défectueux',22,'','17','2022-10-12 12:05:55','2023',1,1,'7008','qrcode/material_id_204.png');
INSERT INTO Material VALUES(205,'BL-GATE-46',54,'défectueux',22,'','25','2022-10-12 12:05:55','2023',1,1,'7008','qrcode/material_id_205.png');
INSERT INTO Material VALUES(206,'BL-GATE-47',54,'défectueux',22,'','13','2022-10-12 12:05:55','2023',1,1,'7008','qrcode/material_id_206.png');
INSERT INTO Material VALUES(207,'BL-OR-01',55,'inconnu',7,'','4502','2022-10-12 12:05:55','',5,NULL,'','qrcode/material_id_207.png');
INSERT INTO Material VALUES(208,'BL-PROG-01',56,'fonctionnel',4,'','111','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_208.png');
INSERT INTO Material VALUES(209,'BL-PROG-02',56,'fonctionnel',4,'','41','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_209.png');
INSERT INTO Material VALUES(210,'BL-PROG-03',56,'fonctionnel',4,'','45','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_210.png');
INSERT INTO Material VALUES(211,'BL-PROG-04',56,'fonctionnel',4,'','46','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_211.png');
INSERT INTO Material VALUES(212,'BL-PROG-05',56,'fonctionnel',4,'','54','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_212.png');
INSERT INTO Material VALUES(213,'BL-PROG-06',56,'fonctionnel',4,'','106','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_213.png');
INSERT INTO Material VALUES(214,'BL-PROG-07',56,'fonctionnel',4,'','110','2022-10-12 12:05:55','2023',5,1,'81A','qrcode/material_id_214.png');
INSERT INTO Material VALUES(215,'CA-01',58,'inconnu',19,'','6 unités','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_215.png');
INSERT INTO Material VALUES(216,'COMP-01',8,'fonctionnel',5,'TANDEM','28','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_216.png');
INSERT INTO Material VALUES(217,'COMP-02',8,'fonctionnel',5,'TANDEM','22','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_217.png');
INSERT INTO Material VALUES(218,'COMP-03',8,'fonctionnel',5,'TANDEM','46','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_218.png');
INSERT INTO Material VALUES(219,'COMP-04',8,'fonctionnel',5,'TANDEM','29','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_219.png');
INSERT INTO Material VALUES(220,'COMP-05',8,'fonctionnel',20,'','479-08','2022-10-12 12:05:55','2023',5,1,'871','qrcode/material_id_220.png');
INSERT INTO Material VALUES(221,'COMP-06',8,'défectueux',20,'','477-08','2022-10-12 12:05:55','',5,NULL,'871','qrcode/material_id_221.png');
INSERT INTO Material VALUES(222,'COMP-07',8,'fonctionnel',20,'','490-08','2022-10-12 12:05:55','2023',5,1,'871','qrcode/material_id_222.png');
INSERT INTO Material VALUES(223,'COMP-08',8,'fonctionnel',20,'','476-08','2022-10-12 12:05:55','2023',5,1,'871','qrcode/material_id_223.png');
INSERT INTO Material VALUES(224,'COMP-09',8,'fonctionnel',20,'','22300694','2022-10-12 12:05:55','23/03/2026',4,1,'994','qrcode/material_id_224.png');
INSERT INTO Material VALUES(225,'COMP-10',8,'fonctionnel',20,'','765-8','2022-10-12 12:05:55','2023',3,1,'994','qrcode/material_id_225.png');
INSERT INTO Material VALUES(226,'COMP-11',8,'fonctionnel',20,'','11 26 92 43','2022-10-12 12:05:55','2023',1,1,'994','qrcode/material_id_226.png');
INSERT INTO Material VALUES(227,'COMP-12',8,'fonctionnel',20,'','11 26 92 42','2022-10-12 12:05:55','2023',1,1,'994','qrcode/material_id_227.png');
INSERT INTO Material VALUES(228,'COMP-13',8,'fonctionnel',20,'','13 28 05 34','2022-10-12 12:05:55','2023',1,1,'994','qrcode/material_id_228.png');
INSERT INTO Material VALUES(229,'COMP-14',8,'fonctionnel',20,'','13 28 05 35','2022-10-12 12:05:55','2023',1,1,'994','qrcode/material_id_229.png');
INSERT INTO Material VALUES(230,'COMP-15',8,'fonctionnel',20,'','1023-9','2022-10-12 12:05:55','2023',5,1,'994','qrcode/material_id_230.png');
INSERT INTO Material VALUES(231,'COMP-16',8,'fonctionnel',20,'','22300695','2022-10-12 12:05:55','23/03/2026',5,1,'994','qrcode/material_id_231.png');
INSERT INTO Material VALUES(232,'COMP-17',8,'fonctionnel',20,'','731-8','2022-10-12 12:05:55','2023',5,1,'994','qrcode/material_id_232.png');
INSERT INTO Material VALUES(233,'COMP-18',8,'défectueux',20,'','1246-9','2022-10-12 12:05:55','',5,NULL,'994','qrcode/material_id_233.png');
INSERT INTO Material VALUES(234,'COMP-19',8,'fonctionnel',20,'Gaetan','1002-9','2022-10-12 12:05:55','',NULL,NULL,'994','qrcode/material_id_234.png');
INSERT INTO Material VALUES(235,'COMP-20',8,'fonctionnel',20,'','730-8','2022-10-12 12:05:55','2014',NULL,NULL,'994','qrcode/material_id_235.png');
INSERT INTO Material VALUES(236,'COMP-21',8,'fonctionnel',23,'','147','2022-10-12 12:05:55','',5,NULL,'7118','qrcode/material_id_236.png');
INSERT INTO Material VALUES(237,'COMP-22',8,'fonctionnel',23,'','12','2022-10-12 12:05:55','',5,NULL,'7178','qrcode/material_id_237.png');
INSERT INTO Material VALUES(238,'COMP-23',8,'fonctionnel',23,'','11','2022-10-12 12:05:55','',5,NULL,'7178','qrcode/material_id_238.png');
INSERT INTO Material VALUES(239,'DEL-01',9,'fonctionnel',4,'','11','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_239.png');
INSERT INTO Material VALUES(240,'DEL-02',9,'fonctionnel',4,'','6','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_240.png');
INSERT INTO Material VALUES(241,'DEL-03',9,'fonctionnel',4,'','9','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_241.png');
INSERT INTO Material VALUES(242,'DEL-04',9,'fonctionnel',4,'','5','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_242.png');
INSERT INTO Material VALUES(243,'DEL-05',9,'fonctionnel',4,'','14','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_243.png');
INSERT INTO Material VALUES(244,'DEL-06',9,'fonctionnel',4,'','19','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_244.png');
INSERT INTO Material VALUES(245,'DEL-07',9,'fonctionnel',4,'','12','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_245.png');
INSERT INTO Material VALUES(246,'DEL-08',9,'fonctionnel',4,'','395','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_246.png');
INSERT INTO Material VALUES(247,'DEL-09',9,'fonctionnel',4,'','4','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_247.png');
INSERT INTO Material VALUES(248,'DEL-10',9,'fonctionnel',4,'','394','2022-10-12 12:05:55','2023',5,1,'107','qrcode/material_id_248.png');
INSERT INTO Material VALUES(249,'DEL-11',9,'inconnu',4,'','2355','2022-10-12 12:05:55','',NULL,NULL,'107','qrcode/material_id_249.png');
INSERT INTO Material VALUES(250,'DEL-12',9,'fonctionnel',25,'','2572','2022-10-12 12:05:55','2023',5,1,'9053','qrcode/material_id_250.png');
INSERT INTO Material VALUES(251,'DEL-13',9,'inconnu',7,'','15208','2022-10-12 12:05:55','',5,NULL,'N9053','qrcode/material_id_251.png');
INSERT INTO Material VALUES(252,'DEL-14',9,'fonctionnel',25,'','2355','2022-10-12 12:05:55','2023',5,1,'N9053','qrcode/material_id_252.png');
INSERT INTO Material VALUES(253,'DEL-15',9,'inconnu',8,'','2572','2022-10-12 12:05:55','',5,NULL,'N9053','qrcode/material_id_253.png');
INSERT INTO Material VALUES(254,'DEL-16',9,'inconnu',8,'','5114','2022-10-12 12:05:55','',5,NULL,'N9053','qrcode/material_id_254.png');
INSERT INTO Material VALUES(255,'DEL-17',9,'inconnu',8,'','15165','2022-10-12 12:05:55','',5,NULL,'N9053','qrcode/material_id_255.png');
INSERT INTO Material VALUES(256,'DEL-18',9,'inconnu',8,'','8138','2022-10-12 12:05:55','',5,NULL,'N9053','qrcode/material_id_256.png');
INSERT INTO Material VALUES(257,'DEL-19',9,'inconnu',14,'','101','2022-10-12 12:05:55','',5,NULL,'101','qrcode/material_id_257.png');
INSERT INTO Material VALUES(258,'DEL-20',9,'fonctionnel',19,'','1','2022-10-12 12:05:55','2023',5,1,'R128','qrcode/material_id_258.png');
INSERT INTO Material VALUES(259,'DEL-21',9,'fonctionnel',19,'','2','2022-10-12 12:05:55','2023',5,1,'R128','qrcode/material_id_259.png');
INSERT INTO Material VALUES(260,'DEL-22',9,'fonctionnel',19,'','3','2022-10-12 12:05:55','2023',5,1,'R128','qrcode/material_id_260.png');
INSERT INTO Material VALUES(261,'DEL-23',9,'fonctionnel',20,'','229','2022-10-12 12:05:55','2023',5,1,'425','qrcode/material_id_261.png');
INSERT INTO Material VALUES(262,'DEL-24',9,'fonctionnel',20,'','13 19 10 19','2022-10-12 12:05:55','2023',2,1,'425A','qrcode/material_id_262.png');
INSERT INTO Material VALUES(263,'DEL-25',9,'inconnu',22,'','102','2022-10-12 12:05:55','',5,NULL,'102','qrcode/material_id_263.png');
INSERT INTO Material VALUES(264,'DEL-26',9,'inconnu',22,'','124','2022-10-12 12:05:55','',5,NULL,'102','qrcode/material_id_264.png');
INSERT INTO Material VALUES(265,'DEL-27',9,'fonctionnel',22,'','137','2022-10-12 12:05:55','2023',5,1,'102','qrcode/material_id_265.png');
INSERT INTO Material VALUES(266,'DEL-28',9,'fonctionnel',22,'','144','2022-10-12 12:05:55','2023',5,1,'102','qrcode/material_id_266.png');
INSERT INTO Material VALUES(267,'DEL-29',9,'inconnu',23,'','113','2022-10-12 12:05:55','',5,NULL,'7025','qrcode/material_id_267.png');
INSERT INTO Material VALUES(268,'DEL-30',9,'inconnu',23,'','61','2022-10-12 12:05:55','',5,NULL,'7025','qrcode/material_id_268.png');
INSERT INTO Material VALUES(269,'DEL-31',9,'fonctionnel',25,'','939','2022-10-12 12:05:55','2023',5,1,'FE290','qrcode/material_id_269.png');
INSERT INTO Material VALUES(270,'DEL-32',61,'inconnu',23,'','179','2022-10-12 12:05:55','',1,NULL,'BR30','qrcode/material_id_270.png');
INSERT INTO Material VALUES(271,'DEL-33',61,'inconnu',23,'','182','2022-10-12 12:05:55','',1,NULL,'BR30','qrcode/material_id_271.png');
INSERT INTO Material VALUES(272,'DEL-34',9,'inconnu',2,'','1','2022-10-12 12:05:55','',5,NULL,'361','qrcode/material_id_272.png');
INSERT INTO Material VALUES(273,'DEL-BOX-01',60,'inconnu',20,'','451-06','2022-10-12 12:05:55','',1,NULL,'DB463','qrcode/material_id_273.png');
INSERT INTO Material VALUES(274,'DEL-BOX-01',60,'inconnu',20,'','17997','2022-10-12 12:05:55','',1,NULL,'DB463','qrcode/material_id_274.png');
INSERT INTO Material VALUES(275,'DIS-CF-01',63,'inconnu',4,'','48','2022-10-12 12:05:55','',NULL,NULL,'413','qrcode/material_id_275.png');
INSERT INTO Material VALUES(276,'DIS-CF-02',67,'fonctionnel',4,'','340','2022-10-12 12:05:55','2023',5,1,'N96','qrcode/material_id_276.png');
INSERT INTO Material VALUES(277,'DIS-CF-03',63,'fonctionnel',13,'','101','2022-10-12 12:05:55','2023',5,1,'4331','qrcode/material_id_277.png');
INSERT INTO Material VALUES(278,'DIS-CF-04',63,'fonctionnel',13,'','120','2022-10-12 12:05:55','2023',5,1,'4331','qrcode/material_id_278.png');
INSERT INTO Material VALUES(279,'DIS-CF-05',63,'fonctionnel',13,'','102','2022-10-12 12:05:55','2023',5,1,'4331','qrcode/material_id_279.png');
INSERT INTO Material VALUES(280,'DIS-CF-06',63,'inconnu',13,'','122','2022-10-12 12:05:55','',5,NULL,'4331','qrcode/material_id_280.png');
INSERT INTO Material VALUES(281,'DIS-CF-07',63,'fonctionnel',13,'','4331 86 09 119','2022-10-12 12:05:55','2023',5,1,'4331','qrcode/material_id_281.png');
INSERT INTO Material VALUES(282,'DIS-CF-08',63,'fonctionnel',13,'','4331 90 11 131','2022-10-12 12:05:55','2023',5,1,'4331','qrcode/material_id_282.png');
INSERT INTO Material VALUES(283,'DIS-CF-09',63,'fonctionnel',13,'','4331 89 12 122','2022-10-12 12:05:55','2023',5,1,'4331','qrcode/material_id_283.png');
INSERT INTO Material VALUES(284,'DIS-CF-10',63,'inconnu',13,'','4351 8512-122','2022-10-12 12:05:55',NULL,5,NULL,'4351','qrcode/material_id_284.png');
INSERT INTO Material VALUES(285,'DIS-CF-11',63,'fonctionnel',13,'','4351 9210-126','2022-10-12 12:05:55','2023',5,1,'4351','qrcode/material_id_285.png');
INSERT INTO Material VALUES(286,'DIS-CF-12',63,'fonctionnel',13,'','9112 4351-103','2022-10-12 12:05:55','2023',5,1,'4351','qrcode/material_id_286.png');
INSERT INTO Material VALUES(287,'DIS-CF-13',67,'fonctionnel',16,'','62783','2022-10-12 12:05:55','2023',5,1,'821','qrcode/material_id_287.png');
INSERT INTO Material VALUES(288,'DIS-CF-14',63,'fonctionnel',16,'','55928','2022-10-12 12:05:55','2023',5,1,'825','qrcode/material_id_288.png');
INSERT INTO Material VALUES(289,'DIS-CF-15',63,'fonctionnel',16,'','43134','2022-10-12 12:05:55','2023',5,1,'825','qrcode/material_id_289.png');
INSERT INTO Material VALUES(290,'DIS-CF-16',63,'fonctionnel',16,'','55922','2022-10-12 12:05:55','2023',5,1,'825','qrcode/material_id_290.png');
INSERT INTO Material VALUES(291,'DIS-CF-17',63,'fonctionnel',16,'','42950','2022-10-12 12:05:55','2023',5,1,'825','qrcode/material_id_291.png');
INSERT INTO Material VALUES(292,'DIS-CF-18',63,'fonctionnel',16,'','45584','2022-10-12 12:05:55','2023',5,1,'825','qrcode/material_id_292.png');
INSERT INTO Material VALUES(293,'DIS-CF-19',63,'inconnu',20,'','16258328','2022-10-12 12:05:55','',2,NULL,'584','qrcode/material_id_293.png');
INSERT INTO Material VALUES(294,'DIS-CF-20',63,'inconnu',20,'','16266726','2022-10-12 12:05:55','',2,NULL,'584','qrcode/material_id_294.png');
INSERT INTO Material VALUES(295,'DIS-CF-21',63,'inconnu',20,'','07 34 80 13','2022-10-12 12:05:55','',2,NULL,'935','qrcode/material_id_295.png');
INSERT INTO Material VALUES(296,'DIS-CF-22',63,'inconnu',20,'','493','2022-10-12 12:05:55','',5,NULL,'463','qrcode/material_id_296.png');
INSERT INTO Material VALUES(297,'DIS-CF-23',63,'inconnu',20,'','595','2022-10-12 12:05:55','',5,NULL,'463','qrcode/material_id_297.png');
INSERT INTO Material VALUES(298,'DIS-CF-24',63,'inconnu',20,'','494','2022-10-12 12:05:55','',5,NULL,'463','qrcode/material_id_298.png');
INSERT INTO Material VALUES(299,'DIS-CF-25',63,'fonctionnel',20,'','1059','2022-10-12 12:05:55','2023',5,1,'463','qrcode/material_id_299.png');
INSERT INTO Material VALUES(300,'DIS-CF-26',63,'fonctionnel',20,'','497','2022-10-12 12:05:55','2023',5,1,'463','qrcode/material_id_300.png');
INSERT INTO Material VALUES(301,'DIS-CF-27',67,'fonctionnel',21,'','24060','2022-10-12 12:05:55','2023',5,1,'715','qrcode/material_id_301.png');
INSERT INTO Material VALUES(302,'DIS-CF-28',63,'fonctionnel',22,'','11','2022-10-12 12:05:55','2023',5,1,'7107','qrcode/material_id_302.png');
INSERT INTO Material VALUES(303,'DIS-CF-29',63,'fonctionnel',22,'','12','2022-10-12 12:05:55','2023',5,1,'7107','qrcode/material_id_303.png');
INSERT INTO Material VALUES(304,'DIS-CF-30',63,'fonctionnel',22,'','68','2022-10-12 12:05:55','2023',5,1,'7043','qrcode/material_id_304.png');
INSERT INTO Material VALUES(305,'DIS-CF-31',63,'fonctionnel',22,'','69','2022-10-12 12:05:55','2023',5,1,'7043','qrcode/material_id_305.png');
INSERT INTO Material VALUES(306,'DIS-CF-32',63,'fonctionnel',23,'','23','2022-10-12 12:05:55','2023',5,1,'7171','qrcode/material_id_306.png');
INSERT INTO Material VALUES(307,'DIS-CF-33',63,'fonctionnel',23,'','21','2022-10-12 12:05:55','2023',5,1,'7171','qrcode/material_id_307.png');
INSERT INTO Material VALUES(308,'DIS-CF-34',63,'fonctionnel',23,'','86','2022-10-12 12:05:55','2023',5,1,'7174','qrcode/material_id_308.png');
INSERT INTO Material VALUES(309,'DIS-CF-35',63,'fonctionnel',23,'','23','2022-10-12 12:05:55','2023',5,1,'7174','qrcode/material_id_309.png');
INSERT INTO Material VALUES(310,'DIS-CF-36',63,'inconnu',23,'','82','2022-10-12 12:05:55','',NULL,NULL,'7174','qrcode/material_id_310.png');
INSERT INTO Material VALUES(311,'DIS-CF-37',66,'fonctionnel',25,'','72','2022-10-12 12:05:55','2023',NULL,1,'FD256','qrcode/material_id_311.png');
INSERT INTO Material VALUES(312,'DIS-CF-38',64,'défectueux',22,'','16','2022-10-12 12:05:55','2023',5,1,'7018','qrcode/material_id_312.png');
INSERT INTO Material VALUES(313,'DIS-CF-39',65,'fonctionnel',20,'','102','2022-10-12 12:05:55','2023',5,1,'417','qrcode/material_id_313.png');
INSERT INTO Material VALUES(314,'DIS-CF-40',66,'inconnu',25,'','72','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_314.png');
INSERT INTO Material VALUES(315,'DIS-CF-41',67,'inconnu',19,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_315.png');
INSERT INTO Material VALUES(316,'DIS-CF-42',10,'défectueux',10,'','15706','2022-10-12 12:05:55','2023',5,1,'204A','qrcode/material_id_316.png');
INSERT INTO Material VALUES(317,'DIS-CF-43',10,'inconnu',10,'','1','2022-10-12 12:05:55','',NULL,NULL,'204A','qrcode/material_id_317.png');
INSERT INTO Material VALUES(318,'DIS-CF-44',10,'fonctionnel',15,'','1','2022-10-12 12:05:55','2023',5,1,'312','qrcode/material_id_318.png');
INSERT INTO Material VALUES(319,'DISTR-A-01',69,'fonctionnel',19,'','45','2022-10-12 12:05:55','2023',5,1,NULL,'qrcode/material_id_319.png');
INSERT INTO Material VALUES(320,'DISTR-A-02',69,'fonctionnel',19,'','19L','2022-10-12 12:05:55','2023',5,1,NULL,'qrcode/material_id_320.png');
INSERT INTO Material VALUES(321,'DISTR-A-03',69,'fonctionnel',19,'','15L','2022-10-12 12:05:55','2023',5,1,NULL,'qrcode/material_id_321.png');
INSERT INTO Material VALUES(322,'DISTR-BT-01',70,'fonctionnel',15,'','1b','2022-10-12 12:05:55','2023',1,1,'358','qrcode/material_id_322.png');
INSERT INTO Material VALUES(323,'DISTR-BT-02',70,'fonctionnel',15,'','1a','2022-10-12 12:05:55','2023',NULL,1,'358','qrcode/material_id_323.png');
INSERT INTO Material VALUES(324,'DISTR-HT-01',71,'inconnu',19,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_324.png');
INSERT INTO Material VALUES(325,'DISTR-PA-01',72,'inconnu',19,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_325.png');
INSERT INTO Material VALUES(326,'DISTR-PA-02',72,'inconnu',19,'','2','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_326.png');
INSERT INTO Material VALUES(327,'DISTR-PA-03',72,'inconnu',19,'','85','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_327.png');
INSERT INTO Material VALUES(328,'DIV-01',23,'inconnu',6,'','12875','2022-10-12 12:05:55','',NULL,NULL,'1414','qrcode/material_id_328.png');
INSERT INTO Material VALUES(329,'DIV-02',24,'inconnu',24,'','12','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_329.png');
INSERT INTO Material VALUES(330,'FIFO-LIN-01',74,'inconnu',16,'','94594','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_330.png');
INSERT INTO Material VALUES(331,'FIFO-LIN-02',74,'inconnu',16,'Karl(Carole)','66370','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_331.png');
INSERT INTO Material VALUES(332,'FIFO-LIN-03',74,'inconnu',16,'','94558','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_332.png');
INSERT INTO Material VALUES(333,'FIFO-LIN-04',74,'inconnu',16,'','58510','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_333.png');
INSERT INTO Material VALUES(334,'FIFO-LIN-05',74,'inconnu',16,'Karl(Carole)','60037','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_334.png');
INSERT INTO Material VALUES(335,'FIFO-LIN-06',74,'inconnu',16,'','94597','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_335.png');
INSERT INTO Material VALUES(336,'FIFO-LIN-07',74,'inconnu',16,'','93219','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_336.png');
INSERT INTO Material VALUES(337,'FIFO-LIN-08',74,'inconnu',16,'','60041','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_337.png');
INSERT INTO Material VALUES(338,'FIFO-LIN-09',74,'inconnu',16,'','45973','2022-10-12 12:05:55','',1,NULL,'428F','qrcode/material_id_338.png');
INSERT INTO Material VALUES(339,'FIFO-LIN-10',74,'inconnu',16,'','94596','2022-10-12 12:05:55','',NULL,NULL,'428F','qrcode/material_id_339.png');
INSERT INTO Material VALUES(340,'FIFO-LIN-11',74,'inconnu',18,'','27242','2022-10-12 12:05:55','',1,NULL,'428A','qrcode/material_id_340.png');
INSERT INTO Material VALUES(341,'FIFO-LIN-12',75,'inconnu',16,'','46964','2022-10-12 12:05:55','',5,NULL,'429A','qrcode/material_id_341.png');
INSERT INTO Material VALUES(342,'FIFO-LIN-13',75,'inconnu',16,'','46962','2022-10-12 12:05:55','',5,NULL,'429A','qrcode/material_id_342.png');
INSERT INTO Material VALUES(343,'FIFO-LIN-14',76,'fonctionnel',15,'','92','2022-10-12 12:05:55','2023',5,1,'364','qrcode/material_id_343.png');
INSERT INTO Material VALUES(344,'FIFO-LIN-15',77,'défectueux',23,'','27','2022-10-12 12:05:55','2023',5,1,'7010','qrcode/material_id_344.png');
INSERT INTO Material VALUES(345,'FIFO-LIN-16',14,'inconnu',13,'','4281 1185-111','2022-10-12 12:05:55','',5,NULL,'4282','qrcode/material_id_345.png');
INSERT INTO Material VALUES(346,'FIFO-LIN-17',14,'fonctionnel',13,'','4281 1185-112','2022-10-12 12:05:55','23/03/2026',5,1,'4282','qrcode/material_id_346.png');
INSERT INTO Material VALUES(347,'FIFO-LIN-18',14,'fonctionnel',13,'','4281 1185-109','2022-10-12 12:05:55','23/03/2026',5,1,'4282','qrcode/material_id_347.png');
INSERT INTO Material VALUES(348,'FIFO-LIN-19',14,'fonctionnel',13,'','4281 1185-110','2022-10-12 12:05:55','23/03/2026',5,1,'4282','qrcode/material_id_348.png');
INSERT INTO Material VALUES(349,'FIFO-LIN-20',14,'défectueux',22,'','28','2022-10-12 12:05:55','2023',NULL,1,'7010','qrcode/material_id_349.png');
INSERT INTO Material VALUES(350,'GEN-01',15,'inconnu',15,'','541','2022-10-12 12:05:55','',5,NULL,'251','qrcode/material_id_350.png');
INSERT INTO Material VALUES(351,'GEN-02',15,'fonctionnel',15,'Gaetan','540','2022-10-12 12:05:55','2023',5,1,'251','qrcode/material_id_351.png');
INSERT INTO Material VALUES(352,'GEN-03',15,'fonctionnel',15,'','5','2022-10-12 12:05:55','2023',1,1,'342','qrcode/material_id_352.png');
INSERT INTO Material VALUES(353,'GEN-04',15,'fonctionnel',15,'','1','2022-10-12 12:05:55','2023',1,1,'342','qrcode/material_id_353.png');
INSERT INTO Material VALUES(354,'GEN-05',15,'inconnu',15,'','2','2022-10-12 12:05:55','',1,NULL,'342','qrcode/material_id_354.png');
INSERT INTO Material VALUES(355,'GEN-06',15,'inconnu',15,'','4','2022-10-12 12:05:55','',NULL,NULL,'342','qrcode/material_id_355.png');
INSERT INTO Material VALUES(356,'GEN-07',15,'inconnu',15,'','6','2022-10-12 12:05:55','',NULL,NULL,'342','qrcode/material_id_356.png');
INSERT INTO Material VALUES(357,'INV-01',79,'fonctionnel',19,'','10','2022-10-12 12:05:55','2023',5,1,NULL,'qrcode/material_id_357.png');
INSERT INTO Material VALUES(358,'INV-02',16,'inconnu',3,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_358.png');
INSERT INTO Material VALUES(359,'INV-03',16,'inconnu',3,'','2','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_359.png');
INSERT INTO Material VALUES(360,'LIM-DUAL-01',13,'inconnu',7,'','2625','2022-10-12 12:05:55','',5,NULL,'FE251','qrcode/material_id_360.png');
INSERT INTO Material VALUES(361,'LIM-DUAL-02',13,'inconnu',22,'','11','2022-10-12 12:05:55','',5,NULL,'7038','qrcode/material_id_361.png');
INSERT INTO Material VALUES(362,'MEL-2F-01',81,'fonctionnel',22,'','16','2022-10-12 12:05:55','2023',5,1,'7009','qrcode/material_id_362.png');
INSERT INTO Material VALUES(363,'MEL-2F-02',81,'défectueux',22,'','14','2022-10-12 12:05:55','2023',5,1,'7009','qrcode/material_id_363.png');
INSERT INTO Material VALUES(364,'MEL-2F-03',81,'défectueux',22,'','15','2022-10-12 12:05:55','2023',5,1,'7009','qrcode/material_id_364.png');
INSERT INTO Material VALUES(365,'MEL-AN-01',82,'inconnu',19,'','11','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_365.png');
INSERT INTO Material VALUES(366,'MULT-01',18,'inconnu',16,'IPN A921','59789','2022-10-12 12:05:55','',1,NULL,'380A','qrcode/material_id_366.png');
INSERT INTO Material VALUES(367,'MULT-02',18,'inconnu',16,'IPN A921','54629','2022-10-12 12:05:55','',1,NULL,'380A','qrcode/material_id_367.png');
INSERT INTO Material VALUES(368,'OSC-01',19,'inconnu',28,'','CO14075','2022-10-12 12:05:55','',1,NULL,'TBS 1072B-EDU','qrcode/material_id_368.png');
INSERT INTO Material VALUES(369,'OSC-02',19,'inconnu',28,'','CO14063','2022-10-12 12:05:55','',1,NULL,'TBS 1072B-EDU','qrcode/material_id_369.png');
INSERT INTO Material VALUES(370,'OSC-03',19,'inconnu',28,'','CO14060','2022-10-12 12:05:55','',1,NULL,'TBS 1072B-EDU','qrcode/material_id_370.png');
INSERT INTO Material VALUES(371,'OSC-04',19,'inconnu',28,'','CO14049','2022-10-12 12:05:55','',1,NULL,'TBS 1072B-EDU','qrcode/material_id_371.png');
INSERT INTO Material VALUES(372,'OSC-05',19,'inconnu',28,'','CO167710','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_372.png');
INSERT INTO Material VALUES(373,'OSC-06',19,'inconnu',28,'','CO16665','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_373.png');
INSERT INTO Material VALUES(374,'OSC-07',19,'inconnu',28,'','CO16671','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_374.png');
INSERT INTO Material VALUES(375,'OSC-08',19,'inconnu',28,'','CO16675','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_375.png');
INSERT INTO Material VALUES(376,'OSC-09',19,'inconnu',28,'','CO16663','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_376.png');
INSERT INTO Material VALUES(377,'OSC-10',19,'inconnu',28,'','CO16662','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_377.png');
INSERT INTO Material VALUES(378,'OSC-11',19,'inconnu',28,'','CO43653','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_378.png');
INSERT INTO Material VALUES(379,'OSC-12',19,'inconnu',28,'','CO16672','2022-10-12 12:05:55','',1,NULL,'TDS1002','qrcode/material_id_379.png');
INSERT INTO Material VALUES(380,'OSC-13',19,'inconnu',28,'','CO16673','2022-10-12 12:05:55','',NULL,NULL,'TDS1002','qrcode/material_id_380.png');
INSERT INTO Material VALUES(381,'OSC-14',19,'inconnu',28,'','CO55878','2022-10-12 12:05:55','',1,NULL,'TDS1002B','qrcode/material_id_381.png');
INSERT INTO Material VALUES(382,'OSC-15',19,'inconnu',28,'','BO22709','2022-10-12 12:05:55','',1,NULL,'TDS210','qrcode/material_id_382.png');
INSERT INTO Material VALUES(383,'PAMP-JONC-01',86,'inconnu',19,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_383.png');
INSERT INTO Material VALUES(384,'PAMP-JONC-02',86,'inconnu',19,'','2','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_384.png');
INSERT INTO Material VALUES(385,'PAMP-JONC-03',86,'inconnu',19,'','3','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_385.png');
INSERT INTO Material VALUES(386,'PAMP-JONC-04',86,'inconnu',19,'','4','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_386.png');
INSERT INTO Material VALUES(387,'PAMP-JONC-05',86,'inconnu',19,'','5','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_387.png');
INSERT INTO Material VALUES(388,'PAMP-JONC-06',86,'inconnu',19,'','6','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_388.png');
INSERT INTO Material VALUES(389,'PAMP-JONC-07',87,'inconnu',19,'','1','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_389.png');
INSERT INTO Material VALUES(390,'PMT-EMB-01',84,'défectueux',19,'','2361-17','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_390.png');
INSERT INTO Material VALUES(391,'PMT-EMB-02',84,'défectueux',19,'','5625-I / IR045-24','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_391.png');
INSERT INTO Material VALUES(392,'PMT-EMB-03',84,'défectueux',19,'','DC803 / IR07X6-24','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_392.png');
INSERT INTO Material VALUES(393,'PMT-EMB-04',84,'défectueux',19,'','PM2','2022-10-12 12:05:55','',1,NULL,'','qrcode/material_id_393.png');
INSERT INTO Material VALUES(394,'PMT-EMB-05',84,'inconnu',19,'','/IR103-20','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_394.png');
INSERT INTO Material VALUES(395,'PMT-EMB-06',84,'défectueux',19,'','AB2719-1','2022-10-12 12:05:55','',2,NULL,'','qrcode/material_id_395.png');
INSERT INTO Material VALUES(396,'PMT-EMB-07',84,'défectueux',19,'','D9021 / IR0651-24','2022-10-12 12:05:55','',3,NULL,'','qrcode/material_id_396.png');
INSERT INTO Material VALUES(397,'PMT-EMB-08',84,'défectueux',19,'','E8142 / 2368-17','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_397.png');
INSERT INTO Material VALUES(398,'PMT-EMB-09',84,'inconnu',19,'','710-I / ?','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_398.png');
INSERT INTO Material VALUES(399,'PMT-EMB-10',84,'défectueux',19,'','DS261 / IR004820','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_399.png');
INSERT INTO Material VALUES(400,'PMT-EMB-11',84,'défectueux',19,'','6910-I / ?','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_400.png');
INSERT INTO Material VALUES(401,'PMT-EMB-12',84,'défectueux',19,'','DC854 / 2614-20','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_401.png');
INSERT INTO Material VALUES(402,'PMT-EMB-13',84,'défectueux',19,'','AB2481-1 / ?','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_402.png');
INSERT INTO Material VALUES(403,'PMT-EMB-14',84,'défectueux',19,'','DC851 / 858','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_403.png');
INSERT INTO Material VALUES(404,'PMT-EMB-15',84,'fonctionnel',19,'','IR0652','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_404.png');
INSERT INTO Material VALUES(405,'PMT-EMB-16',84,'défectueux',19,'','6583-I / 2197','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_405.png');
INSERT INTO Material VALUES(406,'PMT-EMB-17',84,'défectueux',19,'','01703-1 / IR0269','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_406.png');
INSERT INTO Material VALUES(407,'PMT-EMB-18',84,'fonctionnel',19,'','10404-1','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_407.png');
INSERT INTO Material VALUES(408,'PMT-EMB-19',84,'défectueux',19,'','E0194/953','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_408.png');
INSERT INTO Material VALUES(409,'PMT-EMB-20',84,'défectueux',19,'','PM2 / IR0652','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_409.png');
INSERT INTO Material VALUES(410,'PMT-EMB-21',84,'défectueux',19,'','AA6585-1 / 1866-12','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_410.png');
INSERT INTO Material VALUES(411,'PMT-EMB-22',84,'défectueux',19,'','DS260 / IR010820','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_411.png');
INSERT INTO Material VALUES(412,'PMT-EMB-23',84,'défectueux',19,'','711-1/4505','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_412.png');
INSERT INTO Material VALUES(413,'PMT-EMB-24',84,'fonctionnel',19,'','PM1 / 13701','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_413.png');
INSERT INTO Material VALUES(414,'PMT-EMB-25',84,'défectueux',19,'','D5502 / IR0100-20','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_414.png');
INSERT INTO Material VALUES(415,'PMT-EMB-26',84,'défectueux',19,'','D7537 / 4274-11','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_415.png');
INSERT INTO Material VALUES(416,'PMT-EMB-27',84,'défectueux',19,'','D1399 / 1950-12','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_416.png');
INSERT INTO Material VALUES(417,'PMT-EMB-28',84,'fonctionnel',19,'','905-3/12215529','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_417.png');
INSERT INTO Material VALUES(418,'PMT-EMB-29',84,'défectueux',19,'','9234-1/','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_418.png');
INSERT INTO Material VALUES(419,'PMT-EMB-30',84,'défectueux',19,'','/1037-91','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_419.png');
INSERT INTO Material VALUES(420,'PMT-EMB-31',84,'défectueux',19,'','1721-1/','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_420.png');
INSERT INTO Material VALUES(421,'PMT-EMB-32',84,'défectueux',19,'','679-1/4964','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_421.png');
INSERT INTO Material VALUES(422,'PMT-EMB-33',84,'inconnu',19,'','PJ044/2622-20','2022-10-12 12:05:55','',NULL,NULL,'','qrcode/material_id_422.png');
INSERT INTO Material VALUES(423,'PMT-EMB-34',84,'défaillant',19,'POLAREdéfectueux','PM2'',/424','2022-10-12 12:05:55',NULL,NULL,NULL,'','qrcode/material_id_423.png');
INSERT INTO Material VALUES(424,'PUL-STR-01',22,'fonctionnel',20,'','793','2022-10-12 12:05:55','2023',5,1,'411','qrcode/material_id_424.png');
INSERT INTO Material VALUES(425,'PUL-STR-02',22,'fonctionnel',20,'','151','2022-10-12 12:05:55','2023',5,1,'411','qrcode/material_id_425.png');
INSERT INTO Material VALUES(426,'PUL-STR-03',22,'fonctionnel',20,'','124','2022-10-12 12:05:55','2023',5,1,'411','qrcode/material_id_426.png');
INSERT INTO Material VALUES(427,'PUL-STR-04',22,'inconnu',20,'','134','2022-10-12 12:05:55','',5,NULL,'411','qrcode/material_id_427.png');
INSERT INTO Material VALUES(428,'SEL-MON-01',25,'fonctionnel',15,'','1','2022-10-12 12:05:55','2023',1,1,'204','qrcode/material_id_428.png');
INSERT INTO Material VALUES(429,'SEL-MON-02',25,'fonctionnel',15,'','2','2022-10-12 12:05:55','2023',1,1,'204','qrcode/material_id_429.png');
INSERT INTO Material VALUES(430,'SEL-MON-03',25,'fonctionnel',15,'','3','2022-10-12 12:05:55','2023',1,1,'204','qrcode/material_id_430.png');
INSERT INTO Material VALUES(431,'TIM-CAL-01',89,'fonctionnel',29,'','153','2022-10-12 12:05:55','2023',1,1,'TC850','qrcode/material_id_431.png');
INSERT INTO Material VALUES(432,'TIM-DIV-01',96,'fonctionnel',16,'','68159','2022-10-12 12:05:55','2023',1,1,'624','qrcode/material_id_432.png');
INSERT INTO Material VALUES(433,'TIM-DIV-02',101,'fonctionnel',20,'','1408-28','2022-10-12 12:05:55','2023',5,1,'467','qrcode/material_id_433.png');
INSERT INTO Material VALUES(434,'TIM-DIV-03',101,'inconnu',20,'','6346726','2022-10-12 12:05:55','2013/2014',NULL,NULL,'467','qrcode/material_id_434.png');
INSERT INTO Material VALUES(435,'TIM-DUAL-01',90,'fonctionnel',4,'','184','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_435.png');
INSERT INTO Material VALUES(436,'TIM-DUAL-02',90,'fonctionnel',4,'','182','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_436.png');
INSERT INTO Material VALUES(437,'TIM-DUAL-03',90,'fonctionnel',4,'','185','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_437.png');
INSERT INTO Material VALUES(438,'TIM-DUAL-04',90,'fonctionnel',4,'','195','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_438.png');
INSERT INTO Material VALUES(439,'TIM-DUAL-05',90,'fonctionnel',4,'','196','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_439.png');
INSERT INTO Material VALUES(440,'TIM-DUAL-06',90,'fonctionnel',4,'','181','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_440.png');
INSERT INTO Material VALUES(441,'TIM-DUAL-07',90,'fonctionnel',4,'','183','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_441.png');
INSERT INTO Material VALUES(442,'TIM-DUAL-08',90,'fonctionnel',4,'','149','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_442.png');
INSERT INTO Material VALUES(443,'TIM-DUAL-09',90,'fonctionnel',4,'','150','2022-10-12 12:05:55','2023',5,1,'2255','qrcode/material_id_443.png');
INSERT INTO Material VALUES(444,'TIM-DUAL-10',90,'inconnu',4,'RDD (Io)','152','2022-10-12 12:05:55','',NULL,NULL,'2255','qrcode/material_id_444.png');
INSERT INTO Material VALUES(445,'TIM-DUAL-11',90,'inconnu',4,'Tandem(Io??)','194','2022-10-12 12:05:55','',NULL,NULL,'2255','qrcode/material_id_445.png');
INSERT INTO Material VALUES(446,'TIM-DUAL-12',90,'fonctionnel',4,'','771','2022-10-12 12:05:55','2023',5,1,'N93B','qrcode/material_id_446.png');
INSERT INTO Material VALUES(447,'TIM-DUAL-13',90,'inconnu',16,'IPNA921','3775','2022-10-12 12:05:55','',1,NULL,'222','qrcode/material_id_447.png');
INSERT INTO Material VALUES(448,'TIM-DUAL-14',91,'fonctionnel',23,'','22','2022-10-12 12:05:55','2023',1,1,'7158','qrcode/material_id_448.png');
INSERT INTO Material VALUES(449,'TIM-FILT-01',92,'inconnu',20,'','7278342','2022-10-12 12:05:55','',2,NULL,'474','qrcode/material_id_449.png');
INSERT INTO Material VALUES(450,'TIM-FILT-02',93,'fonctionnel',4,'','00 51','2022-10-12 12:05:55','2023',2,1,'978','qrcode/material_id_450.png');
INSERT INTO Material VALUES(451,'TIM-FILT-03',93,'fonctionnel',4,'','00 86','2022-10-12 12:05:55','2023',5,1,'978','qrcode/material_id_451.png');
INSERT INTO Material VALUES(452,'TIM-FILT-04',93,'fonctionnel',6,'','1004 34 39','2022-10-12 12:05:55','2023',5,1,'2111','qrcode/material_id_452.png');
INSERT INTO Material VALUES(453,'TIM-FILT-05',92,'fonctionnel',20,'','1216','2022-10-12 12:05:55','2023',5,1,'454','qrcode/material_id_453.png');
INSERT INTO Material VALUES(454,'TIM-FILT-06',92,'fonctionnel',20,'','2496-2','2022-10-12 12:05:55','2023',5,1,'454','qrcode/material_id_454.png');
INSERT INTO Material VALUES(455,'TIM-FILT-07',92,'inconnu',20,'','07 27 83 42','2022-10-12 12:05:55','',2,NULL,'474','qrcode/material_id_455.png');
INSERT INTO Material VALUES(456,'TIM-FILT-08',92,'fonctionnel',20,'','2473-21','2022-10-12 12:05:55','2023',5,1,'474','qrcode/material_id_456.png');
INSERT INTO Material VALUES(457,'TIM-FILT-09',92,'fonctionnel',20,'','3034-K','2022-10-12 12:05:55','2023',5,1,'474','qrcode/material_id_457.png');
INSERT INTO Material VALUES(458,'TIM-FILT-10',92,'fonctionnel',20,'','50','2022-10-12 12:05:55','2023',5,1,'474','qrcode/material_id_458.png');
INSERT INTO Material VALUES(459,'TIM-FILT-11',92,'fonctionnel',20,'','06 33 53 23','2022-10-12 12:05:55','2023',5,1,'474','qrcode/material_id_459.png');
INSERT INTO Material VALUES(460,'TIM-FILT-12',92,'fonctionnel',20,'','11 23 78 85','2022-10-12 12:05:55','2023',5,1,'474','qrcode/material_id_460.png');
INSERT INTO Material VALUES(461,'TIM-FILT-13',92,'fonctionnel',20,'','11 25 83 64','2022-10-12 12:05:55','2023',5,1,'474','qrcode/material_id_461.png');
INSERT INTO Material VALUES(462,'TIM-HORL-01',95,'fonctionnel',14,'','1','2022-10-12 12:05:55','2023',1,1,'351','qrcode/material_id_462.png');
INSERT INTO Material VALUES(463,'TIM-PO-01',97,'inconnu',20,'','170','2022-10-12 12:05:55','',5,NULL,'403','qrcode/material_id_463.png');
INSERT INTO Material VALUES(464,'TIM-PO-02',97,'défectueux',20,'','198','2022-10-12 12:05:55','2023',5,2,'403','qrcode/material_id_464.png');
INSERT INTO Material VALUES(465,'TIM-PO-03',97,'inconnu',20,'','905','2022-10-12 12:05:55','',5,NULL,'403','qrcode/material_id_465.png');
INSERT INTO Material VALUES(466,'TIM-PO-04',97,'inconnu',20,'','233','2022-10-12 12:05:55','',5,NULL,'403','qrcode/material_id_466.png');
INSERT INTO Material VALUES(467,'TIM-SCA-01',98,'fonctionnel',6,'','1988','2022-10-12 12:05:55','2023',1,1,'835','qrcode/material_id_467.png');
INSERT INTO Material VALUES(468,'TIM-SCA-02',98,'défectueux',11,'','26206','2022-10-12 12:05:55','2023',5,2,'SCA-N-4','qrcode/material_id_468.png');
INSERT INTO Material VALUES(469,'TIM-SCA-03',98,'fonctionnel',11,'','26207','2022-10-12 12:05:55','2023',5,1,'SCA-N-4','qrcode/material_id_469.png');
INSERT INTO Material VALUES(470,'TIM-SCA-04',98,'fonctionnel',20,'','1269','2022-10-12 12:05:55','2023',1,1,'455','qrcode/material_id_470.png');
INSERT INTO Material VALUES(471,'TIM-SCA-05',98,'fonctionnel',20,'','774','2022-10-12 12:05:55','2023',1,1,'455','qrcode/material_id_471.png');
INSERT INTO Material VALUES(472,'TIM-SCA-06',98,'fonctionnel',20,'','231','2022-10-12 12:05:55','2023',5,1,'455','qrcode/material_id_472.png');
INSERT INTO Material VALUES(473,'TIM-SCA-07',98,'fonctionnel',20,'','1017','2022-10-12 12:05:55','',7,NULL,'455','qrcode/material_id_473.png');
INSERT INTO Material VALUES(474,'TIM-SCA-08',98,'fonctionnel',20,'','1235','2022-10-12 12:05:55','',7,NULL,'455','qrcode/material_id_474.png');
INSERT INTO Material VALUES(475,'TIM-SCA-09',98,'fonctionnel',20,'','631 1146','2022-10-12 12:05:55','2023',2,1,'551','qrcode/material_id_475.png');
INSERT INTO Material VALUES(476,'TIM-SCA-10',98,'fonctionnel',20,'','IR 02 29 30','2022-10-12 12:05:55','2023',2,1,'551','qrcode/material_id_476.png');
INSERT INTO Material VALUES(477,'TIM-SCA-11',98,'fonctionnel',20,'','10270610','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_477.png');
INSERT INTO Material VALUES(478,'TIM-SCA-12',98,'fonctionnel',20,'','IR 07 00','2022-10-12 12:05:55','2023',2,1,'551','qrcode/material_id_478.png');
INSERT INTO Material VALUES(479,'TIM-SCA-13',98,'défectueux',20,'','IR 02 31 30','2022-10-12 12:05:55','2023',2,2,'551','qrcode/material_id_479.png');
INSERT INTO Material VALUES(480,'TIM-SCA-14',98,'fonctionnel',20,'','09 19 14 27','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_480.png');
INSERT INTO Material VALUES(481,'TIM-SCA-15',98,'défectueux',20,'','10 28 12 61','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_481.png');
INSERT INTO Material VALUES(482,'TIM-SCA-16',98,'fonctionnel',20,'','09 29 37 63','2022-10-12 12:05:55','2023',3,1,'551','qrcode/material_id_482.png');
INSERT INTO Material VALUES(483,'TIM-SCA-17',98,'défectueux',20,'','IR0737-32','2022-10-12 12:05:55','',1,NULL,'551','qrcode/material_id_483.png');
INSERT INTO Material VALUES(484,'TIM-SCA-18',98,'fonctionnel',20,'','201294','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_484.png');
INSERT INTO Material VALUES(485,'TIM-SCA-19',98,'fonctionnel',20,'','IR 50 01 696','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_485.png');
INSERT INTO Material VALUES(486,'TIM-SCA-20',98,'fonctionnel',20,'','09 15 39 67','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_486.png');
INSERT INTO Material VALUES(487,'TIM-SCA-21',98,'fonctionnel',20,'','11 26 53 42','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_487.png');
INSERT INTO Material VALUES(488,'TIM-SCA-22',98,'fonctionnel',20,'','11 26 53 41','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_488.png');
INSERT INTO Material VALUES(489,'TIM-SCA-23',98,'fonctionnel',20,'','BK309','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_489.png');
INSERT INTO Material VALUES(490,'TIM-SCA-24',98,'fonctionnel',20,'','124','2022-10-12 12:05:55','2023',1,1,'551','qrcode/material_id_490.png');
INSERT INTO Material VALUES(491,'TIM-SCA-25',98,'fonctionnel',20,'','202394-2','2022-10-12 12:05:55','',1,NULL,'551','qrcode/material_id_491.png');
INSERT INTO Material VALUES(492,'TIM-SCA-26',98,'fonctionnel',20,'','IR0091 30','2022-10-12 12:05:55','23/03/2026',1,1,'551','qrcode/material_id_492.png');
INSERT INTO Material VALUES(493,'TIM-SCA-27',98,'fonctionnel',20,'','16118156','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_493.png');
INSERT INTO Material VALUES(494,'TIM-SCA-28',98,'fonctionnel',20,'','14300504','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_494.png');
INSERT INTO Material VALUES(495,'TIM-SCA-29',98,'fonctionnel',20,'','14300503','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_495.png');
INSERT INTO Material VALUES(496,'TIM-SCA-30',98,'fonctionnel',20,'','14283439','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_496.png');
INSERT INTO Material VALUES(497,'TIM-SCA-31',98,'fonctionnel',20,'','14300505','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_497.png');
INSERT INTO Material VALUES(498,'TIM-SCA-32',98,'fonctionnel',20,'','16259438','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_498.png');
INSERT INTO Material VALUES(499,'TIM-SCA-33',98,'fonctionnel',20,'','16259439','2022-10-12 12:05:55','',2,NULL,'551','qrcode/material_id_499.png');
INSERT INTO Material VALUES(500,'TIM-SCA-34',98,'fonctionnel',20,'','9293762','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_500.png');
INSERT INTO Material VALUES(501,'TIM-SCA-35',98,'fonctionnel',20,'','9282370','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_501.png');
INSERT INTO Material VALUES(502,'TIM-SCA-36',98,'fonctionnel',20,'','9282380','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_502.png');
INSERT INTO Material VALUES(503,'TIM-SCA-37',98,'fonctionnel',20,'','9282381','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_503.png');
INSERT INTO Material VALUES(504,'TIM-SCA-38',98,'fonctionnel',20,'','9282379','2022-10-12 12:05:55','',3,NULL,'551','qrcode/material_id_504.png');
INSERT INTO Material VALUES(505,'TIM-SCA-39',98,'fonctionnel',20,'','BK316','2022-10-12 12:05:55','2023',5,1,'551','qrcode/material_id_505.png');
INSERT INTO Material VALUES(506,'TIM-SCA-40',98,'fonctionnel',20,'','BK312','2022-10-12 12:05:55','2023',5,1,'551','qrcode/material_id_506.png');
INSERT INTO Material VALUES(507,'TIM-SCA-41',98,'fonctionnel',20,'','09 10 64 52','2022-10-12 12:05:55','2023',5,1,'551','qrcode/material_id_507.png');
INSERT INTO Material VALUES(508,'TIM-SCA-42',98,'fonctionnel',20,'','BK315','2022-10-12 12:05:55','',NULL,NULL,'551','qrcode/material_id_508.png');
INSERT INTO Material VALUES(509,'TIM-SCA-43',98,'fonctionnel',20,'','09 10 64 54','2022-10-12 12:05:55','',NULL,NULL,'551','qrcode/material_id_509.png');
INSERT INTO Material VALUES(510,'TIM-SCA-44',98,'fonctionnel',20,'','BK308','2022-10-12 12:05:55','',7,NULL,'551','qrcode/material_id_510.png');
INSERT INTO Material VALUES(511,'TIM-SCA-45',98,'défectueux',20,'','BK313','2022-10-12 12:05:55','2023',NULL,2,'551','qrcode/material_id_511.png');
INSERT INTO Material VALUES(512,'TIM-SCA-46',98,'fonctionnel',20,'','749131007','2022-10-12 12:05:55','',2,NULL,'552','qrcode/material_id_512.png');
INSERT INTO Material VALUES(513,'TIM-SCA-47',98,'fonctionnel',23,'','75','2022-10-12 12:05:55','2023',5,1,'7156','qrcode/material_id_513.png');
INSERT INTO Material VALUES(514,'TIM-SCA-48',98,'fonctionnel',23,'','74','2022-10-12 12:05:55','2023',5,1,'7156','qrcode/material_id_514.png');
INSERT INTO Material VALUES(515,'TIM-TAC-01',99,'fonctionnel',20,'','0728 9455','2022-10-12 12:05:55','',2,NULL,'566','qrcode/material_id_515.png');
INSERT INTO Material VALUES(516,'TIM-TAC-02',99,'fonctionnel',20,'','IR02 41-6','2022-10-12 12:05:55','2023',2,1,'566','qrcode/material_id_516.png');
INSERT INTO Material VALUES(517,'TIM-TAC-03',99,'fonctionnel',20,'','13192074','2022-10-12 12:05:55','',2,NULL,'566','qrcode/material_id_517.png');
INSERT INTO Material VALUES(518,'TIM-TAC-04',99,'fonctionnel',20,'','14309194','2022-10-12 12:05:55','2023',1,1,'566','qrcode/material_id_518.png');
INSERT INTO Material VALUES(519,'TIM-TAC-05',99,'fonctionnel',20,'','1622','2022-10-12 12:05:55','2023',5,1,'566','qrcode/material_id_519.png');
INSERT INTO Material VALUES(520,'TIM-TAC-06',99,'fonctionnel',20,'','1112-6','2022-10-12 12:05:55','2023',5,1,'566','qrcode/material_id_520.png');
INSERT INTO Material VALUES(521,'TIM-TAC-07',99,'fonctionnel',20,'','1393','2022-10-12 12:05:55','2023',1,1,'437A','qrcode/material_id_521.png');
INSERT INTO Material VALUES(522,'TIM-TAC-08',99,'fonctionnel',20,'','684','2022-10-12 12:05:55','2023',5,1,'437A','qrcode/material_id_522.png');
INSERT INTO Material VALUES(523,'TIM-TAC-09',99,'fonctionnel',20,'','823','2022-10-12 12:05:55','2023',5,1,'437A','qrcode/material_id_523.png');
INSERT INTO Material VALUES(524,'TIM-TAC-10',99,'fonctionnel',23,'','67','2022-10-12 12:05:55','2023',5,1,'7117','qrcode/material_id_524.png');
INSERT INTO Material VALUES(525,'TIM-TAC-11',99,'fonctionnel',23,'6','22','2022-10-12 12:05:55','2023',5,1,'7117','qrcode/material_id_525.png');
INSERT INTO Material VALUES(526,'TIM-TAC-12',99,'fonctionnel',23,'','34','2022-10-12 12:05:55','2023',5,1,'7117','qrcode/material_id_526.png');
INSERT INTO Material VALUES(527,'TIM-TAC-13',100,'fonctionnel',20,'BEDO?','7346726','2022-10-12 12:05:55','2023',2,1,'567','qrcode/material_id_527.png');
INSERT INTO Material VALUES(528,'TIM-TAC-14',100,'défectueux',20,'','IR0046-10','2022-10-12 12:05:55','2023',2,2,'567','qrcode/material_id_528.png');
INSERT INTO Material VALUES(529,'TIM-TAC-15',100,'fonctionnel',20,'','672-11','2022-10-12 12:05:55','2023',5,1,'567','qrcode/material_id_529.png');
INSERT INTO Material VALUES(530,'TIM-TAC-16',100,'fonctionnel',20,'','IR0293-11','2022-10-12 12:05:55','',5,NULL,'567','qrcode/material_id_530.png');
INSERT INTO Material VALUES(531,'TIM-TAC-17',100,'fonctionnel',20,'','1087-11','2022-10-12 12:05:55','2023',5,1,'567','qrcode/material_id_531.png');
INSERT INTO Material VALUES(532,'TRAN-01',103,'fonctionnel',13,'','100','2022-10-12 12:05:55','2023',5,1,'4291','qrcode/material_id_532.png');
INSERT INTO Material VALUES(533,'TRAN-02',103,'fonctionnel',13,'','101','2022-10-12 12:05:55','2023',5,1,'4291','qrcode/material_id_533.png');
INSERT INTO Material VALUES(534,'TRAN-03',103,'fonctionnel',13,'','102','2022-10-12 12:05:55','2023',5,1,'4291','qrcode/material_id_534.png');
INSERT INTO Material VALUES(535,'TRAN-04',103,'fonctionnel',13,'','103','2022-10-12 12:05:55','2023',5,1,'4291','qrcode/material_id_535.png');
INSERT INTO Material VALUES(536,'TRAN-05',103,'fonctionnel',13,'','104','2022-10-12 12:05:55','2023',5,1,'4291','qrcode/material_id_536.png');
INSERT INTO Material VALUES(537,'OSC-16',19,'inconnu',28,NULL,NULL,'2023-11-06 14:41:09.462414',NULL,NULL,1,NULL,'qrcode/material_id_537.png');
INSERT INTO Material VALUES(538,'OSC-17',19,'inconnu',28,NULL,NULL,'2023-11-06 14:41:24.890079',NULL,NULL,1,NULL,'qrcode/material_id_538.png');
INSERT INTO Material VALUES(539,'OSC-18',19,'inconnu',28,NULL,NULL,'2023-11-06 14:41:41.548986',NULL,NULL,1,NULL,'qrcode/material_id_539.png');
INSERT INTO Material VALUES(540,'OSC-19',19,'inconnu',28,NULL,NULL,'2023-11-06 14:41:58.076093',NULL,NULL,1,NULL,'qrcode/material_id_540.png');
INSERT INTO Material VALUES(541,'OSC-20',19,'inconnu',28,NULL,NULL,'2023-11-06 14:42:14.571795',NULL,NULL,1,NULL,'qrcode/material_id_541.png');
INSERT INTO Material VALUES(542,'OSC-21',19,'inconnu',28,NULL,NULL,'2023-11-06 14:42:32.205350',NULL,NULL,1,NULL,'qrcode/material_id_542.png');
INSERT INTO Material VALUES(543,'OSC-22',19,'inconnu',28,NULL,NULL,'2023-11-06 14:42:49.826840',NULL,NULL,1,NULL,'qrcode/material_id_543.png');
INSERT INTO Material VALUES(544,'DIV-03',23,'inconnu',19,NULL,NULL,'2023-11-08 15:07:49.372233',NULL,NULL,1,NULL,'qrcode/material_id_544.png');
INSERT INTO Material VALUES(545,'DIV-04',23,'inconnu',19,NULL,NULL,'2023-11-08 15:08:01.197184',NULL,NULL,1,NULL,'qrcode/material_id_545.png');
INSERT INTO Material VALUES(546,'DIV-05',23,'inconnu',19,NULL,NULL,'2023-11-08 15:08:10.516733',NULL,NULL,1,NULL,'qrcode/material_id_546.png');
INSERT INTO Material VALUES(547,'DIV-06',23,'inconnu',19,NULL,NULL,'2023-11-08 15:08:22.389477',NULL,NULL,1,NULL,'qrcode/material_id_547.png');
INSERT INTO Material VALUES(548,'DIV-07',23,'inconnu',19,NULL,NULL,'2023-11-08 15:08:59.548960',NULL,NULL,1,NULL,'qrcode/material_id_548.png');
INSERT INTO Material VALUES(549,'DIV-08',23,'inconnu',19,NULL,NULL,'2023-11-08 15:10:40.303858',NULL,NULL,1,NULL,'qrcode/material_id_549.png');
INSERT INTO Material VALUES(550,'DIV-09',23,'inconnu',19,NULL,NULL,'2023-11-08 15:10:57.174988',NULL,NULL,1,NULL,'qrcode/material_id_550.png');
INSERT INTO Material VALUES(551,'DIV-10',23,'inconnu',19,NULL,NULL,'2023-11-08 15:11:25.383840',NULL,NULL,1,NULL,'qrcode/material_id_551.png');
INSERT INTO Material VALUES(552,'DIV-11',23,'inconnu',19,NULL,NULL,'2023-11-08 15:11:38.788071',NULL,NULL,1,NULL,'qrcode/material_id_552.png');
INSERT INTO Material VALUES(553,'DIV-12',23,'inconnu',19,NULL,NULL,'2023-11-08 15:11:58.515560',NULL,NULL,1,NULL,'qrcode/material_id_553.png');
INSERT INTO Material VALUES(554,'DIV-13',23,'inconnu',19,NULL,NULL,'2023-11-08 15:12:43.710465',NULL,NULL,1,NULL,'qrcode/material_id_554.png');
INSERT INTO Material VALUES(555,'DIV-14',23,'inconnu',19,NULL,NULL,'2023-11-08 15:12:55.759035',NULL,NULL,1,NULL,'qrcode/material_id_555.png');
INSERT INTO Material VALUES(556,'DIV-15',23,'inconnu',19,NULL,NULL,'2023-11-08 15:13:14.172167',NULL,NULL,1,NULL,NULL);
INSERT INTO Material VALUES(557,'DIV-16',23,'inconnu',19,NULL,NULL,'2023-11-08 15:14:32.191452',NULL,NULL,1,NULL,'qrcode/material_id_557.png');
INSERT INTO Material VALUES(558,'DIV-17',23,'inconnu',19,NULL,NULL,'2023-11-08 15:14:49.699326',NULL,NULL,1,NULL,'qrcode/material_id_558.png');
INSERT INTO Material VALUES(559,'DIV-18',23,'inconnu',19,NULL,NULL,'2023-11-08 15:15:00.774039',NULL,NULL,1,NULL,'qrcode/material_id_559.png');
INSERT INTO Material VALUES(560,'DIV-19',23,'inconnu',19,NULL,NULL,'2023-11-08 15:15:15.047081',NULL,NULL,1,NULL,'qrcode/material_id_560.png');
INSERT INTO Material VALUES(561,'DIV-20',23,'inconnu',19,NULL,NULL,'2023-11-08 15:15:33.253901',NULL,NULL,1,NULL,'qrcode/material_id_561.png');
INSERT INTO Material VALUES(562,'DIV-21',23,'inconnu',19,NULL,NULL,'2023-11-08 15:16:24.190496',NULL,NULL,1,NULL,'qrcode/material_id_562.png');
INSERT INTO Material VALUES(563,'DIV-22',23,'inconnu',19,NULL,NULL,'2023-11-08 15:17:18.924602',NULL,NULL,1,NULL,'qrcode/material_id_563.png');
INSERT INTO Material VALUES(564,'DIV-23',23,'inconnu',19,NULL,NULL,'2023-11-08 15:17:34.101698',NULL,NULL,1,NULL,'qrcode/material_id_564.png');
INSERT INTO Material VALUES(565,'DIV-24',23,'inconnu',19,NULL,NULL,'2023-11-08 15:18:29.766009',NULL,NULL,1,NULL,'qrcode/material_id_565.png');
INSERT INTO Material VALUES(566,'DIV-25',23,'inconnu',19,NULL,NULL,'2023-11-08 15:19:28.308535',NULL,NULL,1,NULL,'qrcode/material_id_566.png');
INSERT INTO Material VALUES(567,'DIV-26',23,'inconnu',19,NULL,NULL,'2023-11-08 15:23:34.791142',NULL,NULL,1,NULL,'qrcode/material_id_567.png');
INSERT INTO Material VALUES(568,'DIV-27',23,'inconnu',19,NULL,NULL,'2023-11-08 15:23:56.095984',NULL,NULL,1,NULL,'qrcode/material_id_568.png');
INSERT INTO Material VALUES(569,'DIV-28',23,'inconnu',19,NULL,NULL,'2023-11-08 15:24:12.357662',NULL,NULL,1,NULL,'qrcode/material_id_569.png');
INSERT INTO Material VALUES(570,'DIV-29',23,'inconnu',19,NULL,NULL,'2023-11-08 15:24:22.326230',NULL,NULL,1,NULL,'qrcode/material_id_570.png');
INSERT INTO Material VALUES(571,'DIV-30',23,'inconnu',19,NULL,NULL,'2023-11-08 15:24:32.311885',NULL,NULL,1,NULL,'qrcode/material_id_571.png');
INSERT INTO Material VALUES(572,'DIV-31',23,'inconnu',19,NULL,NULL,'2023-11-08 15:24:42.326082',NULL,NULL,1,NULL,'qrcode/material_id_572.png');
INSERT INTO Material VALUES(573,'DIV-32',23,'inconnu',19,NULL,NULL,'2023-11-08 15:25:11.902004',NULL,NULL,1,NULL,'qrcode/material_id_573.png');
INSERT INTO Material VALUES(574,'DIV-33',23,'inconnu',19,NULL,NULL,'2023-11-08 15:25:20.744978',NULL,NULL,1,NULL,'qrcode/material_id_574.png');
INSERT INTO Material VALUES(575,'DIV-34',23,'inconnu',19,NULL,NULL,'2023-11-08 15:25:34.173781',NULL,NULL,1,NULL,'qrcode/material_id_575.png');
INSERT INTO Material VALUES(576,'DIV-35',23,'inconnu',19,NULL,NULL,'2023-11-08 15:25:43.760431',NULL,NULL,1,NULL,'qrcode/material_id_576.png');
INSERT INTO Material VALUES(577,'DIV-36',23,'inconnu',19,NULL,NULL,'2023-11-08 15:26:00.877702',NULL,NULL,1,NULL,'qrcode/material_id_577.png');
INSERT INTO Material VALUES(578,'DIV-37',23,'inconnu',19,NULL,NULL,'2023-11-08 15:26:13.589756',NULL,NULL,1,NULL,'qrcode/material_id_578.png');
INSERT INTO Material VALUES(579,'DIV-38',23,'inconnu',19,NULL,NULL,'2023-11-08 15:26:25.029329',NULL,NULL,1,NULL,'qrcode/material_id_579.png');
INSERT INTO Material VALUES(580,'DIV-39',23,'inconnu',19,NULL,NULL,'2023-11-08 15:26:32.599524',NULL,NULL,1,NULL,'qrcode/material_id_580.png');
INSERT INTO Material VALUES(581,'DIV-40',23,'inconnu',19,NULL,NULL,'2023-11-08 15:26:47.717881',NULL,NULL,1,NULL,'qrcode/material_id_581.png');
INSERT INTO Material VALUES(582,'DIV-41',23,'inconnu',19,NULL,NULL,'2023-11-08 15:26:59.424761',NULL,NULL,1,NULL,'qrcode/material_id_582.png');
INSERT INTO Material VALUES(583,'DIV-42',23,'inconnu',19,NULL,NULL,'2023-11-08 15:29:50.197607',NULL,NULL,1,NULL,'qrcode/material_id_583.png');
INSERT INTO Material VALUES(584,'DIV-43',23,'inconnu',19,NULL,NULL,'2023-11-08 15:29:58.054898',NULL,NULL,1,NULL,'qrcode/material_id_584.png');
INSERT INTO Material VALUES(585,'DIV-44',23,'inconnu',19,NULL,NULL,'2023-11-08 15:30:09.794534',NULL,NULL,1,NULL,'qrcode/material_id_585.png');
INSERT INTO Material VALUES(586,'DIV-45',23,'inconnu',19,NULL,NULL,'2023-11-08 15:30:21.626329',NULL,NULL,1,NULL,'qrcode/material_id_586.png');
INSERT INTO Material VALUES(587,'DIV-46',23,'inconnu',19,NULL,NULL,'2023-11-08 15:30:32.397886',NULL,NULL,1,NULL,'qrcode/material_id_587.png');
INSERT INTO Material VALUES(588,'DIV-47',23,'inconnu',19,NULL,NULL,'2023-11-08 15:30:45.810530',NULL,NULL,1,NULL,'qrcode/material_id_588.png');
INSERT INTO Material VALUES(589,'DIV-48',23,'inconnu',19,NULL,NULL,'2023-11-08 15:30:57.655535',NULL,NULL,1,NULL,'qrcode/material_id_589.png');
INSERT INTO Material VALUES(590,'DIV-49',23,'inconnu',19,NULL,NULL,'2023-11-08 15:31:11.193439',NULL,NULL,1,NULL,'qrcode/material_id_590.png');
INSERT INTO Material VALUES(591,'DIV-50',23,'inconnu',19,NULL,NULL,'2023-11-08 15:31:24.625576',NULL,NULL,1,NULL,'qrcode/material_id_591.png');
INSERT INTO Material VALUES(592,NULL,23,'inconnu',19,NULL,NULL,'2023-11-09 08:37:52.108157',NULL,NULL,1,NULL,NULL);
INSERT INTO Material VALUES(593,NULL,23,'inconnu',19,NULL,NULL,'2023-11-09 08:39:10.875573',NULL,NULL,1,NULL,NULL);

-- Stored
CREATE TABLE Stored (
  id_material INT       NOT NULL
, id_place    INT       NOT NULL
, booked_on   DATE      NOT NULL
, who         TEXT
, why         TEXT
, CONSTRAINT pk_stored PRIMARY KEY (id_place, id_material, booked_on)
, CONSTRAINT fk_stored_material 
    FOREIGN KEY (id_material) 
    REFERENCES material(id)
, CONSTRAINT fk_stored_place 
    FOREIGN KEY (id_place) 
    REFERENCES place(id)
);

-- Repair
CREATE TABLE IF NOT EXISTS Repair (
	id	INTEGER,
	id_material	INT NOT NULL,
	added	DATE NOT NULL DEFAULT '2022-01-01',
	repaired	DATE,
	status	TEXT NOT NULL DEFAULT '',
	CONSTRAINT fk_repair_material FOREIGN KEY(id_material) REFERENCES material(id),
	CONSTRAINT ck_repair_dates CHECK(added<repaired),
	CONSTRAINT ck_repair_status CHECK(status IN ('','en panne','en réparation','réparé')),
	CONSTRAINT pk_repair PRIMARY KEY(id)
);

-- Comment
CREATE TABLE IF NOT EXISTS Comment (
	id	SERIAL NOT NULL,
	id_material	INT NOT NULL,
	comment_txt	TEXT NOT NULL,
	ens_name	TEXT,
	ens_mail	TEXT,
	status	TEXT NOT NULL DEFAULT '',
	added_on	DATE NOT NULL DEFAULT '2022-01-01',
	CONSTRAINT fk_comment_material FOREIGN KEY(id_material) REFERENCES material(id),
	CONSTRAINT ck_comment_status CHECK(status IN ('en attente','validé','archivé')),
	CONSTRAINT pk_comment PRIMARY KEY(id)
);
INSERT INTO Comment VALUES(1,13,'Fusible à changer','TH',NULL,'validé','2023-02-01 14:20:58.000000');
INSERT INTO Comment VALUES(2,7,'Fusible à changer',NULL,NULL,'validé','2023-02-01 14:21:40.000000');
INSERT INTO Comment VALUES(3,280,'peut-etre inventaire doublon',NULL,NULL,'validé','2023-02-06 13:09:13.863697');
INSERT INTO Comment VALUES(4,485,'Upper level ne fonctionne pas du tout, poil au cou','Xavier Garrido',NULL,'validé','2023-03-31 16:16:34.000000');
INSERT INTO Comment VALUES(5,28,'Jeté ','matea',NULL,'validé','2025-03-12 05:02:04.923070');
INSERT INTO Comment VALUES(6,362,'Jeté ','matea',NULL,'validé','2025-03-12 05:02:30.009460');
INSERT INTO Comment VALUES(7,312,'Jeté ','matea',NULL,'validé','2025-03-12 05:02:48.488006');
INSERT INTO Comment VALUES(8,349,'Jeté ','matea',NULL,'validé','2025-03-12 05:03:22.231681');
INSERT INTO Comment VALUES(9,344,'Jeté ','matea',NULL,'validé','2025-03-12 05:03:38.117566');
INSERT INTO Comment VALUES(10,364,'Jeté ','matea',NULL,'validé','2025-03-12 05:04:07.010024');
INSERT INTO Comment VALUES(11,114,'Jeté ','matea',NULL,'validé','2025-03-12 05:04:22.404892');
INSERT INTO Comment VALUES(12,204,'Jeté ','matea',NULL,'validé','2025-03-12 05:04:59.267575');
INSERT INTO Comment VALUES(13,206,'Jeté ','matea',NULL,'validé','2025-03-12 05:05:17.849922');
INSERT INTO Comment VALUES(14,363,'Jeté ','matea',NULL,'validé','2025-03-12 05:05:32.686814');
INSERT INTO Comment VALUES(15,203,'Jeté ','matea',NULL,'validé','2025-03-12 05:05:46.288612');
INSERT INTO Comment VALUES(16,205,'Jeté ','matea',NULL,'validé','2025-03-12 05:06:16.722889');
INSERT INTO Comment VALUES(17,316,'Jeté ','matea',NULL,'validé','2025-03-12 05:06:37.845953');
INSERT INTO Comment VALUES(18,115,'Jeté ','matea',NULL,'validé','2025-03-12 05:06:56.302086');
INSERT INTO Comment VALUES(19,100,'de la fumé est sortie du module ',NULL,NULL,'validé','2025-12-03 09:24:27.353318');

-- Reservation
CREATE TABLE IF NOT EXISTS Reservation (
	id	SERIAL NOT NULL UNIQUE,
	start_date	TIMESTAMP NOT NULL,
	end_date	TIMESTAMP NOT NULL,
	formation	INTEGER NOT NULL,
	responsable	VARCHAR(30), am BOOLEAN, pm BOOLEAN,
	PRIMARY KEY(id)
);
INSERT INTO Reservation VALUES(26,'2024-11-20','2024-11-20',5,'I. Matea',true,true);
INSERT INTO Reservation VALUES(33,'2024-11-27','2024-11-27',5,'I. Matea',true,true);
INSERT INTO Reservation VALUES(40,'2024-12-04','2024-12-04',5,'I. Matea',true,true);
INSERT INTO Reservation VALUES(47,'2024-12-11','2024-12-11',5,'I. Matea',true,true);
INSERT INTO Reservation VALUES(54,'2024-12-18','2024-12-18',5,'I. Matea',true,true);
INSERT INTO Reservation VALUES(55,'2024-11-13','2024-11-13',5,'I. Matea',true,true);
INSERT INTO Reservation VALUES(56,'2025-02-14','2025-02-14',6,'Ma',true,true);
INSERT INTO Reservation VALUES(57,'2025-02-15','2025-02-15',6,'Ma',true,true);
INSERT INTO Reservation VALUES(58,'2025-02-16','2025-02-16',6,'Ma',true,true);
INSERT INTO Reservation VALUES(59,'2025-02-17','2025-02-17',6,'Ma',true,true);
INSERT INTO Reservation VALUES(60,'2025-02-18','2025-02-18',6,'Ma',true,true);
INSERT INTO Reservation VALUES(61,'2025-02-19','2025-02-19',6,'Ma',true,true);
INSERT INTO Reservation VALUES(62,'2025-02-13','2025-02-13',6,'Ma',true,true);
INSERT INTO Reservation VALUES(63,'2024-09-03','2024-09-03',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(64,'2024-09-04','2024-09-04',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(65,'2024-09-05','2024-09-05',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(66,'2024-09-06','2024-09-06',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(67,'2024-09-07','2024-09-07',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(68,'2024-09-08','2024-09-08',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(69,'2024-09-09','2024-09-09',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(70,'2024-09-10','2024-09-10',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(71,'2024-09-11','2024-09-11',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(72,'2024-09-12','2024-09-12',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(73,'2024-09-13','2024-09-13',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(74,'2024-09-14','2024-09-14',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(75,'2024-09-15','2024-09-15',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(76,'2024-09-16','2024-09-16',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(77,'2024-09-17','2024-09-17',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(78,'2024-09-18','2024-09-18',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(79,'2024-09-19','2024-09-19',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(80,'2024-09-20','2024-09-20',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(81,'2024-09-21','2024-09-21',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(82,'2024-09-22','2024-09-22',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(83,'2024-09-23','2024-09-23',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(84,'2024-09-24','2024-09-24',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(85,'2024-09-25','2024-09-25',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(86,'2024-09-26','2024-09-26',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(87,'2024-09-27','2024-09-27',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(88,'2024-09-28','2024-09-28',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(89,'2024-09-29','2024-09-29',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(90,'2024-09-30','2024-09-30',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(91,'2024-09-02','2024-09-02',3,'I. Matea',true,true);
INSERT INTO Reservation VALUES(92,'2024-10-09','2024-10-09',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(93,'2024-10-08','2024-10-08',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(94,'2024-10-16','2024-10-16',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(95,'2024-10-15','2024-10-15',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(96,'2024-10-23','2024-10-23',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(97,'2024-10-22','2024-10-22',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(119,'2025-03-28','2025-03-28',4,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(120,'2025-03-27','2025-03-27',4,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(121,'2025-04-01','2025-04-01',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(122,'2025-04-02','2025-04-02',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(123,'2025-04-03','2025-04-03',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(124,'2025-04-04','2025-04-04',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(125,'2025-04-05','2025-04-05',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(126,'2025-04-06','2025-04-06',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(127,'2025-04-07','2025-04-07',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(128,'2025-03-31','2025-03-31',4,'Matthieu lebois',true,true);
INSERT INTO Reservation VALUES(129,'2025-04-01','2025-04-01',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(130,'2025-04-02','2025-04-02',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(131,'2025-04-03','2025-04-03',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(132,'2025-04-04','2025-04-04',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(133,'2025-04-05','2025-04-05',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(134,'2025-04-06','2025-04-06',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(135,'2025-04-07','2025-04-07',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(136,'2025-04-08','2025-04-08',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(137,'2025-04-09','2025-04-09',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(138,'2025-04-10','2025-04-10',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(139,'2025-04-11','2025-04-11',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(140,'2025-04-12','2025-04-12',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(141,'2025-04-13','2025-04-13',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(142,'2025-04-14','2025-04-14',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(143,'2025-04-15','2025-04-15',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(144,'2025-04-16','2025-04-16',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(145,'2025-04-17','2025-04-17',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(146,'2025-04-18','2025-04-18',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(147,'2025-03-31','2025-03-31',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(148,'2025-04-29','2025-04-29',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(149,'2025-04-30','2025-04-30',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(150,'2025-04-28','2025-04-28',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(151,'2025-05-06','2025-05-06',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(152,'2025-05-07','2025-05-07',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(153,'2025-05-05','2025-05-05',2,'Carole GAULARD',true,true);
INSERT INTO Reservation VALUES(203,'2024-12-14','2024-12-14',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(204,'2024-12-15','2024-12-15',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(205,'2024-12-16','2024-12-16',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(206,'2024-12-17','2024-12-17',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(207,'2024-12-18','2024-12-18',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(208,'2024-12-19','2024-12-19',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(209,'2024-12-20','2024-12-20',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(210,'2024-12-13','2024-12-13',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(215,'2024-12-13','2024-12-13',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(216,'2024-12-20','2024-12-20',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(217,'2024-12-19','2024-12-19',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(218,'2024-12-14','2024-12-14',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(219,'2024-12-15','2024-12-15',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(220,'2024-12-16','2024-12-16',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(221,'2024-12-17','2024-12-17',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(222,'2024-12-13','2024-12-13',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(223,'2025-03-12','2025-03-12',8,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(224,'2025-03-13','2025-03-13',8,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(225,'2025-03-11','2025-03-11',8,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(226,'2025-03-19','2025-03-19',8,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(227,'2025-03-20','2025-03-20',8,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(228,'2025-03-18','2025-03-18',8,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(229,'2024-11-05','2024-11-05',9,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(232,'2025-03-25','2025-03-25',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(233,'2025-03-24','2025-03-24',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(245,'2025-04-09','2025-04-09',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(246,'2025-04-10','2025-04-10',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(247,'2025-04-11','2025-04-11',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(248,'2025-04-12','2025-04-12',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(249,'2025-04-13','2025-04-13',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(250,'2025-04-14','2025-04-14',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(251,'2025-04-15','2025-04-15',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(252,'2025-04-16','2025-04-16',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(253,'2025-04-17','2025-04-17',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(254,'2025-04-18','2025-04-18',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(255,'2025-04-08','2025-04-08',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(256,'2025-04-22','2025-04-22',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(257,'2025-04-23','2025-04-23',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(258,'2025-04-24','2025-04-24',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(259,'2025-04-25','2025-04-25',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(260,'2025-04-21','2025-04-21',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(261,'2025-06-04','2025-06-04',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(262,'2025-06-05','2025-06-05',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(263,'2025-06-06','2025-06-06',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(264,'2025-06-07','2025-06-07',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(265,'2025-06-08','2025-06-08',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(266,'2025-06-09','2025-06-09',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(267,'2025-06-10','2025-06-10',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(268,'2025-06-11','2025-06-11',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(269,'2025-06-12','2025-06-12',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(270,'2025-06-13','2025-06-13',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(271,'2025-06-14','2025-06-14',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(272,'2025-06-15','2025-06-15',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(273,'2025-06-16','2025-06-16',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(274,'2025-06-17','2025-06-17',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(275,'2025-06-18','2025-06-18',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(276,'2025-06-19','2025-06-19',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(277,'2025-06-20','2025-06-20',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(278,'2025-06-21','2025-06-21',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(279,'2025-06-22','2025-06-22',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(280,'2025-06-23','2025-06-23',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(281,'2025-06-24','2025-06-24',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(282,'2025-06-25','2025-06-25',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(283,'2025-06-26','2025-06-26',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(284,'2025-06-27','2025-06-27',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(285,'2025-06-28','2025-06-28',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(286,'2025-06-29','2025-06-29',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(287,'2025-06-30','2025-06-30',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(288,'2025-07-01','2025-07-01',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(289,'2025-06-03','2025-06-03',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(290,'2025-07-03','2025-07-03',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(291,'2025-07-04','2025-07-04',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(292,'2025-07-02','2025-07-02',9,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(293,'2025-10-08','2025-10-08',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(294,'2025-10-07','2025-10-07',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(295,'2025-10-15','2025-10-15',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(296,'2025-10-14','2025-10-14',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(297,'2025-10-22','2025-10-22',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(298,'2025-10-21','2025-10-21',7,'Thibaut Houdy',true,true);
INSERT INTO Reservation VALUES(299,'2025-09-03','2025-09-03',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(300,'2025-09-04','2025-09-04',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(301,'2025-09-05','2025-09-05',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(302,'2025-09-06','2025-09-06',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(303,'2025-09-07','2025-09-07',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(304,'2025-09-08','2025-09-08',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(305,'2025-09-09','2025-09-09',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(306,'2025-09-10','2025-09-10',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(307,'2025-09-11','2025-09-11',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(308,'2025-09-12','2025-09-12',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(309,'2025-09-13','2025-09-13',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(310,'2025-09-14','2025-09-14',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(311,'2025-09-15','2025-09-15',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(312,'2025-09-16','2025-09-16',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(313,'2025-09-17','2025-09-17',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(314,'2025-09-18','2025-09-18',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(315,'2025-09-19','2025-09-19',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(316,'2025-09-20','2025-09-20',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(317,'2025-09-21','2025-09-21',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(318,'2025-09-22','2025-09-22',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(319,'2025-09-23','2025-09-23',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(320,'2025-09-24','2025-09-24',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(321,'2025-09-25','2025-09-25',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(322,'2025-09-26','2025-09-26',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(323,'2025-09-02','2025-09-02',3,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(324,'2026-02-17','2026-02-17',6,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(325,'2026-02-18','2026-02-18',6,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(326,'2026-02-19','2026-02-19',6,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(327,'2026-02-20','2026-02-20',6,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(328,'2026-02-16','2026-02-16',6,'Matthieu Lebois',true,true);
INSERT INTO Reservation VALUES(335,'2026-02-17','2026-02-17',9,'Formation radioprotection MNE1',true,true);
INSERT INTO Reservation VALUES(336,'2026-02-10','2026-02-10',9,'Formation radioprotection MNE1',true,true);
INSERT INTO Reservation VALUES(371,'2025-12-17','2025-12-17',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(373,'2025-12-13','2025-12-13',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(374,'2025-12-14','2025-12-14',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(375,'2025-12-15','2025-12-15',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(376,'2025-12-16','2025-12-16',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(377,'2025-12-17','2025-12-17',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(378,'2025-12-18','2025-12-18',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(379,'2025-12-19','2025-12-19',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(380,'2025-12-12','2025-12-12',1,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(381,'2026-03-27','2026-03-27',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(382,'2026-03-28','2026-03-28',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(383,'2026-03-29','2026-03-29',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(384,'2026-03-30','2026-03-30',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(385,'2026-03-31','2026-03-31',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(386,'2026-04-01','2026-04-01',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(387,'2026-04-02','2026-04-02',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(388,'2026-04-03','2026-04-03',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(389,'2026-04-04','2026-04-04',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(390,'2026-04-05','2026-04-05',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(391,'2026-04-06','2026-04-06',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(392,'2026-04-07','2026-04-07',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(393,'2026-04-08','2026-04-08',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(394,'2026-04-09','2026-04-09',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(395,'2026-04-10','2026-04-10',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(396,'2026-04-11','2026-04-11',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(397,'2026-04-12','2026-04-12',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(398,'2026-04-13','2026-04-13',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(399,'2026-04-14','2026-04-14',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(400,'2026-04-15','2026-04-15',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(401,'2026-04-16','2026-04-16',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(402,'2026-04-17','2026-04-17',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(403,'2026-04-18','2026-04-18',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(404,'2026-04-19','2026-04-19',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(405,'2026-04-20','2026-04-20',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(406,'2026-04-21','2026-04-21',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(407,'2026-04-22','2026-04-22',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(408,'2026-04-23','2026-04-23',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(409,'2026-04-24','2026-04-24',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(410,'2026-04-25','2026-04-25',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(411,'2026-04-26','2026-04-26',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(412,'2026-04-27','2026-04-27',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(413,'2026-04-28','2026-04-28',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(414,'2026-04-29','2026-04-29',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(415,'2026-04-30','2026-04-30',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(416,'2026-05-01','2026-05-01',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(417,'2026-05-02','2026-05-02',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(418,'2026-05-03','2026-05-03',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(419,'2026-05-04','2026-05-04',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(420,'2026-05-05','2026-05-05',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(421,'2026-05-06','2026-05-06',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(422,'2026-05-07','2026-05-07',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(423,'2026-03-26','2026-03-26',2,'Carole Gaulard',true,true);
INSERT INTO Reservation VALUES(424,'2025-11-13','2025-11-13',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(425,'2025-11-14','2025-11-14',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(426,'2025-11-15','2025-11-15',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(427,'2025-11-16','2025-11-16',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(428,'2025-11-17','2025-11-17',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(429,'2025-11-18','2025-11-18',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(430,'2025-11-19','2025-11-19',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(431,'2025-11-20','2025-11-20',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(432,'2025-11-21','2025-11-21',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(433,'2025-11-22','2025-11-22',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(434,'2025-11-23','2025-11-23',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(435,'2025-11-24','2025-11-24',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(436,'2025-11-25','2025-11-25',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(437,'2025-11-26','2025-11-26',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(438,'2025-11-27','2025-11-27',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(439,'2025-11-28','2025-11-28',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(440,'2025-11-29','2025-11-29',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(441,'2025-11-30','2025-11-30',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(442,'2025-12-01','2025-12-01',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(443,'2025-12-02','2025-12-02',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(444,'2025-12-03','2025-12-03',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(445,'2025-12-04','2025-12-04',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(446,'2025-12-05','2025-12-05',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(447,'2025-12-06','2025-12-06',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(448,'2025-12-07','2025-12-07',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(449,'2025-12-08','2025-12-08',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(450,'2025-12-09','2025-12-09',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(451,'2025-12-10','2025-12-10',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(452,'2025-11-12','2025-11-12',5,'Iolanda Matea',true,true);
INSERT INTO Reservation VALUES(453,'2026-03-11','2026-03-11',8,'C. Gaulard M. Lebois',true,true);
INSERT INTO Reservation VALUES(454,'2026-03-12','2026-03-12',8,'C. Gaulard M. Lebois',true,true);
INSERT INTO Reservation VALUES(455,'2026-03-10','2026-03-10',8,'C. Gaulard M. Lebois',true,true);
INSERT INTO Reservation VALUES(456,'2026-03-19','2026-03-19',8,'C. Gaulard, M. Lebois',true,true);
INSERT INTO Reservation VALUES(457,'2026-03-20','2026-03-20',8,'C. Gaulard, M. Lebois',true,true);
INSERT INTO Reservation VALUES(458,'2026-03-18','2026-03-18',8,'C. Gaulard, M. Lebois',true,true);
INSERT INTO Reservation VALUES(459,'2026-05-19','2026-05-19',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(460,'2026-05-20','2026-05-20',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(461,'2026-05-21','2026-05-21',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(462,'2026-05-22','2026-05-22',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(463,'2026-05-23','2026-05-23',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(464,'2026-05-24','2026-05-24',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(465,'2026-05-25','2026-05-25',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(466,'2026-05-26','2026-05-26',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(467,'2026-05-27','2026-05-27',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(468,'2026-05-28','2026-05-28',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(469,'2026-05-29','2026-05-29',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(470,'2026-05-30','2026-05-30',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(471,'2026-05-31','2026-05-31',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(472,'2026-06-01','2026-06-01',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(473,'2026-06-02','2026-06-02',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(474,'2026-06-03','2026-06-03',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(475,'2026-06-04','2026-06-04',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(476,'2026-06-05','2026-06-05',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(477,'2026-06-06','2026-06-06',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(478,'2026-06-07','2026-06-07',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(479,'2026-06-08','2026-06-08',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(480,'2026-06-09','2026-06-09',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(481,'2026-06-10','2026-06-10',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(482,'2026-06-11','2026-06-11',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(483,'2026-06-12','2026-06-12',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(484,'2026-06-13','2026-06-13',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(485,'2026-06-14','2026-06-14',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(486,'2026-06-15','2026-06-15',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(487,'2026-06-16','2026-06-16',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(488,'2026-06-17','2026-06-17',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(489,'2026-06-18','2026-06-18',1,'Iolanda M. (for internship)',true,true);
INSERT INTO Reservation VALUES(490,'2026-05-18','2026-05-18',1,'Iolanda M. (for internship)',true,true);

-- PlacesReservations
CREATE TABLE IF NOT EXISTS PlacesReservations (
	place_id	INTEGER,
	reservation_id	INTEGER,
	id	SERIAL,
	PRIMARY KEY(id),
	CONSTRAINT fk_place_reservations FOREIGN KEY(place_id) REFERENCES place(id),
	CONSTRAINT fk_reservation_places FOREIGN KEY(reservation_id) REFERENCES reservation(id)
);
INSERT INTO PlacesReservations VALUES(7,9,13);
INSERT INTO PlacesReservations VALUES(7,10,14);
INSERT INTO PlacesReservations VALUES(5,26,27);
INSERT INTO PlacesReservations VALUES(4,26,28);
INSERT INTO PlacesReservations VALUES(5,33,41);
INSERT INTO PlacesReservations VALUES(4,33,42);
INSERT INTO PlacesReservations VALUES(5,40,55);
INSERT INTO PlacesReservations VALUES(4,40,56);
INSERT INTO PlacesReservations VALUES(5,47,69);
INSERT INTO PlacesReservations VALUES(4,47,70);
INSERT INTO PlacesReservations VALUES(5,54,83);
INSERT INTO PlacesReservations VALUES(4,54,84);
INSERT INTO PlacesReservations VALUES(5,55,85);
INSERT INTO PlacesReservations VALUES(4,55,86);
INSERT INTO PlacesReservations VALUES(5,56,87);
INSERT INTO PlacesReservations VALUES(4,56,88);
INSERT INTO PlacesReservations VALUES(6,56,89);
INSERT INTO PlacesReservations VALUES(5,57,90);
INSERT INTO PlacesReservations VALUES(4,57,91);
INSERT INTO PlacesReservations VALUES(6,57,92);
INSERT INTO PlacesReservations VALUES(5,58,93);
INSERT INTO PlacesReservations VALUES(4,58,94);
INSERT INTO PlacesReservations VALUES(6,58,95);
INSERT INTO PlacesReservations VALUES(5,59,96);
INSERT INTO PlacesReservations VALUES(4,59,97);
INSERT INTO PlacesReservations VALUES(6,59,98);
INSERT INTO PlacesReservations VALUES(5,60,99);
INSERT INTO PlacesReservations VALUES(4,60,100);
INSERT INTO PlacesReservations VALUES(6,60,101);
INSERT INTO PlacesReservations VALUES(5,61,102);
INSERT INTO PlacesReservations VALUES(4,61,103);
INSERT INTO PlacesReservations VALUES(6,61,104);
INSERT INTO PlacesReservations VALUES(5,62,105);
INSERT INTO PlacesReservations VALUES(4,62,106);
INSERT INTO PlacesReservations VALUES(6,62,107);
INSERT INTO PlacesReservations VALUES(7,63,108);
INSERT INTO PlacesReservations VALUES(5,63,109);
INSERT INTO PlacesReservations VALUES(6,63,110);
INSERT INTO PlacesReservations VALUES(4,63,111);
INSERT INTO PlacesReservations VALUES(7,64,112);
INSERT INTO PlacesReservations VALUES(5,64,113);
INSERT INTO PlacesReservations VALUES(6,64,114);
INSERT INTO PlacesReservations VALUES(4,64,115);
INSERT INTO PlacesReservations VALUES(7,65,116);
INSERT INTO PlacesReservations VALUES(5,65,117);
INSERT INTO PlacesReservations VALUES(6,65,118);
INSERT INTO PlacesReservations VALUES(4,65,119);
INSERT INTO PlacesReservations VALUES(7,66,120);
INSERT INTO PlacesReservations VALUES(5,66,121);
INSERT INTO PlacesReservations VALUES(6,66,122);
INSERT INTO PlacesReservations VALUES(4,66,123);
INSERT INTO PlacesReservations VALUES(7,67,124);
INSERT INTO PlacesReservations VALUES(5,67,125);
INSERT INTO PlacesReservations VALUES(6,67,126);
INSERT INTO PlacesReservations VALUES(4,67,127);
INSERT INTO PlacesReservations VALUES(7,68,128);
INSERT INTO PlacesReservations VALUES(5,68,129);
INSERT INTO PlacesReservations VALUES(6,68,130);
INSERT INTO PlacesReservations VALUES(4,68,131);
INSERT INTO PlacesReservations VALUES(7,69,132);
INSERT INTO PlacesReservations VALUES(5,69,133);
INSERT INTO PlacesReservations VALUES(6,69,134);
INSERT INTO PlacesReservations VALUES(4,69,135);
INSERT INTO PlacesReservations VALUES(7,70,136);
INSERT INTO PlacesReservations VALUES(5,70,137);
INSERT INTO PlacesReservations VALUES(6,70,138);
INSERT INTO PlacesReservations VALUES(4,70,139);
INSERT INTO PlacesReservations VALUES(7,71,140);
INSERT INTO PlacesReservations VALUES(5,71,141);
INSERT INTO PlacesReservations VALUES(6,71,142);
INSERT INTO PlacesReservations VALUES(4,71,143);
INSERT INTO PlacesReservations VALUES(7,72,144);
INSERT INTO PlacesReservations VALUES(5,72,145);
INSERT INTO PlacesReservations VALUES(6,72,146);
INSERT INTO PlacesReservations VALUES(4,72,147);
INSERT INTO PlacesReservations VALUES(7,73,148);
INSERT INTO PlacesReservations VALUES(5,73,149);
INSERT INTO PlacesReservations VALUES(6,73,150);
INSERT INTO PlacesReservations VALUES(4,73,151);
INSERT INTO PlacesReservations VALUES(7,74,152);
INSERT INTO PlacesReservations VALUES(5,74,153);
INSERT INTO PlacesReservations VALUES(6,74,154);
INSERT INTO PlacesReservations VALUES(4,74,155);
INSERT INTO PlacesReservations VALUES(7,75,156);
INSERT INTO PlacesReservations VALUES(5,75,157);
INSERT INTO PlacesReservations VALUES(6,75,158);
INSERT INTO PlacesReservations VALUES(4,75,159);
INSERT INTO PlacesReservations VALUES(7,76,160);
INSERT INTO PlacesReservations VALUES(5,76,161);
INSERT INTO PlacesReservations VALUES(6,76,162);
INSERT INTO PlacesReservations VALUES(4,76,163);
INSERT INTO PlacesReservations VALUES(7,77,164);
INSERT INTO PlacesReservations VALUES(5,77,165);
INSERT INTO PlacesReservations VALUES(6,77,166);
INSERT INTO PlacesReservations VALUES(4,77,167);
INSERT INTO PlacesReservations VALUES(7,78,168);
INSERT INTO PlacesReservations VALUES(5,78,169);
INSERT INTO PlacesReservations VALUES(6,78,170);
INSERT INTO PlacesReservations VALUES(4,78,171);
INSERT INTO PlacesReservations VALUES(7,79,172);
INSERT INTO PlacesReservations VALUES(5,79,173);
INSERT INTO PlacesReservations VALUES(6,79,174);
INSERT INTO PlacesReservations VALUES(4,79,175);
INSERT INTO PlacesReservations VALUES(7,80,176);
INSERT INTO PlacesReservations VALUES(5,80,177);
INSERT INTO PlacesReservations VALUES(6,80,178);
INSERT INTO PlacesReservations VALUES(4,80,179);
INSERT INTO PlacesReservations VALUES(7,81,180);
INSERT INTO PlacesReservations VALUES(5,81,181);
INSERT INTO PlacesReservations VALUES(6,81,182);
INSERT INTO PlacesReservations VALUES(4,81,183);
INSERT INTO PlacesReservations VALUES(7,82,184);
INSERT INTO PlacesReservations VALUES(5,82,185);
INSERT INTO PlacesReservations VALUES(6,82,186);
INSERT INTO PlacesReservations VALUES(4,82,187);
INSERT INTO PlacesReservations VALUES(7,83,188);
INSERT INTO PlacesReservations VALUES(5,83,189);
INSERT INTO PlacesReservations VALUES(6,83,190);
INSERT INTO PlacesReservations VALUES(4,83,191);
INSERT INTO PlacesReservations VALUES(7,84,192);
INSERT INTO PlacesReservations VALUES(5,84,193);
INSERT INTO PlacesReservations VALUES(6,84,194);
INSERT INTO PlacesReservations VALUES(4,84,195);
INSERT INTO PlacesReservations VALUES(7,85,196);
INSERT INTO PlacesReservations VALUES(5,85,197);
INSERT INTO PlacesReservations VALUES(6,85,198);
INSERT INTO PlacesReservations VALUES(4,85,199);
INSERT INTO PlacesReservations VALUES(7,86,200);
INSERT INTO PlacesReservations VALUES(5,86,201);
INSERT INTO PlacesReservations VALUES(6,86,202);
INSERT INTO PlacesReservations VALUES(4,86,203);
INSERT INTO PlacesReservations VALUES(7,87,204);
INSERT INTO PlacesReservations VALUES(5,87,205);
INSERT INTO PlacesReservations VALUES(6,87,206);
INSERT INTO PlacesReservations VALUES(4,87,207);
INSERT INTO PlacesReservations VALUES(7,88,208);
INSERT INTO PlacesReservations VALUES(5,88,209);
INSERT INTO PlacesReservations VALUES(6,88,210);
INSERT INTO PlacesReservations VALUES(4,88,211);
INSERT INTO PlacesReservations VALUES(7,89,212);
INSERT INTO PlacesReservations VALUES(5,89,213);
INSERT INTO PlacesReservations VALUES(6,89,214);
INSERT INTO PlacesReservations VALUES(4,89,215);
INSERT INTO PlacesReservations VALUES(7,90,216);
INSERT INTO PlacesReservations VALUES(5,90,217);
INSERT INTO PlacesReservations VALUES(6,90,218);
INSERT INTO PlacesReservations VALUES(4,90,219);
INSERT INTO PlacesReservations VALUES(7,91,220);
INSERT INTO PlacesReservations VALUES(5,91,221);
INSERT INTO PlacesReservations VALUES(6,91,222);
INSERT INTO PlacesReservations VALUES(4,91,223);
INSERT INTO PlacesReservations VALUES(4,92,224);
INSERT INTO PlacesReservations VALUES(5,92,226);
INSERT INTO PlacesReservations VALUES(6,92,227);
INSERT INTO PlacesReservations VALUES(4,93,228);
INSERT INTO PlacesReservations VALUES(5,93,230);
INSERT INTO PlacesReservations VALUES(6,93,231);
INSERT INTO PlacesReservations VALUES(6,94,232);
INSERT INTO PlacesReservations VALUES(5,94,233);
INSERT INTO PlacesReservations VALUES(4,94,234);
INSERT INTO PlacesReservations VALUES(6,95,235);
INSERT INTO PlacesReservations VALUES(5,95,236);
INSERT INTO PlacesReservations VALUES(4,95,237);
INSERT INTO PlacesReservations VALUES(6,96,238);
INSERT INTO PlacesReservations VALUES(4,96,239);
INSERT INTO PlacesReservations VALUES(5,96,240);
INSERT INTO PlacesReservations VALUES(6,97,241);
INSERT INTO PlacesReservations VALUES(4,97,242);
INSERT INTO PlacesReservations VALUES(5,97,243);
INSERT INTO PlacesReservations VALUES(4,100,246);
INSERT INTO PlacesReservations VALUES(4,101,247);
INSERT INTO PlacesReservations VALUES(4,102,248);
INSERT INTO PlacesReservations VALUES(7,117,259);
INSERT INTO PlacesReservations VALUES(5,117,260);
INSERT INTO PlacesReservations VALUES(4,117,261);
INSERT INTO PlacesReservations VALUES(6,117,262);
INSERT INTO PlacesReservations VALUES(6,118,263);
INSERT INTO PlacesReservations VALUES(7,118,264);
INSERT INTO PlacesReservations VALUES(5,118,265);
INSERT INTO PlacesReservations VALUES(4,118,266);
INSERT INTO PlacesReservations VALUES(7,119,267);
INSERT INTO PlacesReservations VALUES(4,119,268);
INSERT INTO PlacesReservations VALUES(6,119,269);
INSERT INTO PlacesReservations VALUES(5,119,270);
INSERT INTO PlacesReservations VALUES(7,120,271);
INSERT INTO PlacesReservations VALUES(4,120,272);
INSERT INTO PlacesReservations VALUES(6,120,273);
INSERT INTO PlacesReservations VALUES(5,120,274);
INSERT INTO PlacesReservations VALUES(7,121,275);
INSERT INTO PlacesReservations VALUES(7,122,276);
INSERT INTO PlacesReservations VALUES(7,123,277);
INSERT INTO PlacesReservations VALUES(7,124,278);
INSERT INTO PlacesReservations VALUES(7,125,279);
INSERT INTO PlacesReservations VALUES(7,126,280);
INSERT INTO PlacesReservations VALUES(7,127,281);
INSERT INTO PlacesReservations VALUES(7,128,282);
INSERT INTO PlacesReservations VALUES(6,129,283);
INSERT INTO PlacesReservations VALUES(4,129,284);
INSERT INTO PlacesReservations VALUES(5,129,285);
INSERT INTO PlacesReservations VALUES(6,130,286);
INSERT INTO PlacesReservations VALUES(4,130,287);
INSERT INTO PlacesReservations VALUES(5,130,288);
INSERT INTO PlacesReservations VALUES(6,131,289);
INSERT INTO PlacesReservations VALUES(4,131,290);
INSERT INTO PlacesReservations VALUES(5,131,291);
INSERT INTO PlacesReservations VALUES(6,132,292);
INSERT INTO PlacesReservations VALUES(4,132,293);
INSERT INTO PlacesReservations VALUES(5,132,294);
INSERT INTO PlacesReservations VALUES(6,133,295);
INSERT INTO PlacesReservations VALUES(4,133,296);
INSERT INTO PlacesReservations VALUES(5,133,297);
INSERT INTO PlacesReservations VALUES(6,134,298);
INSERT INTO PlacesReservations VALUES(4,134,299);
INSERT INTO PlacesReservations VALUES(5,134,300);
INSERT INTO PlacesReservations VALUES(6,135,301);
INSERT INTO PlacesReservations VALUES(4,135,302);
INSERT INTO PlacesReservations VALUES(5,135,303);
INSERT INTO PlacesReservations VALUES(6,136,304);
INSERT INTO PlacesReservations VALUES(4,136,305);
INSERT INTO PlacesReservations VALUES(5,136,306);
INSERT INTO PlacesReservations VALUES(6,137,307);
INSERT INTO PlacesReservations VALUES(4,137,308);
INSERT INTO PlacesReservations VALUES(5,137,309);
INSERT INTO PlacesReservations VALUES(6,138,310);
INSERT INTO PlacesReservations VALUES(4,138,311);
INSERT INTO PlacesReservations VALUES(5,138,312);
INSERT INTO PlacesReservations VALUES(6,139,313);
INSERT INTO PlacesReservations VALUES(4,139,314);
INSERT INTO PlacesReservations VALUES(5,139,315);
INSERT INTO PlacesReservations VALUES(6,140,316);
INSERT INTO PlacesReservations VALUES(4,140,317);
INSERT INTO PlacesReservations VALUES(5,140,318);
INSERT INTO PlacesReservations VALUES(6,141,319);
INSERT INTO PlacesReservations VALUES(4,141,320);
INSERT INTO PlacesReservations VALUES(5,141,321);
INSERT INTO PlacesReservations VALUES(6,142,322);
INSERT INTO PlacesReservations VALUES(4,142,323);
INSERT INTO PlacesReservations VALUES(5,142,324);
INSERT INTO PlacesReservations VALUES(6,143,325);
INSERT INTO PlacesReservations VALUES(4,143,326);
INSERT INTO PlacesReservations VALUES(5,143,327);
INSERT INTO PlacesReservations VALUES(6,144,328);
INSERT INTO PlacesReservations VALUES(4,144,329);
INSERT INTO PlacesReservations VALUES(5,144,330);
INSERT INTO PlacesReservations VALUES(6,145,331);
INSERT INTO PlacesReservations VALUES(4,145,332);
INSERT INTO PlacesReservations VALUES(5,145,333);
INSERT INTO PlacesReservations VALUES(6,146,334);
INSERT INTO PlacesReservations VALUES(4,146,335);
INSERT INTO PlacesReservations VALUES(5,146,336);
INSERT INTO PlacesReservations VALUES(6,147,337);
INSERT INTO PlacesReservations VALUES(4,147,338);
INSERT INTO PlacesReservations VALUES(5,147,339);
INSERT INTO PlacesReservations VALUES(4,148,340);
INSERT INTO PlacesReservations VALUES(6,148,341);
INSERT INTO PlacesReservations VALUES(5,148,342);
INSERT INTO PlacesReservations VALUES(4,149,343);
INSERT INTO PlacesReservations VALUES(6,149,344);
INSERT INTO PlacesReservations VALUES(5,149,345);
INSERT INTO PlacesReservations VALUES(4,150,346);
INSERT INTO PlacesReservations VALUES(6,150,347);
INSERT INTO PlacesReservations VALUES(5,150,348);
INSERT INTO PlacesReservations VALUES(4,151,349);
INSERT INTO PlacesReservations VALUES(6,151,350);
INSERT INTO PlacesReservations VALUES(5,151,351);
INSERT INTO PlacesReservations VALUES(4,152,352);
INSERT INTO PlacesReservations VALUES(6,152,353);
INSERT INTO PlacesReservations VALUES(5,152,354);
INSERT INTO PlacesReservations VALUES(4,153,355);
INSERT INTO PlacesReservations VALUES(6,153,356);
INSERT INTO PlacesReservations VALUES(5,153,357);
INSERT INTO PlacesReservations VALUES(5,154,358);
INSERT INTO PlacesReservations VALUES(4,154,359);
INSERT INTO PlacesReservations VALUES(5,155,360);
INSERT INTO PlacesReservations VALUES(4,155,361);
INSERT INTO PlacesReservations VALUES(5,156,362);
INSERT INTO PlacesReservations VALUES(4,156,363);
INSERT INTO PlacesReservations VALUES(5,157,364);
INSERT INTO PlacesReservations VALUES(4,157,365);
INSERT INTO PlacesReservations VALUES(5,158,366);
INSERT INTO PlacesReservations VALUES(4,158,367);
INSERT INTO PlacesReservations VALUES(5,159,368);
INSERT INTO PlacesReservations VALUES(4,159,369);
INSERT INTO PlacesReservations VALUES(5,160,370);
INSERT INTO PlacesReservations VALUES(4,160,371);
INSERT INTO PlacesReservations VALUES(5,161,372);
INSERT INTO PlacesReservations VALUES(4,161,373);
INSERT INTO PlacesReservations VALUES(5,162,374);
INSERT INTO PlacesReservations VALUES(4,162,375);
INSERT INTO PlacesReservations VALUES(5,163,376);
INSERT INTO PlacesReservations VALUES(4,163,377);
INSERT INTO PlacesReservations VALUES(5,164,378);
INSERT INTO PlacesReservations VALUES(4,164,379);
INSERT INTO PlacesReservations VALUES(5,165,380);
INSERT INTO PlacesReservations VALUES(4,165,381);
INSERT INTO PlacesReservations VALUES(5,166,382);
INSERT INTO PlacesReservations VALUES(4,166,383);
INSERT INTO PlacesReservations VALUES(5,167,384);
INSERT INTO PlacesReservations VALUES(4,167,385);
INSERT INTO PlacesReservations VALUES(5,168,386);
INSERT INTO PlacesReservations VALUES(4,168,387);
INSERT INTO PlacesReservations VALUES(5,169,388);
INSERT INTO PlacesReservations VALUES(4,169,389);
INSERT INTO PlacesReservations VALUES(5,170,390);
INSERT INTO PlacesReservations VALUES(4,170,391);
INSERT INTO PlacesReservations VALUES(5,171,392);
INSERT INTO PlacesReservations VALUES(4,171,393);
INSERT INTO PlacesReservations VALUES(5,172,394);
INSERT INTO PlacesReservations VALUES(4,172,395);
INSERT INTO PlacesReservations VALUES(5,173,396);
INSERT INTO PlacesReservations VALUES(4,173,397);
INSERT INTO PlacesReservations VALUES(5,174,398);
INSERT INTO PlacesReservations VALUES(4,174,399);
INSERT INTO PlacesReservations VALUES(4,175,400);
INSERT INTO PlacesReservations VALUES(4,176,401);
INSERT INTO PlacesReservations VALUES(4,177,402);
INSERT INTO PlacesReservations VALUES(4,178,403);
INSERT INTO PlacesReservations VALUES(4,179,404);
INSERT INTO PlacesReservations VALUES(4,180,405);
INSERT INTO PlacesReservations VALUES(4,181,406);
INSERT INTO PlacesReservations VALUES(4,182,407);
INSERT INTO PlacesReservations VALUES(4,183,408);
INSERT INTO PlacesReservations VALUES(4,184,409);
INSERT INTO PlacesReservations VALUES(4,185,410);
INSERT INTO PlacesReservations VALUES(4,186,411);
INSERT INTO PlacesReservations VALUES(4,187,412);
INSERT INTO PlacesReservations VALUES(4,188,413);
INSERT INTO PlacesReservations VALUES(4,189,414);
INSERT INTO PlacesReservations VALUES(4,190,415);
INSERT INTO PlacesReservations VALUES(4,191,416);
INSERT INTO PlacesReservations VALUES(4,192,417);
INSERT INTO PlacesReservations VALUES(4,193,418);
INSERT INTO PlacesReservations VALUES(4,194,419);
INSERT INTO PlacesReservations VALUES(4,195,420);
INSERT INTO PlacesReservations VALUES(4,196,421);
INSERT INTO PlacesReservations VALUES(4,197,422);
INSERT INTO PlacesReservations VALUES(4,198,423);
INSERT INTO PlacesReservations VALUES(4,199,424);
INSERT INTO PlacesReservations VALUES(4,200,425);
INSERT INTO PlacesReservations VALUES(4,201,426);
INSERT INTO PlacesReservations VALUES(4,202,427);
INSERT INTO PlacesReservations VALUES(6,203,428);
INSERT INTO PlacesReservations VALUES(6,204,429);
INSERT INTO PlacesReservations VALUES(6,205,430);
INSERT INTO PlacesReservations VALUES(6,206,431);
INSERT INTO PlacesReservations VALUES(6,207,432);
INSERT INTO PlacesReservations VALUES(6,208,433);
INSERT INTO PlacesReservations VALUES(6,209,434);
INSERT INTO PlacesReservations VALUES(6,210,435);
INSERT INTO PlacesReservations VALUES(4,215,440);
INSERT INTO PlacesReservations VALUES(4,216,441);
INSERT INTO PlacesReservations VALUES(5,216,442);
INSERT INTO PlacesReservations VALUES(4,217,443);
INSERT INTO PlacesReservations VALUES(5,217,444);
INSERT INTO PlacesReservations VALUES(5,218,445);
INSERT INTO PlacesReservations VALUES(5,219,446);
INSERT INTO PlacesReservations VALUES(5,220,447);
INSERT INTO PlacesReservations VALUES(5,221,448);
INSERT INTO PlacesReservations VALUES(5,222,449);
INSERT INTO PlacesReservations VALUES(5,223,450);
INSERT INTO PlacesReservations VALUES(4,223,451);
INSERT INTO PlacesReservations VALUES(7,223,452);
INSERT INTO PlacesReservations VALUES(6,223,453);
INSERT INTO PlacesReservations VALUES(5,224,454);
INSERT INTO PlacesReservations VALUES(4,224,455);
INSERT INTO PlacesReservations VALUES(7,224,456);
INSERT INTO PlacesReservations VALUES(6,224,457);
INSERT INTO PlacesReservations VALUES(5,225,458);
INSERT INTO PlacesReservations VALUES(4,225,459);
INSERT INTO PlacesReservations VALUES(7,225,460);
INSERT INTO PlacesReservations VALUES(6,225,461);
INSERT INTO PlacesReservations VALUES(4,226,462);
INSERT INTO PlacesReservations VALUES(7,226,463);
INSERT INTO PlacesReservations VALUES(6,226,464);
INSERT INTO PlacesReservations VALUES(5,226,465);
INSERT INTO PlacesReservations VALUES(4,227,466);
INSERT INTO PlacesReservations VALUES(7,227,467);
INSERT INTO PlacesReservations VALUES(6,227,468);
INSERT INTO PlacesReservations VALUES(5,227,469);
INSERT INTO PlacesReservations VALUES(4,228,470);
INSERT INTO PlacesReservations VALUES(7,228,471);
INSERT INTO PlacesReservations VALUES(6,228,472);
INSERT INTO PlacesReservations VALUES(5,228,473);
INSERT INTO PlacesReservations VALUES(4,229,474);
INSERT INTO PlacesReservations VALUES(4,232,477);
INSERT INTO PlacesReservations VALUES(4,233,478);
INSERT INTO PlacesReservations VALUES(7,234,479);
INSERT INTO PlacesReservations VALUES(7,235,480);
INSERT INTO PlacesReservations VALUES(7,236,481);
INSERT INTO PlacesReservations VALUES(7,237,482);
INSERT INTO PlacesReservations VALUES(7,238,483);
INSERT INTO PlacesReservations VALUES(7,239,484);
INSERT INTO PlacesReservations VALUES(7,240,485);
INSERT INTO PlacesReservations VALUES(7,241,486);
INSERT INTO PlacesReservations VALUES(7,242,487);
INSERT INTO PlacesReservations VALUES(7,243,488);
INSERT INTO PlacesReservations VALUES(7,244,489);
INSERT INTO PlacesReservations VALUES(7,245,490);
INSERT INTO PlacesReservations VALUES(7,246,491);
INSERT INTO PlacesReservations VALUES(7,247,492);
INSERT INTO PlacesReservations VALUES(7,248,493);
INSERT INTO PlacesReservations VALUES(7,249,494);
INSERT INTO PlacesReservations VALUES(7,250,495);
INSERT INTO PlacesReservations VALUES(7,251,496);
INSERT INTO PlacesReservations VALUES(7,252,497);
INSERT INTO PlacesReservations VALUES(7,253,498);
INSERT INTO PlacesReservations VALUES(7,254,499);
INSERT INTO PlacesReservations VALUES(7,255,500);
INSERT INTO PlacesReservations VALUES(7,256,501);
INSERT INTO PlacesReservations VALUES(7,257,502);
INSERT INTO PlacesReservations VALUES(7,258,503);
INSERT INTO PlacesReservations VALUES(7,259,504);
INSERT INTO PlacesReservations VALUES(7,260,505);
INSERT INTO PlacesReservations VALUES(6,261,506);
INSERT INTO PlacesReservations VALUES(6,262,507);
INSERT INTO PlacesReservations VALUES(6,263,508);
INSERT INTO PlacesReservations VALUES(6,264,509);
INSERT INTO PlacesReservations VALUES(6,265,510);
INSERT INTO PlacesReservations VALUES(6,266,511);
INSERT INTO PlacesReservations VALUES(6,267,512);
INSERT INTO PlacesReservations VALUES(6,268,513);
INSERT INTO PlacesReservations VALUES(6,269,514);
INSERT INTO PlacesReservations VALUES(6,270,515);
INSERT INTO PlacesReservations VALUES(6,271,516);
INSERT INTO PlacesReservations VALUES(6,272,517);
INSERT INTO PlacesReservations VALUES(6,273,518);
INSERT INTO PlacesReservations VALUES(6,274,519);
INSERT INTO PlacesReservations VALUES(6,275,520);
INSERT INTO PlacesReservations VALUES(6,276,521);
INSERT INTO PlacesReservations VALUES(6,277,522);
INSERT INTO PlacesReservations VALUES(6,278,523);
INSERT INTO PlacesReservations VALUES(6,279,524);
INSERT INTO PlacesReservations VALUES(6,280,525);
INSERT INTO PlacesReservations VALUES(6,281,526);
INSERT INTO PlacesReservations VALUES(6,282,527);
INSERT INTO PlacesReservations VALUES(6,283,528);
INSERT INTO PlacesReservations VALUES(6,284,529);
INSERT INTO PlacesReservations VALUES(6,285,530);
INSERT INTO PlacesReservations VALUES(6,286,531);
INSERT INTO PlacesReservations VALUES(6,287,532);
INSERT INTO PlacesReservations VALUES(6,288,533);
INSERT INTO PlacesReservations VALUES(6,289,534);
INSERT INTO PlacesReservations VALUES(6,290,535);
INSERT INTO PlacesReservations VALUES(6,291,536);
INSERT INTO PlacesReservations VALUES(6,292,537);
INSERT INTO PlacesReservations VALUES(5,293,538);
INSERT INTO PlacesReservations VALUES(4,293,539);
INSERT INTO PlacesReservations VALUES(6,293,540);
INSERT INTO PlacesReservations VALUES(5,294,541);
INSERT INTO PlacesReservations VALUES(4,294,542);
INSERT INTO PlacesReservations VALUES(6,294,543);
INSERT INTO PlacesReservations VALUES(5,295,544);
INSERT INTO PlacesReservations VALUES(6,295,545);
INSERT INTO PlacesReservations VALUES(4,295,546);
INSERT INTO PlacesReservations VALUES(5,296,547);
INSERT INTO PlacesReservations VALUES(6,296,548);
INSERT INTO PlacesReservations VALUES(4,296,549);
INSERT INTO PlacesReservations VALUES(5,297,550);
INSERT INTO PlacesReservations VALUES(6,297,551);
INSERT INTO PlacesReservations VALUES(4,297,552);
INSERT INTO PlacesReservations VALUES(5,298,553);
INSERT INTO PlacesReservations VALUES(6,298,554);
INSERT INTO PlacesReservations VALUES(4,298,555);
INSERT INTO PlacesReservations VALUES(4,299,556);
INSERT INTO PlacesReservations VALUES(5,299,557);
INSERT INTO PlacesReservations VALUES(7,299,558);
INSERT INTO PlacesReservations VALUES(6,299,559);
INSERT INTO PlacesReservations VALUES(4,300,560);
INSERT INTO PlacesReservations VALUES(5,300,561);
INSERT INTO PlacesReservations VALUES(7,300,562);
INSERT INTO PlacesReservations VALUES(6,300,563);
INSERT INTO PlacesReservations VALUES(4,301,564);
INSERT INTO PlacesReservations VALUES(5,301,565);
INSERT INTO PlacesReservations VALUES(7,301,566);
INSERT INTO PlacesReservations VALUES(6,301,567);
INSERT INTO PlacesReservations VALUES(4,302,568);
INSERT INTO PlacesReservations VALUES(5,302,569);
INSERT INTO PlacesReservations VALUES(7,302,570);
INSERT INTO PlacesReservations VALUES(6,302,571);
INSERT INTO PlacesReservations VALUES(4,303,572);
INSERT INTO PlacesReservations VALUES(5,303,573);
INSERT INTO PlacesReservations VALUES(7,303,574);
INSERT INTO PlacesReservations VALUES(6,303,575);
INSERT INTO PlacesReservations VALUES(4,304,576);
INSERT INTO PlacesReservations VALUES(5,304,577);
INSERT INTO PlacesReservations VALUES(7,304,578);
INSERT INTO PlacesReservations VALUES(6,304,579);
INSERT INTO PlacesReservations VALUES(4,305,580);
INSERT INTO PlacesReservations VALUES(5,305,581);
INSERT INTO PlacesReservations VALUES(7,305,582);
INSERT INTO PlacesReservations VALUES(6,305,583);
INSERT INTO PlacesReservations VALUES(4,306,584);
INSERT INTO PlacesReservations VALUES(5,306,585);
INSERT INTO PlacesReservations VALUES(7,306,586);
INSERT INTO PlacesReservations VALUES(6,306,587);
INSERT INTO PlacesReservations VALUES(4,307,588);
INSERT INTO PlacesReservations VALUES(5,307,589);
INSERT INTO PlacesReservations VALUES(7,307,590);
INSERT INTO PlacesReservations VALUES(6,307,591);
INSERT INTO PlacesReservations VALUES(4,308,592);
INSERT INTO PlacesReservations VALUES(5,308,593);
INSERT INTO PlacesReservations VALUES(7,308,594);
INSERT INTO PlacesReservations VALUES(6,308,595);
INSERT INTO PlacesReservations VALUES(4,309,596);
INSERT INTO PlacesReservations VALUES(5,309,597);
INSERT INTO PlacesReservations VALUES(7,309,598);
INSERT INTO PlacesReservations VALUES(6,309,599);
INSERT INTO PlacesReservations VALUES(4,310,600);
INSERT INTO PlacesReservations VALUES(5,310,601);
INSERT INTO PlacesReservations VALUES(7,310,602);
INSERT INTO PlacesReservations VALUES(6,310,603);
INSERT INTO PlacesReservations VALUES(4,311,604);
INSERT INTO PlacesReservations VALUES(5,311,605);
INSERT INTO PlacesReservations VALUES(7,311,606);
INSERT INTO PlacesReservations VALUES(6,311,607);
INSERT INTO PlacesReservations VALUES(4,312,608);
INSERT INTO PlacesReservations VALUES(5,312,609);
INSERT INTO PlacesReservations VALUES(7,312,610);
INSERT INTO PlacesReservations VALUES(6,312,611);
INSERT INTO PlacesReservations VALUES(4,313,612);
INSERT INTO PlacesReservations VALUES(5,313,613);
INSERT INTO PlacesReservations VALUES(7,313,614);
INSERT INTO PlacesReservations VALUES(6,313,615);
INSERT INTO PlacesReservations VALUES(4,314,616);
INSERT INTO PlacesReservations VALUES(5,314,617);
INSERT INTO PlacesReservations VALUES(7,314,618);
INSERT INTO PlacesReservations VALUES(6,314,619);
INSERT INTO PlacesReservations VALUES(4,315,620);
INSERT INTO PlacesReservations VALUES(5,315,621);
INSERT INTO PlacesReservations VALUES(7,315,622);
INSERT INTO PlacesReservations VALUES(6,315,623);
INSERT INTO PlacesReservations VALUES(4,316,624);
INSERT INTO PlacesReservations VALUES(5,316,625);
INSERT INTO PlacesReservations VALUES(7,316,626);
INSERT INTO PlacesReservations VALUES(6,316,627);
INSERT INTO PlacesReservations VALUES(4,317,628);
INSERT INTO PlacesReservations VALUES(5,317,629);
INSERT INTO PlacesReservations VALUES(7,317,630);
INSERT INTO PlacesReservations VALUES(6,317,631);
INSERT INTO PlacesReservations VALUES(4,318,632);
INSERT INTO PlacesReservations VALUES(5,318,633);
INSERT INTO PlacesReservations VALUES(7,318,634);
INSERT INTO PlacesReservations VALUES(6,318,635);
INSERT INTO PlacesReservations VALUES(4,319,636);
INSERT INTO PlacesReservations VALUES(5,319,637);
INSERT INTO PlacesReservations VALUES(7,319,638);
INSERT INTO PlacesReservations VALUES(6,319,639);
INSERT INTO PlacesReservations VALUES(4,320,640);
INSERT INTO PlacesReservations VALUES(5,320,641);
INSERT INTO PlacesReservations VALUES(7,320,642);
INSERT INTO PlacesReservations VALUES(6,320,643);
INSERT INTO PlacesReservations VALUES(4,321,644);
INSERT INTO PlacesReservations VALUES(5,321,645);
INSERT INTO PlacesReservations VALUES(7,321,646);
INSERT INTO PlacesReservations VALUES(6,321,647);
INSERT INTO PlacesReservations VALUES(4,322,648);
INSERT INTO PlacesReservations VALUES(5,322,649);
INSERT INTO PlacesReservations VALUES(7,322,650);
INSERT INTO PlacesReservations VALUES(6,322,651);
INSERT INTO PlacesReservations VALUES(4,323,652);
INSERT INTO PlacesReservations VALUES(5,323,653);
INSERT INTO PlacesReservations VALUES(7,323,654);
INSERT INTO PlacesReservations VALUES(6,323,655);
INSERT INTO PlacesReservations VALUES(5,324,656);
INSERT INTO PlacesReservations VALUES(6,324,657);
INSERT INTO PlacesReservations VALUES(4,324,658);
INSERT INTO PlacesReservations VALUES(5,325,659);
INSERT INTO PlacesReservations VALUES(6,325,660);
INSERT INTO PlacesReservations VALUES(4,325,661);
INSERT INTO PlacesReservations VALUES(5,326,662);
INSERT INTO PlacesReservations VALUES(6,326,663);
INSERT INTO PlacesReservations VALUES(4,326,664);
INSERT INTO PlacesReservations VALUES(5,327,665);
INSERT INTO PlacesReservations VALUES(6,327,666);
INSERT INTO PlacesReservations VALUES(4,327,667);
INSERT INTO PlacesReservations VALUES(5,328,668);
INSERT INTO PlacesReservations VALUES(6,328,669);
INSERT INTO PlacesReservations VALUES(4,328,670);
INSERT INTO PlacesReservations VALUES(7,335,677);
INSERT INTO PlacesReservations VALUES(7,336,678);
INSERT INTO PlacesReservations VALUES(7,371,713);
INSERT INTO PlacesReservations VALUES(5,373,715);
INSERT INTO PlacesReservations VALUES(6,373,716);
INSERT INTO PlacesReservations VALUES(5,374,718);
INSERT INTO PlacesReservations VALUES(6,374,719);
INSERT INTO PlacesReservations VALUES(5,375,721);
INSERT INTO PlacesReservations VALUES(6,375,722);
INSERT INTO PlacesReservations VALUES(5,376,724);
INSERT INTO PlacesReservations VALUES(6,376,725);
INSERT INTO PlacesReservations VALUES(5,377,727);
INSERT INTO PlacesReservations VALUES(6,377,728);
INSERT INTO PlacesReservations VALUES(5,378,730);
INSERT INTO PlacesReservations VALUES(6,378,731);
INSERT INTO PlacesReservations VALUES(5,379,733);
INSERT INTO PlacesReservations VALUES(6,379,734);
INSERT INTO PlacesReservations VALUES(5,380,736);
INSERT INTO PlacesReservations VALUES(6,380,737);
INSERT INTO PlacesReservations VALUES(5,381,739);
INSERT INTO PlacesReservations VALUES(6,381,740);
INSERT INTO PlacesReservations VALUES(4,381,741);
INSERT INTO PlacesReservations VALUES(5,382,742);
INSERT INTO PlacesReservations VALUES(6,382,743);
INSERT INTO PlacesReservations VALUES(4,382,744);
INSERT INTO PlacesReservations VALUES(5,383,745);
INSERT INTO PlacesReservations VALUES(6,383,746);
INSERT INTO PlacesReservations VALUES(4,383,747);
INSERT INTO PlacesReservations VALUES(5,384,748);
INSERT INTO PlacesReservations VALUES(6,384,749);
INSERT INTO PlacesReservations VALUES(4,384,750);
INSERT INTO PlacesReservations VALUES(5,385,751);
INSERT INTO PlacesReservations VALUES(6,385,752);
INSERT INTO PlacesReservations VALUES(4,385,753);
INSERT INTO PlacesReservations VALUES(5,386,754);
INSERT INTO PlacesReservations VALUES(6,386,755);
INSERT INTO PlacesReservations VALUES(4,386,756);
INSERT INTO PlacesReservations VALUES(5,387,757);
INSERT INTO PlacesReservations VALUES(6,387,758);
INSERT INTO PlacesReservations VALUES(4,387,759);
INSERT INTO PlacesReservations VALUES(5,388,760);
INSERT INTO PlacesReservations VALUES(6,388,761);
INSERT INTO PlacesReservations VALUES(4,388,762);
INSERT INTO PlacesReservations VALUES(5,389,763);
INSERT INTO PlacesReservations VALUES(6,389,764);
INSERT INTO PlacesReservations VALUES(4,389,765);
INSERT INTO PlacesReservations VALUES(5,390,766);
INSERT INTO PlacesReservations VALUES(6,390,767);
INSERT INTO PlacesReservations VALUES(4,390,768);
INSERT INTO PlacesReservations VALUES(5,391,769);
INSERT INTO PlacesReservations VALUES(6,391,770);
INSERT INTO PlacesReservations VALUES(4,391,771);
INSERT INTO PlacesReservations VALUES(5,392,772);
INSERT INTO PlacesReservations VALUES(6,392,773);
INSERT INTO PlacesReservations VALUES(4,392,774);
INSERT INTO PlacesReservations VALUES(5,393,775);
INSERT INTO PlacesReservations VALUES(6,393,776);
INSERT INTO PlacesReservations VALUES(4,393,777);
INSERT INTO PlacesReservations VALUES(5,394,778);
INSERT INTO PlacesReservations VALUES(6,394,779);
INSERT INTO PlacesReservations VALUES(4,394,780);
INSERT INTO PlacesReservations VALUES(5,395,781);
INSERT INTO PlacesReservations VALUES(6,395,782);
INSERT INTO PlacesReservations VALUES(4,395,783);
INSERT INTO PlacesReservations VALUES(5,396,784);
INSERT INTO PlacesReservations VALUES(6,396,785);
INSERT INTO PlacesReservations VALUES(4,396,786);
INSERT INTO PlacesReservations VALUES(5,397,787);
INSERT INTO PlacesReservations VALUES(6,397,788);
INSERT INTO PlacesReservations VALUES(4,397,789);
INSERT INTO PlacesReservations VALUES(5,398,790);
INSERT INTO PlacesReservations VALUES(6,398,791);
INSERT INTO PlacesReservations VALUES(4,398,792);
INSERT INTO PlacesReservations VALUES(5,399,793);
INSERT INTO PlacesReservations VALUES(6,399,794);
INSERT INTO PlacesReservations VALUES(4,399,795);
INSERT INTO PlacesReservations VALUES(5,400,796);
INSERT INTO PlacesReservations VALUES(6,400,797);
INSERT INTO PlacesReservations VALUES(4,400,798);
INSERT INTO PlacesReservations VALUES(5,401,799);
INSERT INTO PlacesReservations VALUES(6,401,800);
INSERT INTO PlacesReservations VALUES(4,401,801);
INSERT INTO PlacesReservations VALUES(5,402,802);
INSERT INTO PlacesReservations VALUES(6,402,803);
INSERT INTO PlacesReservations VALUES(4,402,804);
INSERT INTO PlacesReservations VALUES(5,403,805);
INSERT INTO PlacesReservations VALUES(6,403,806);
INSERT INTO PlacesReservations VALUES(4,403,807);
INSERT INTO PlacesReservations VALUES(5,404,808);
INSERT INTO PlacesReservations VALUES(6,404,809);
INSERT INTO PlacesReservations VALUES(4,404,810);
INSERT INTO PlacesReservations VALUES(5,405,811);
INSERT INTO PlacesReservations VALUES(6,405,812);
INSERT INTO PlacesReservations VALUES(4,405,813);
INSERT INTO PlacesReservations VALUES(5,406,814);
INSERT INTO PlacesReservations VALUES(6,406,815);
INSERT INTO PlacesReservations VALUES(4,406,816);
INSERT INTO PlacesReservations VALUES(5,407,817);
INSERT INTO PlacesReservations VALUES(6,407,818);
INSERT INTO PlacesReservations VALUES(4,407,819);
INSERT INTO PlacesReservations VALUES(5,408,820);
INSERT INTO PlacesReservations VALUES(6,408,821);
INSERT INTO PlacesReservations VALUES(4,408,822);
INSERT INTO PlacesReservations VALUES(5,409,823);
INSERT INTO PlacesReservations VALUES(6,409,824);
INSERT INTO PlacesReservations VALUES(4,409,825);
INSERT INTO PlacesReservations VALUES(5,410,826);
INSERT INTO PlacesReservations VALUES(6,410,827);
INSERT INTO PlacesReservations VALUES(4,410,828);
INSERT INTO PlacesReservations VALUES(5,411,829);
INSERT INTO PlacesReservations VALUES(6,411,830);
INSERT INTO PlacesReservations VALUES(4,411,831);
INSERT INTO PlacesReservations VALUES(5,412,832);
INSERT INTO PlacesReservations VALUES(6,412,833);
INSERT INTO PlacesReservations VALUES(4,412,834);
INSERT INTO PlacesReservations VALUES(5,413,835);
INSERT INTO PlacesReservations VALUES(6,413,836);
INSERT INTO PlacesReservations VALUES(4,413,837);
INSERT INTO PlacesReservations VALUES(5,414,838);
INSERT INTO PlacesReservations VALUES(6,414,839);
INSERT INTO PlacesReservations VALUES(4,414,840);
INSERT INTO PlacesReservations VALUES(5,415,841);
INSERT INTO PlacesReservations VALUES(6,415,842);
INSERT INTO PlacesReservations VALUES(4,415,843);
INSERT INTO PlacesReservations VALUES(5,416,844);
INSERT INTO PlacesReservations VALUES(6,416,845);
INSERT INTO PlacesReservations VALUES(4,416,846);
INSERT INTO PlacesReservations VALUES(5,417,847);
INSERT INTO PlacesReservations VALUES(6,417,848);
INSERT INTO PlacesReservations VALUES(4,417,849);
INSERT INTO PlacesReservations VALUES(5,418,850);
INSERT INTO PlacesReservations VALUES(6,418,851);
INSERT INTO PlacesReservations VALUES(4,418,852);
INSERT INTO PlacesReservations VALUES(5,419,853);
INSERT INTO PlacesReservations VALUES(6,419,854);
INSERT INTO PlacesReservations VALUES(4,419,855);
INSERT INTO PlacesReservations VALUES(5,420,856);
INSERT INTO PlacesReservations VALUES(6,420,857);
INSERT INTO PlacesReservations VALUES(4,420,858);
INSERT INTO PlacesReservations VALUES(5,421,859);
INSERT INTO PlacesReservations VALUES(6,421,860);
INSERT INTO PlacesReservations VALUES(4,421,861);
INSERT INTO PlacesReservations VALUES(5,422,862);
INSERT INTO PlacesReservations VALUES(6,422,863);
INSERT INTO PlacesReservations VALUES(4,422,864);
INSERT INTO PlacesReservations VALUES(5,423,865);
INSERT INTO PlacesReservations VALUES(6,423,866);
INSERT INTO PlacesReservations VALUES(4,423,867);
INSERT INTO PlacesReservations VALUES(4,424,868);
INSERT INTO PlacesReservations VALUES(4,425,869);
INSERT INTO PlacesReservations VALUES(4,426,870);
INSERT INTO PlacesReservations VALUES(4,427,871);
INSERT INTO PlacesReservations VALUES(4,428,872);
INSERT INTO PlacesReservations VALUES(4,429,873);
INSERT INTO PlacesReservations VALUES(4,430,874);
INSERT INTO PlacesReservations VALUES(4,431,875);
INSERT INTO PlacesReservations VALUES(4,432,876);
INSERT INTO PlacesReservations VALUES(4,433,877);
INSERT INTO PlacesReservations VALUES(4,434,878);
INSERT INTO PlacesReservations VALUES(4,435,879);
INSERT INTO PlacesReservations VALUES(4,436,880);
INSERT INTO PlacesReservations VALUES(4,437,881);
INSERT INTO PlacesReservations VALUES(4,438,882);
INSERT INTO PlacesReservations VALUES(4,439,883);
INSERT INTO PlacesReservations VALUES(4,440,884);
INSERT INTO PlacesReservations VALUES(4,441,885);
INSERT INTO PlacesReservations VALUES(4,442,886);
INSERT INTO PlacesReservations VALUES(4,443,887);
INSERT INTO PlacesReservations VALUES(4,444,888);
INSERT INTO PlacesReservations VALUES(4,445,889);
INSERT INTO PlacesReservations VALUES(4,446,890);
INSERT INTO PlacesReservations VALUES(4,447,891);
INSERT INTO PlacesReservations VALUES(4,448,892);
INSERT INTO PlacesReservations VALUES(4,449,893);
INSERT INTO PlacesReservations VALUES(4,450,894);
INSERT INTO PlacesReservations VALUES(4,451,895);
INSERT INTO PlacesReservations VALUES(4,452,896);
INSERT INTO PlacesReservations VALUES(5,453,897);
INSERT INTO PlacesReservations VALUES(4,453,898);
INSERT INTO PlacesReservations VALUES(7,453,899);
INSERT INTO PlacesReservations VALUES(6,453,900);
INSERT INTO PlacesReservations VALUES(5,454,901);
INSERT INTO PlacesReservations VALUES(4,454,902);
INSERT INTO PlacesReservations VALUES(7,454,903);
INSERT INTO PlacesReservations VALUES(6,454,904);
INSERT INTO PlacesReservations VALUES(5,455,905);
INSERT INTO PlacesReservations VALUES(4,455,906);
INSERT INTO PlacesReservations VALUES(7,455,907);
INSERT INTO PlacesReservations VALUES(6,455,908);
INSERT INTO PlacesReservations VALUES(4,456,909);
INSERT INTO PlacesReservations VALUES(6,456,910);
INSERT INTO PlacesReservations VALUES(5,456,911);
INSERT INTO PlacesReservations VALUES(7,456,912);
INSERT INTO PlacesReservations VALUES(4,457,913);
INSERT INTO PlacesReservations VALUES(6,457,914);
INSERT INTO PlacesReservations VALUES(5,457,915);
INSERT INTO PlacesReservations VALUES(7,457,916);
INSERT INTO PlacesReservations VALUES(4,458,917);
INSERT INTO PlacesReservations VALUES(6,458,918);
INSERT INTO PlacesReservations VALUES(5,458,919);
INSERT INTO PlacesReservations VALUES(7,458,920);
INSERT INTO PlacesReservations VALUES(7,459,921);
INSERT INTO PlacesReservations VALUES(7,460,922);
INSERT INTO PlacesReservations VALUES(7,461,923);
INSERT INTO PlacesReservations VALUES(7,462,924);
INSERT INTO PlacesReservations VALUES(7,463,925);
INSERT INTO PlacesReservations VALUES(7,464,926);
INSERT INTO PlacesReservations VALUES(7,465,927);
INSERT INTO PlacesReservations VALUES(7,466,928);
INSERT INTO PlacesReservations VALUES(7,467,929);
INSERT INTO PlacesReservations VALUES(7,468,930);
INSERT INTO PlacesReservations VALUES(7,469,931);
INSERT INTO PlacesReservations VALUES(7,470,932);
INSERT INTO PlacesReservations VALUES(7,471,933);
INSERT INTO PlacesReservations VALUES(7,472,934);
INSERT INTO PlacesReservations VALUES(7,473,935);
INSERT INTO PlacesReservations VALUES(7,474,936);
INSERT INTO PlacesReservations VALUES(7,475,937);
INSERT INTO PlacesReservations VALUES(7,476,938);
INSERT INTO PlacesReservations VALUES(7,477,939);
INSERT INTO PlacesReservations VALUES(7,478,940);
INSERT INTO PlacesReservations VALUES(7,479,941);
INSERT INTO PlacesReservations VALUES(7,480,942);
INSERT INTO PlacesReservations VALUES(7,481,943);
INSERT INTO PlacesReservations VALUES(7,482,944);
INSERT INTO PlacesReservations VALUES(7,483,945);
INSERT INTO PlacesReservations VALUES(7,484,946);
INSERT INTO PlacesReservations VALUES(7,485,947);
INSERT INTO PlacesReservations VALUES(7,486,948);
INSERT INTO PlacesReservations VALUES(7,487,949);
INSERT INTO PlacesReservations VALUES(7,488,950);
INSERT INTO PlacesReservations VALUES(7,489,951);
INSERT INTO PlacesReservations VALUES(7,490,952);


SET session_replication_role = DEFAULT;

CREATE VIEW Type_view AS
  WITH RECURSIVE Type_hierarchy AS (
    SELECT    
      id_type
    , name                AS name
    , subtype_of
    , CAST (name AS text) AS specification
    FROM type
    WHERE 
      subtype_of IS NULL 

    UNION ALL

    SELECT    
      type.id_type
    , type.name
    , type.subtype_of
    , Type_hierarchy.specification || ' ' || type.name
    FROM type INNER JOIN Type_hierarchy
        ON type.subtype_of = Type_hierarchy.id_type
  )
  SELECT 
    *
  FROM 
    Type_hierarchy
  WHERE
    subtype_of IS NOT NULL;

CREATE UNIQUE INDEX ix_user_email ON "user" (
	email
);

CREATE UNIQUE INDEX ix_user_username ON "user" (
	username
);

CREATE VIEW Type_lov AS
  WITH RECURSIVE Type_hierarchy AS (
    SELECT
      id_type
    , ref_prefix          AS prefix
    , name                AS name
    , subtype_of
    , CAST(name AS text)  AS specification
    FROM type
    WHERE
      subtype_of IS NULL
    UNION ALL
    SELECT
      type.id_type
    , type.ref_prefix     AS prefix
    , type.name
    , type.subtype_of
    , LTRIM(RTRIM(TRIM(SUBSTR(Type_hierarchy.specification || ' / ' || type.name, 2)), ' / '), '/') AS specification
    FROM type INNER JOIN Type_hierarchy
        ON type.subtype_of = Type_hierarchy.id_type
    )
    SELECT
      id_type
    , prefix
    , name
    , subtype_of
    , TRIM(specification) AS specification
    FROM
      Type_hierarchy
    WHERE
      subtype_of IS NOT NULL  -- Remove the root
      AND
      name != ''  -- Remove duplicated specification
    ORDER BY
      specification ASC
;


-- Resynchronisation des séquences SERIAL
SELECT setval(pg_get_serial_sequence('owner', 'id_owner'), MAX(id_owner)) FROM owner;
SELECT setval(pg_get_serial_sequence('roles_users', 'id'), MAX(id)) FROM roles_users;
SELECT setval(pg_get_serial_sequence('brand', 'id_brand'), MAX(id_brand)) FROM brand;
SELECT setval(pg_get_serial_sequence('reservation', 'id'), MAX(id)) FROM reservation;
SELECT setval(pg_get_serial_sequence('material', 'id'), MAX(id)) FROM material;
SELECT setval(pg_get_serial_sequence('place', 'id'), MAX(id)) FROM place;
SELECT setval(pg_get_serial_sequence('"user"', 'id'), MAX(id)) FROM "user";
SELECT setval(pg_get_serial_sequence('formation', 'id'), MAX(id)) FROM formation;
SELECT setval(pg_get_serial_sequence('comment', 'id'), MAX(id)) FROM comment;
SELECT setval(pg_get_serial_sequence('placesreservations', 'id'), MAX(id)) FROM placesreservations;

COMMIT;