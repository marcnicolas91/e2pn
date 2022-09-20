-- 
-- Temporary adding Material.id_place; will be dropped
-- when Stored association will be implemented.
-- 
-- File got with hereafter sqlite commands
-- .once db.sql
-- .dump
-- 
PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
DROP TABLE IF EXISTS Place;
CREATE TABLE Place (
  id         INTEGER    NOT NULL
, building   CHAR(10)   NOT NULL DEFAULT 'Bat.100'
, room       CHAR(25)   NOT NULL DEFAULT 'réserve'
, CONSTRAINT pk_place PRIMARY KEY (id)
);
INSERT INTO Place VALUES(1,'Bat.100','réserve');
INSERT INTO Place VALUES(2,'Bat.100','réparation');
INSERT INTO Place VALUES(3,'Bat.100','salle de manip 1');
INSERT INTO Place VALUES(4,'Bat.100','salle de manip 2');

DROP TABLE IF EXISTS Stored;
CREATE TABLE Stored (
  id_material INTEGER   NOT NULL
, id_place    INT       NOT NULL
, booked_on   DATE      NOT NULL
, who         CHAR(25)
, why         CHAR(30)
, CONSTRAINT pk_stored PRIMARY KEY (id_place, id_material, booked_on)
, CONSTRAINT fk_stored_material 
    FOREIGN KEY (id_material) 
    REFERENCES Material(id)
, CONSTRAINT fk_stored_place 
    FOREIGN KEY (id_place) 
    REFERENCES Place(id)
);
INSERT INTO Stored VALUES(1,3,'2022-09-15','Marie','TP M1');
INSERT INTO Stored VALUES(1,2,'2022-10-10','','');
INSERT INTO Stored VALUES(3,1,'2022-01-01','','');
INSERT INTO Stored VALUES(4,4,'2022-09-05','Pierre','TD L2');
INSERT INTO Stored VALUES(5,4,'2022-09-15','Pierre','TD L2');

DROP TABLE IF EXISTS Comment;
CREATE TABLE Comment (
  id            INTEGER   NOT NULL
, id_material   INT       NOT NULL
, comment_txt   TEXT      NOT NULL
, ens_name      CHAR(25)
, ens_mail      CHAR(45)
, status        CHAR(15)  NOT NULL DEFAULT ''
, added_on      DATE      NOT NULL DEFAULT '2022-01-01'
, CONSTRAINT pk_comment PRIMARY KEY (id)
, CONSTRAINT ck_comment_status CHECK (status IN ('', 'validé', 'archivé'))
, CONSTRAINT fk_comment_material 
    FOREIGN KEY (id_material) 
    REFERENCES Material(id)
);
INSERT INTO Comment VALUES(1,1,'Marche un coup sur deux','Marie','marie.tournelle@ipno.in2p3.fr','','2022-09-30');

DROP TABLE IF EXISTS Repair;
CREATE TABLE Repair (
  id            INTEGER
, id_material   INT       NOT NULL
, added         DATE      NOT NULL DEFAULT '2022-01-01'
, repaired      DATE      NULL
, status        CHAR(15)  NOT NULL DEFAULT ''
, CONSTRAINT pk_repair PRIMARY KEY (id)
, CONSTRAINT ck_repair_status CHECK (status IN ('', 'en panne', 'en réparation', 'réparé'))
, CONSTRAINT ck_repair_dates CHECK (added < repaired)
, CONSTRAINT fk_repair_material 
    FOREIGN KEY (id_material) 
    REFERENCES Material(id)
);
INSERT INTO Repair VALUES(1,2,'2022-09-01',NULL,'en panne');
INSERT INTO Repair VALUES(2,2,'2022-09-01','2022-09-10','réparé');

DROP TABLE IF EXISTS Brand;
CREATE TABLE Brand (
  id_brand    INTEGER
, name        CHAR(20)  NOT NULL DEFAULT ''
, CONSTRAINT pk_brand PRIMARY KEY (id_brand)
);
INSERT INTO Brand VALUES(1,'ORTEC');
INSERT INTO Brand VALUES(2,'SCHLUM B');
INSERT INTO Brand VALUES(3,'SAIP');
INSERT INTO Brand VALUES(4,'CAEN');
INSERT INTO Brand VALUES(5,'HARSHAW');
INSERT INTO Brand VALUES(6,'CRC');
INSERT INTO Brand VALUES(7,'CAMBERRA');
INSERT INTO Brand VALUES(8,'EG&G');
INSERT INTO Brand VALUES(9,'LPNHE');
INSERT INTO Brand VALUES(10,'LECROY');
INSERT INTO Brand VALUES(11,'BOITIER');
INSERT INTO Brand VALUES(12,'LRS');
INSERT INTO Brand VALUES(13,'CAMAC');
INSERT INTO Brand VALUES(14,'CERN');
INSERT INTO Brand VALUES(15,'IPN');
INSERT INTO Brand VALUES(16,'BERER');
INSERT INTO Brand VALUES(17,'SIN');
INSERT INTO Brand VALUES(18,'SEP');
INSERT INTO Brand VALUES(19,'INEL');
INSERT INTO Brand VALUES(20,'PHILIPS');
INSERT INTO Brand VALUES(21,'SEN');
INSERT INTO Brand VALUES(22,'IPN-SEP');
INSERT INTO Brand VALUES(23,'TEKTRONIX');

DROP TABLE IF EXISTS Role;
CREATE TABLE Role (
	id          INTEGER PRIMARY KEY AUTOINCREMENT,
	name	    VARCHAR(50),
	description	VARCHAR(255)
);

INSERT INTO Role VALUES (1,'superadmin',NULL);
INSERT INTO Role VALUES  (2,'admin',NULL);
INSERT INTO Role VALUES  (3,'enseignant',NULL);

CREATE TABLE IF NOT EXISTS roles_users (
  id      	INTEGER PRIMARY KEY AUTOINCREMENT
, user_id 	INT
, role_id 	INT
, FOREIGN KEY("user_id") REFERENCES "user"("id")
, FOREIGN KEY("role_id") REFERENCES "Role"("id")
, CONSTRAINT fk_roles_users_user FOREIGN KEY("user_id") REFERENCES "User"("id")
, CONSTRAINT fk_roles_users_role FOREIGN KEY("role_id") REFERENCES "Role"("id")
);

INSERT INTO roles_users VALUES (1,1,2);
INSERT INTO roles_users VALUES  (2,2,1);
INSERT INTO roles_users VALUES  (3,3,1);

DROP TABLE IF EXISTS Type;
CREATE TABLE Type (
  id_type     INTEGER
, name        CHAR(20)  NOT NULL DEFAULT ''
, subtype_of  INT
, CONSTRAINT pk_type PRIMARY KEY (id_type)
);
INSERT INTO Type VALUES(1,'',NULL);
INSERT INTO Type VALUES(2,'Alimentation',1);
INSERT INTO Type VALUES(3,'Amplificator',1);
INSERT INTO Type VALUES(4,'Timing',1);
INSERT INTO Type VALUES(5,'',2);
INSERT INTO Type VALUES(6,'HT G',2);
INSERT INTO Type VALUES(7,'HT J',2);
INSERT INTO Type VALUES(8,'',3);
INSERT INTO Type VALUES(9,'Delay Line',3);
INSERT INTO Type VALUES(10,'Spectro',3);
INSERT INTO Type VALUES(11,'Quad',3);
INSERT INTO Type VALUES(12,'',4);
INSERT INTO Type VALUES(13,'Filters',4);
INSERT INTO Type VALUES(14,'Amp',13);
INSERT INTO Type VALUES(15,'SCA',4);

DROP TABLE IF EXISTS Material;
CREATE TABLE Material (
  id                 INT           NOT NULL
, reference          CHAR(15)      NOT NULL
, type               INT           NOT NULL  DEFAULT 1
, status             VARCHAR(45)   NOT NULL  DEFAULT 'inconnu'
, id_brand           INT           NULL
, comment            VARCHAR(100)  NULL
, serial_id          CHAR(35)      NULL
, id_place           INT
, added_on           DATETIME      NOT NULL  DEFAULT CURRENT_TIMESTAMP
, CONSTRAINT pk_material PRIMARY KEY (id)
, CONSTRAINT fk_material_type
    FOREIGN KEY (type) 
    REFERENCES Type(id_type)
, CONSTRAINT fk_material_brand
    FOREIGN KEY (id_brand) 
    REFERENCES Brand(id_brand)
, CONSTRAINT ck_status CHECK (status IN ('inconnu', 'défectueux', 'défaillant', 'fonctionnel'))
);
INSERT INTO Material VALUES(1,'XY-33-AB',12,'fonctionnel',7,NULL,NULL,1,'2022-07-08 17:59:38');
INSERT INTO Material VALUES(2,'RT-10-VB',3,'fonctionnel',23,NULL,NULL,2,'2022-07-08 17:59:38');
INSERT INTO Material VALUES(3,'AZER-77',15,'inconnu',5,'Un commentaire',NULL,1,'2022-07-08 17:59:38');
INSERT INTO Material VALUES(4,'RT-2000',10,'fonctionnel',7,'','AZERTY-1234',4,'2022-07-08 17:59:38');
INSERT INTO Material VALUES(5,'WX-CV-44',8,'défaillant',11,'','QWERTY-9876',3,'2022-07-08 17:59:38');

DROP TABLE IF EXISTS user;
CREATE TABLE user (
  id INTEGER NOT NULL
, username VARCHAR(64)
, email VARCHAR(120)
, role_id INT
, password VARCHAR(255)
, active BOOLEAN
, PRIMARY KEY (id)
, CONSTRAINT fk_role_user
    FOREIGN KEY (role_id)
    REFERENCES Role(id)
);
INSERT INTO user VALUES(1,'antoine','antoine.perus@gmail.com',2,'$2b$12$0YAVQI.lBHBB9wPXI0Y6DOOKm/Yrt7NKTXVsAEld1mYDCOpU5cG.q',1);
INSERT INTO user VALUES(2,'marc','marc@gmail.com',2,'$2b$12$7pYNMD78/utxQbhExuaUQe.56PEGHnzEXICodAtwy7tc3lSqL/QB2',1);
INSERT INTO user VALUES(3,'thibaut','thibaut@gmail.com',1,'$2b$12$JfiQMY8e2.nIDDKV3rKKfuSNufE1AdatD2MaBTUY1gjcADJZZoFwa',1);

DROP TABLE IF EXISTS alembic_version;
CREATE TABLE alembic_version (
	version_num VARCHAR(32) NOT NULL, 
	CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num)
);


DROP VIEW IF EXISTS Type_view;
CREATE VIEW Type_view AS
  WITH RECURSIVE Type_hierarchy AS (
    SELECT    
      id_type
    , name                AS name
    , subtype_of
    , CAST (name AS text) AS specification
    FROM 
      Type
    WHERE 
      subtype_of IS NULL 

    UNION ALL

    SELECT    
      Type.id_type
    , Type.name
    , Type.subtype_of
    , Type_hierarchy.specification || ' ' || Type.name
    FROM 
      Type INNER JOIN Type_hierarchy
        ON Type.subtype_of = Type_hierarchy.id_type
  )
  SELECT 
    *
  FROM 
    Type_hierarchy
  WHERE
    subtype_of IS NOT NULL;

CREATE UNIQUE INDEX ix_user_email ON user (email);
CREATE UNIQUE INDEX ix_user_username ON user (username);
COMMIT;
