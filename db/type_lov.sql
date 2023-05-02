-- E2PN Database
--
-- Vue pour permettre l'affichage de la Liste de Valeurs (LOV) des Types de matériels.
--
DROP VIEW IF EXISTS Type_lov;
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
;
