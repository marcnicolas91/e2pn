-- E2PN Database
--
-- Script pour rajouter un attribut `ref_prefix` à la table `Type`
--

ALTER TABLE Type 
  ADD ref_prefix CHAR(12) DEFAULT NULL
;
