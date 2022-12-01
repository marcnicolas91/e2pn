-- -----------------------------------------------------
-- Schema E2PN
-- 
-- Schéma compatible avec SQLite :
--   pas d'utilisation de ENUM
--   mais, avec une utilisation de MySQL, on devrait utiliser
--   ENUM plutôt que CHECK (accepté mais non utilisé par MySQL)
-- 
-- -----------------------------------------------------
-- CREATE SCHEMA IF NOT EXISTS E2PN DEFAULT CHARACTER SET utf8;
-- USE E2PN;

-- -----------------------------------------------------
-- Table E2PN.User
-- -----------------------------------------------------

DROP TABLE IF EXISTS User;

-- La table User étant créée de cette manière, 
-- l'appli ne fonctionne pas
-- CREATE TABLE IF NOT EXISTS User (
--   id              INT           NOT NULL
-- , username        VARCHAR(64)   NOT NULL
-- , email           VARCHAR(120)  NOT NULL
-- , password_hash   VARCHAR(128)  NOT NULL
-- , CONSTRAINT pk_user PRIMARY KEY (id)
-- , CONSTRAINT un_user_mail UNIQUE (email)
-- );

-- Créée ainsi, l'appli fonctionne
CREATE TABLE user (
  id 		INTEGER NOT NULL
, username 	VARCHAR(64)
, email 	VARCHAR(120)
, role_id 	INT
, password	VARCHAR(255)
, active 	BOOLEAN
, PRIMARY KEY (id)
, CONSTRAINT fk_role_user
    FOREIGN KEY (role_id)
    REFERENCES Role(id)
);
CREATE UNIQUE INDEX ix_user_email ON user (email);
CREATE UNIQUE INDEX ix_user_username ON user (username);


-- -----------------------------------------------------
-- Table E2PN.Material
-- -----------------------------------------------------
DROP TABLE IF EXISTS "roles_users";
CREATE TABLE "roles_users" (
  id		INTEGER NOT NULL
, user_id	INT
, role_id 	INT
);

-- -----------------------------------------------------
-- Table E2PN.Material
-- 
-- Temporary adding id_place; will be dropped when Stored
-- association will be implemented.
-- -----------------------------------------------------
DROP TABLE IF EXISTS Material;
CREATE TABLE Material (
  id			INTEGER NOT NULL
, reference		CHAR(15) NOT NULL
, type			INT NOT NULL DEFAULT 1
, status		VARCHAR(45) NOT NULL DEFAULT 'inconnu'
, id_brand		INT
, comment		VARCHAR(150)
, serial_id		CHAR(35)
, added_on		DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
, inventory_date	VARCHAR(15)
, id_owner		INT
, id_place		INT
, model		    VARCHAR(15)
, qrcode_path	VARCHAR(250) UNIQUE
, last_login    DATETIME

, CONSTRAINT "pk_material" PRIMARY KEY("id")
, CONSTRAINT "fk_material_place"
	FOREIGN KEY("id_place")
	REFERENCES "Place"("id")
, CONSTRAINT "fk_material_owner"
	FOREIGN KEY("id_owner")
	REFERENCES "Owner"("id_owner")
, CONSTRAINT "fk_material_type"
	FOREIGN KEY("type")
	REFERENCES "Type"("id_type")
, CONSTRAINT "fk_material_brand"
	FOREIGN KEY("id_brand")
	REFERENCES "Brand"("id_brand")
, CONSTRAINT "ck_status"
	CHECK(status IN ('inconnu','défectueux','défaillant','fonctionnel'))
);

-- -----------------------------------------------------
-- Table E2PN.Owner
-- -----------------------------------------------------
DROP TABLE IF EXISTS Owner;
CREATE TABLE Owner (
	id_owner	INTEGER PRIMARY KEY AUTOINCREMENT
,	name		VARCHAR(15)
);

-- -----------------------------------------------------
-- Table E2PN.Place
-- -----------------------------------------------------
DROP TABLE IF EXISTS Place;
CREATE TABLE IF NOT EXISTS Place (
  id         INT       NOT NULL
, building   CHAR(10)   NOT NULL DEFAULT 'Bat.100'
, room       CHAR(25)   NOT NULL DEFAULT 'réserve'
, CONSTRAINT pk_place PRIMARY KEY (id)
, CONSTRAINT ck_place_room CHECK (
    room IN (
      'réserve'
    , 'réparation'
    , 'salle de manip 1'
    , 'salle de manip 2'
    )
  )
);


-- -----------------------------------------------------
-- Table E2PN.Stored
-- -----------------------------------------------------
DROP TABLE IF EXISTS Stored;
CREATE TABLE IF NOT EXISTS Stored (
  id_material INT       NOT NULL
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


-- -----------------------------------------------------
-- Table E2PN.Comment
-- -----------------------------------------------------
DROP TABLE IF EXISTS Comment;
CREATE TABLE IF NOT EXISTS Comment (
  id            INT       NOT NULL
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


-- -----------------------------------------------------
-- Table E2PN.Repair
-- -----------------------------------------------------
DROP TABLE IF EXISTS Repair;
CREATE TABLE IF NOT EXISTS Repair (
  id            INT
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


-- -----------------------------------------------------
-- Table E2PN.Brand
-- 
-- Brand is a values list for Material
-- -----------------------------------------------------
DROP TABLE IF EXISTS Brand;
CREATE TABLE IF NOT EXISTS Brand (
  id_brand    INT
, name        CHAR(20)  NOT NULL DEFAULT ''
, CONSTRAINT pk_brand PRIMARY KEY (id_brand)
);


-- -----------------------------------------------------
-- Table E2PN.Type
-- 
-- Type table is used to manage 'type' and 'specification'
-- material's attributs.
-- Specification is a hierarchical subtype.
-- -----------------------------------------------------
DROP TABLE IF EXISTS Type;
CREATE TABLE IF NOT EXISTS Type (
  id_type     INT
, name        CHAR(20)  NOT NULL DEFAULT ''
, subtype_of  INT
, CONSTRAINT pk_type PRIMARY KEY (id_type)
);


-- -----------------------------------------------------
-- View E2PN.Type_view
-- 
-- This view shows the type hierarchy 
-- and gives all specifications
-- -----------------------------------------------------
DROP VIEW IF EXISTS Type_view;
CREATE VIEW IF NOT EXISTS Type_view AS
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
    subtype_of IS NOT NULL
;
