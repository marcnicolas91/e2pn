PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;

CREATE TABLE "association_table" (
	"place_id"	INTEGER,
	"reservation_id"	INTEGER,
	FOREIGN KEY("place_id") REFERENCES "Place"("id"),
	FOREIGN KEY("reservation_id") REFERENCES "Reservation"("id")
);

COMMIT;
