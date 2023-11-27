PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;

CREATE TABLE "PlacesReservations" (
	"place_id"	INTEGER,
	"reservation_id"	INTEGER,
	"id"	INTEGER,
	PRIMARY KEY("id"),
	CONSTRAINT "fk_place_reservations" FOREIGN KEY("place_id") REFERENCES "Place"("id"),
	CONSTRAINT "fk_reservation_places" FOREIGN KEY("reservation_id") REFERENCES "Reservation"("id")
)

COMMIT;
