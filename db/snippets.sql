-- snippets.sql
-- 
-- Tests de requêtes pour évaluer le schema E2PN.materials
-- 
-- List of Materials with their (last) booking
-- .width 7 15 10 20 12 15 20
SELECT
  Material.reference  AS 'Ref'
, Stored.who          AS 'By'
, Stored.why          AS 'Why'
, Place.room          AS 'Where'
, Stored.booked_on    AS 'Booked for'
, Material.status     AS 'Status'
, Material.added_on   AS 'Added on'
FROM
  Material 
    INNER JOIN Stored ON Material.id = Stored.id_material
    INNER JOIN Place ON Stored.id_place = Place.id
;


-- List of Materials with type and brand
-- .width 7 30 20 15 20
SELECT
  Material.reference      AS 'Ref'
, Type_view.specification AS 'Type'
, Brand.name              AS 'Brand'
, Material.status         AS 'Status'
, Material.added_on       AS 'Added on'
FROM
  Material 
    INNER JOIN Brand ON Material.id = Brand.id_brand
    INNER JOIN Type_view ON Material.type = Type_view.id_type
;

