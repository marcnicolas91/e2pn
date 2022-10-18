DROP VIEW IF EXISTS Type_view;
CREATE VIEW Type_view AS
WITH RECURSIVE Type_hierarchy AS (
  SELECT
    id_type
  , name                AS name
  , subtype_of
  , CAST (name AS text) AS specification
  FROM
    Type
  WHERE
    subtype_of IS NULL
  UNION ALL
  SELECT
    Type.id_type
  , Type.name
  , Type.subtype_of
  , SUBSTR(Type_hierarchy.specification || ' / ' || Type.name, 2)
  FROM
    Type INNER JOIN Type_hierarchy
      ON Type.subtype_of = Type_hierarchy.id_type
)
SELECT
  LTRIM(RTRIM(specification, ' / '), '/')  AS specification
FROM
  Type_hierarchy
WHERE
  subtype_of IS NOT NULL
