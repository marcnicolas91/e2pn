PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;

ALTER TABLE "Place"
	 ADD COLUMN id_reservation INTEGER;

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

INSERT INTO Formation VALUES(1,'Physique Nucléaire','Houdy','pérenne','Master 1 ');
INSERT INTO Formation VALUES(2,'Radio détection','Moi','non pérenne','pas de niveau');

COMMIT;
