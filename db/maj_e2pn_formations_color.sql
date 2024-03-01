ALTER TABLE Formation
	 ADD COLUMN color CHAR(255);

UPDATE Formation
SET colot = "#FF3333"
WHERE Formation.id = 1;

UPDATE Formation
SET colot = "#83FF33"
WHERE Formation.id = 2;

UPDATE Formation
SET colot = "#FF33FF"
WHERE Formation.id = 3;
