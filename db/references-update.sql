-- -----------------------------------------------------
-- Schema E2PN
--
-- Mise à jour des préfixes de références de la table Type
--  après ajout de l'attribut `Type.ref_prefix`
-- 
-- Les valeurs sont données par le document Nomenclature.pdf
--  https://gitlab.in2p3.fr/Web-IJCLab/e2pn/-/wikis/database
-- 
-- -----------------------------------------------------

UPDATE Type SET ref_prefix = 'ALIM-HT'   WHERE name = 'ALIMENTATION' OR name LIKE 'HT%';
UPDATE Type SET ref_prefix = 'AMP-DEL'   WHERE name LIKE 'DELAI%';
UPDATE Type SET ref_prefix = 'AMP-QUAD'  WHERE name = 'QUAD';
UPDATE Type SET ref_prefix = 'AMP-SPE'   WHERE name = 'SPECTRO';
UPDATE Type SET ref_prefix = 'AMP-DIV'   WHERE name = 'AMPLI';
UPDATE Type SET ref_prefix = 'ANA-POS'   WHERE name LIKE 'Position%';
UPDATE Type SET ref_prefix = 'ANA-PUL'   WHERE name = 'PULSE SHAPE';
UPDATE Type SET ref_prefix = 'ANA-SCA'   WHERE name LIKE '%SCA' AND subtype_of = 6;
UPDATE Type SET ref_prefix = 'ATTEN'     WHERE name = 'ATTENUATOR' OR subtype_of = 5;
                                         
UPDATE Type SET ref_prefix = 'BL-AND'    WHERE name = 'AND/OR'           AND subtype_of = 6;
UPDATE Type SET ref_prefix = 'BL-COINC'  WHERE name LIKE '%COINC%' AND subtype_of = 6;
UPDATE Type SET ref_prefix = 'BL-GATE'   WHERE name LIKE '%GATE%'        AND subtype_of = 6;
UPDATE Type SET ref_prefix = 'BL-OR'     WHERE name = 'OR'               AND subtype_of = 6;
UPDATE Type SET ref_prefix = 'BL-PROG'   WHERE name = 'PROGRAMMABLE'     AND subtype_of = 6;
                                         
                                         
UPDATE Type SET ref_prefix = 'CA'        WHERE name = 'CABLE' OR subtype_of = 7;
UPDATE Type SET ref_prefix = 'COMP'      WHERE name = 'COMPTEUR';

UPDATE Type SET ref_prefix = 'DEL'       WHERE name = 'DELAY' OR subtype_of = 9;
UPDATE Type SET ref_prefix = 'DEL-BOX'   WHERE name = 'BOX';

UPDATE Type SET ref_prefix = 'DIS-CF'    WHERE name = 'DISCRIMINATOR' OR subtype_of = 10;
UPDATE Type SET ref_prefix = 'DISTR'     WHERE name = 'DISTRIBUTEUR' OR subtype_of = 11;
UPDATE Type SET ref_prefix = 'AN-DIVIS'  WHERE name LIKE 'DIVISEUR%';
UPDATE Type SET ref_prefix = 'FIFO-LIN'  WHERE name = 'FAN-IN FAN-OUT' OR subtype_of = 14;
UPDATE Type SET ref_prefix = 'LIM-DUAL'  WHERE name = 'DUAL LIMITEUR';
                                         
UPDATE Type SET ref_prefix = 'GEN'       WHERE name = 'GENERATEUR';
UPDATE Type SET ref_prefix = 'INV'       WHERE name = 'INVERSEUR' OR subtype_of = 16;
                                         
UPDATE Type SET ref_prefix = 'MEL-AN'    WHERE name = 'ANALOGIQUE' AND subtype_of = 17;
UPDATE Type SET ref_prefix = 'MEL-2F'    WHERE name = 'TRIPLE TWOFLOD MIX';
UPDATE Type SET ref_prefix = 'MULT'      WHERE name = 'MULTIPLICITY LOGIC';
UPDATE Type SET ref_prefix = 'OSC'       WHERE name = 'OSCILLOSCOPE';
                                         
UPDATE Type SET ref_prefix = 'PMT-EMB'   WHERE name = 'EMBASE';
UPDATE Type SET ref_prefix = 'PAMP-JONC' WHERE name = 'PREAMP JONCTION' OR subtype_of = 21;
UPDATE Type SET ref_prefix = 'PUL-STR'   WHERE name = 'PULSE STRETCHER';
UPDATE Type SET ref_prefix = 'SEL-MON'   WHERE name = 'SELECTEUR MONOCAL';

UPDATE Type SET ref_prefix = 'TIM-DIV'   WHERE name = 'TIMING'     OR  subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-CAL'   WHERE name = 'CALIBRATOR' AND subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-DUAL'  WHERE name LIKE 'DUAL%'   AND subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-FILT'  WHERE name LIKE 'FILTER%' AND subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-HORL'  WHERE name = 'HORLOGE'    AND subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-PO'    WHERE name = 'PICK OFF'   AND subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-SCA'   WHERE name = 'SCA'        AND subtype_of = 26;
UPDATE Type SET ref_prefix = 'TIM-TAC'   WHERE name LIKE 'TAC%'    AND subtype_of = 26;

UPDATE Type SET ref_prefix = 'TRAN'      WHERE name = 'TRANSLATEUR' OR subtype_of = 27;
