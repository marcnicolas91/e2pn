PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;

ALTER TABLE "Place"
	 ADD COLUMN id_reservation INTEGER;

DROP TABLE IF EXISTS Reservation;
CREATE TABLE "Reservation" (
	"id"	INTEGER NOT NULL UNIQUE,
	"start_date"	DATETIME NOT NULL,
	"end_date"	DATETIME NOT NULL,
	"formation"	VARCHAR(50) NOT NULL,
	"responsable"	VARCHAR(30),
	PRIMARY KEY("id" AUTOINCREMENT)
)

DROP TABLE IF EXISTS Formation;
CREATE TABLE "Formation" (
	"id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL,
	"responsable"	TEXT NOT NULL,
	"status"	TEXT,
	"level"	TEXT,
	PRIMARY KEY("id")
);

DROP TABLE IF EXISTS PlacesReservations;
CREATE TABLE "PlacesReservations" (
	"place_id"	INTEGER,
	"reservation_id"	INTEGER,
	"id"	INTEGER,
	PRIMARY KEY("id"),
	CONSTRAINT "fk_place_reservations" FOREIGN KEY("place_id") REFERENCES "Place"("id"),
	CONSTRAINT "fk_reservation_places" FOREIGN KEY("reservation_id") REFERENCES "Reservation"("id")
)


INSERT INTO Formation VALUES(1,'Physique Nucléaire','Houdy','pérenne','Master 1 ');
INSERT INTO Formation VALUES(2,'Radio détection','Moi','non pérenne','pas de niveau');

COMMIT;
