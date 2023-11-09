-- E2PN database schema on Sun Nov  5 21:37:16 CET 2023
--
-- File got with hereafter commands:
-- 
-- echo "PRAGMA foreign_keys=OFF;\nBEGIN TRANSACTION;" \
--    >> schema.sql
-- sqlite3 e2pn.db .schema | \
--    sed -e '/^CREATE TABLE/{x;p;x;}' \
--        -e '/^CREATE VIEW/{x;p;x;}' \
--    >> schema.sql
-- echo "\nCOMMIT;" \
--    >> schema.sql
-- 
PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;

CREATE TABLE Owner (
	id_owner	INTEGER PRIMARY KEY AUTOINCREMENT
,	name	VARCHAR(15)
);

CREATE TABLE sqlite_sequence(name,seq);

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
	"room"	CHAR(25) DEFAULT 'réserve', id_reservation INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "role" (
	"id"	INTEGER,
	"name"	VARCHAR,
	"description"	VARCHAR
, permissions VARCHAR, update_datetime DATETIME);

CREATE TABLE IF NOT EXISTS "Type" (
	"id_type"	INTEGER,
	"name"	CHAR(20) NOT NULL DEFAULT '',
	"subtype_of"	INT, ref_prefix CHAR(12) DEFAULT NULL,
	CONSTRAINT "pk_type" PRIMARY KEY("id_type")
);

CREATE TABLE IF NOT EXISTS "Comment" (
            id    INTEGER NOT NULL,
            id_material   INT NOT NULL,
            comment_txt   TEXT NOT NULL,
            ens_name      CHAR(25),
            ens_mail      CHAR(45),
            status        CHAR(15) NOT NULL DEFAULT '',
            added_on      DATE NOT NULL DEFAULT '2022-01-01',
            CONSTRAINT fk_comment_material FOREIGN KEY(id_material) REFERENCES Material(id),
            CONSTRAINT ck_comment_status CHECK (status IN ('en attente', 'validé', 'archivé')),
            CONSTRAINT pk_comment PRIMARY KEY(id)
    );

CREATE VIEW Type_view AS
WITH RECURSIVE Type_hierarchy AS (
  SELECT
    id_type
  , ref_prefix          AS prefix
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
  , Type.ref_prefix
  , Type.name
  , Type.subtype_of
  , SUBSTR(Type_hierarchy.specification || ' / ' || Type.name, 2)
  FROM
    Type INNER JOIN Type_hierarchy
      ON Type.subtype_of = Type_hierarchy.id_type
)
SELECT
  LTRIM(RTRIM(specification, ' / '), '/')  AS specification
FROM
  Type_hierarchy
WHERE
  subtype_of IS NOT NULL
/* Type_view(specification) */;

CREATE VIEW Type_lov AS
  WITH RECURSIVE Type_hierarchy AS (
    SELECT
      id_type
    , ref_prefix          AS prefix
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
    , Type.ref_prefix     AS prefix
    , Type.name
    , Type.subtype_of
    , LTRIM(RTRIM(TRIM(SUBSTR(Type_hierarchy.specification || ' / ' || Type.name, 2)), ' / '), '/') AS specification
    FROM
      Type INNER JOIN Type_hierarchy
        ON Type.subtype_of = Type_hierarchy.id_type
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
/* Type_lov(id_type,prefix,name,subtype_of,specification) */;

CREATE TABLE IF NOT EXISTS "Material" (
	"id"	INTEGER NOT NULL,
	"reference"	CHAR(15),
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

CREATE TABLE IF NOT EXISTS "user" (
  id INTEGER NOT NULL
, username VARCHAR(64)
, email VARCHAR(120)
, role_id INT
, password VARCHAR(255)
, active BOOLEAN
, last_login DATETIME
, previous_login DATETIME
, fs_uniquifier CHAR(255)
, last_login_at DATETIME
, current_login_at DATETIME
, last_login_ip VARCHAR(100)
, current_login_ip VARCHAR(100)
, login_count INTEGER
, confirmed_at DATETIME
, tf_primary_method VARCHAR
, tf_totp_secret VARCHAR(255)
, tf_phone_number VARCHAR(128)
, create_datetime DATETIME
, update_datetime DATETIME
, us_totp_secrets VARCHAR
, us_phone_number VARCHAR(64)
, PRIMARY KEY (id)
, CONSTRAINT fk_role_user
    FOREIGN KEY (role_id)
    REFERENCES "role"(id)
);
CREATE UNIQUE INDEX ix_user_email ON "user" (email);
CREATE UNIQUE INDEX ix_user_username ON "user" (username);

CREATE TABLE IF NOT EXISTS "Reservation" (
	"id"	INTEGER NOT NULL UNIQUE,
	"start_date"	DATETIME NOT NULL,
	"end_date"	DATETIME NOT NULL,
	"formation"	VARCHAR(50) NOT NULL,
	"responsable"	VARCHAR(30),
	PRIMARY KEY("id" AUTOINCREMENT)
);

CREATE TABLE IF NOT EXISTS "Formation" (
	"id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL,
	"responsable"	TEXT NOT NULL,
	"status"	TEXT,
	"level"	TEXT,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "places_reservations" (
	"place_id"	INTEGER,
	"reservation_id"	INTEGER,
	CONSTRAINT fk_place_reservations
    FOREIGN KEY("place_id") REFERENCES "Place"("id"),
	CONSTRAINT fk_reservation_places
    FOREIGN KEY("reservation_id") REFERENCES "Reservation"("id")
);

COMMIT;