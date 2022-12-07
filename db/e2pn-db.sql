-- E2PN database schema
-- 
-- File got with hereafter sqlite commands
-- .once e2pn-db.sql
-- .dump
-- 
PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE user (
  id INTEGER NOT NULL
, username VARCHAR(64)
, email VARCHAR(120)
, role_id INT
, password VARCHAR(255)
, active BOOLEAN
, last_login    DATETIME
, previous_login DATETIME
, PRIMARY KEY (id)
, CONSTRAINT fk_role_user
    FOREIGN KEY (role_id)
    REFERENCES Role(id)
);

CREATE TABLE Owner (
	id_owner	INTEGER PRIMARY KEY AUTOINCREMENT
,	name	VARCHAR(15)
);

CREATE TABLE Stored (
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
CREATE TABLE IF NOT EXISTS "roles_users" (
	"id"	INTEGER PRIMARY KEY AUTOINCREMENT,
	"user_id"	INT,
	"role_id"	INT
);

CREATE TABLE IF NOT EXISTS "Brand" (
	"id_brand"	INTEGER PRIMARY KEY AUTOINCREMENT,
	"name"	CHAR(20) NOT NULL DEFAULT ''
);

CREATE TABLE IF NOT EXISTS "Comment" (
	"id"	INTEGER NOT NULL,
	"id_material"	INT NOT NULL,
	"comment_txt"	TEXT NOT NULL,
	"ens_name"	CHAR(25),
	"ens_mail"	CHAR(45),
	"status"	CHAR(15) NOT NULL DEFAULT '',
	"added_on"	DATE NOT NULL DEFAULT '2022-01-01',
	CONSTRAINT "fk_comment_material" FOREIGN KEY("id_material") REFERENCES "Material"("id"),
	CONSTRAINT "ck_comment_status" CHECK(status IN ('','validé','archivé')),
	CONSTRAINT "pk_comment" PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "Repair" (
	"id"	INTEGER,
	"id_material"	INT NOT NULL,
	"added"	DATE NOT NULL DEFAULT '2022-01-01',
	"repaired"	DATE,
	"status"	CHAR(15) NOT NULL DEFAULT '',
	CONSTRAINT "fk_repair_material" FOREIGN KEY("id_material") REFERENCES "Material"("id"),
	CONSTRAINT "ck_repair_dates" CHECK(added<repaired),
	CONSTRAINT "ck_repair_status" CHECK(status IN ('','en panne','en réparation','réparé')),
	CONSTRAINT "pk_repair" PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "Place" (
	"id"	INTEGER NOT NULL,
	"building"	CHAR(10) DEFAULT 'Bat.100',
	"room"	CHAR(25) DEFAULT 'réserve',
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "Role" (
	"id"	INTEGER,
	"name"	VARCHAR,
	"description"	VARCHAR
);

CREATE TABLE IF NOT EXISTS "Type" (
	"id_type"	INTEGER,
	"name"	CHAR(20) NOT NULL DEFAULT '',
	"subtype_of"	INT,
	CONSTRAINT "pk_type" PRIMARY KEY("id_type")
);

-- Temporary adding Material.id_place; will be dropped
-- when Stored association will be implemented.
CREATE TABLE IF NOT EXISTS "Material" (
	"id"	INTEGER NOT NULL,
	"reference"	CHAR(15) NOT NULL,
	"type"	INT NOT NULL DEFAULT 1,
	"status"	VARCHAR(45) NOT NULL DEFAULT 'inconnu',
	"id_brand"	INT,
	"comment"	VARCHAR(150),
	"serial_id"	CHAR(35),
	"added_on"	DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	"inventory_date"	VARCHAR(15),
	"id_owner"	INT,
	"id_place"	INT,
	"model"	VARCHAR(15),
	"qrcode_path"	VARCHAR(250) UNIQUE,
	CONSTRAINT "ck_status" CHECK(status IN ('inconnu','défectueux','défaillant','fonctionnel')),
	CONSTRAINT "fk_material_brand" FOREIGN KEY("id_brand") REFERENCES "Brand"("id_brand"),
	CONSTRAINT "fk_material_type" FOREIGN KEY("type") REFERENCES "Type"("id_type"),
	CONSTRAINT "fk_material_owner" FOREIGN KEY("id_owner") REFERENCES "Owner"("id_owner"),
	CONSTRAINT "fk_material_place" FOREIGN KEY("id_place") REFERENCES "Place"("id"),
	CONSTRAINT "pk_material" PRIMARY KEY("id")
);

DELETE FROM sqlite_sequence;
INSERT INTO sqlite_sequence VALUES('Owner',8);
INSERT INTO sqlite_sequence VALUES('roles_users',6);
INSERT INTO sqlite_sequence VALUES('Brand',29);
CREATE UNIQUE INDEX ix_user_email ON user (email);
CREATE UNIQUE INDEX ix_user_username ON user (username);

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
    subtype_of IS NOT NULL
;

DROP VIEW Type_lov;
CREATE VIEW Type_lov AS
  WITH RECURSIVE Type_hierarchy AS (
    SELECT
      id_type
    , name                AS name
    , subtype_of
    , CAST(name AS text)  AS specification
    FROM
      Type
    WHERE
      subtype_of IS NULL
    UNION ALL
    SELECT
      Type.id_type
    , Type.name
    , Type.subtype_of
    , LTRIM(RTRIM(TRIM(SUBSTR(Type_hierarchy.specification || ' / ' || Type.name, 2)), ' / '), '/') AS specification
    FROM
      Type INNER JOIN Type_hierarchy
        ON Type.subtype_of = Type_hierarchy.id_type
    WHERE
      Type.name != ''  -- Remove duplicated specification
    )
    SELECT
      id_type
    , name
    , subtype_of
    , TRIM(specification) AS specification
    FROM
      Type_hierarchy
    WHERE
      subtype_of IS NOT NULL  -- Remove the root
    ORDER BY
      specification ASC
;
COMMIT;
