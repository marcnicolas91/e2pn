ALTER TABLE Formation
	 ADD COLUMN color CHAR(255);

UPDATE Formation
SET color = "#FF3333"
WHERE Formation.id = 1;

UPDATE Formation
SET color = "#83FF33"
WHERE Formation.id = 2;

