
-- Æw 1A
select lpad('-',2*(level-1),'|-') || t.owner||'.'||t.type_name||' (FINAL:'||t.final||
', INSTANTIABLE:'||t.instantiable||', ATTRIBUTES:'||t.attributes||', METHODS:'||t.methods||')'
from all_types t
start with t.type_name = 'ST_GEOMETRY'
connect by prior t.type_name = t.supertype_name
 and prior t.owner = t.owner;

-- Æw 1B
select distinct m.method_name
from all_type_methods m
where m.type_name like 'ST_POLYGON'
and m.owner = 'MDSYS'
order by 1;

-- Æw 1C
CREATE TABLE myst_major_cities (
    fips_cntry VARCHAR2(2),
    city_name VARCHAR2(40),
    stgeom ST_POINT
);

-- Æw 1D
INSERT INTO myst_major_cities 
SELECT fips_cntry, city_name, TREAT(ST_POINT.FROM_SDO_GEOM(geom) AS ST_POINT)
FROM ztpd.major_cities;
COMMIT;

-- -------------------------------------------------------------------------

-- Æw 2A
INSERT INTO myst_major_cities VALUES (
    'PL', 
    'Szczyrk', 
    ST_POINT(19.036107, 49.718655, 8307)
);
COMMIT;

-- -------------------------------------------------------------------------

-- Æw 3A
CREATE TABLE myst_country_boundaries (
    fips_cntry VARCHAR2(2),
    cntry_name VARCHAR2(40),
    stgeom ST_GEOMETRY
);

-- Æw 3B
INSERT INTO myst_country_boundaries 
SELECT fips_cntry, cntry_name, ST_GEOMETRY.FROM_SDO_GEOM(geom)
FROM ztpd.country_boundaries;
COMMIT;

--ÆW 3C
SELECT b.stgeom.ST_GEOMETRYTYPE() AS typ_obiektu, COUNT(*) AS ile
FROM myst_country_boundaries b
GROUP BY b.stgeom.ST_GEOMETRYTYPE();

-- Æw 3D
SELECT b.stgeom.ST_ISSIMPLE() 
FROM myst_country_boundaries b;

-- DROP TABLE myst_country_boundaries;

-- -------------------------------------------------------------------------

-- Æw 4A
SELECT b.cntry_name, COUNT(*)
FROM myst_country_boundaries b, myst_major_cities c
WHERE b.stgeom.ST_CONTAINS(c.stgeom) = 1
GROUP BY b.cntry_name;

-- Æw 4B
SELECT a.cntry_name AS a_name, b.cntry_name AS b_name
FROM myst_country_boundaries a, myst_country_boundaries b
WHERE b.cntry_name = 'Czech Republic'
AND a.stgeom.ST_TOUCHES(b.stgeom) = 1;

-- Æw 4C
SELECT DISTINCT b.cntry_name, r.name
FROM myst_country_boundaries b, ztpd.rivers r
WHERE b.cntry_name = 'Czech Republic'
AND b.stgeom.ST_CROSSES(ST_LINESTRING(r.geom)) = 1;

-- Æw 4D
SELECT TREAT(a.stgeom.ST_UNION(b.stgeom) AS ST_POLYGON).ST_AREA() AS powierzchnia
FROM myst_country_boundaries a, myst_country_boundaries b
WHERE a.cntry_name = 'Czech Republic' 
AND b.cntry_name = 'Slovakia';

-- Æw 4E
SELECT a.stgeom.ST_DIFFERENCE(TREAT(ST_POLYGON.FROM_SDO_GEOM(w.geom) AS ST_POLYGON)).ST_GEOMETRYTYPE() AS typ_obiektu,
       a.stgeom.ST_DIFFERENCE(TREAT(ST_POLYGON.FROM_SDO_GEOM(w.geom) AS ST_POLYGON)) AS wegry_bez
FROM myst_country_boundaries a, ztpd.water_bodies w
WHERE a.cntry_name = 'Hungary' 
AND w.name = 'Balaton';

-- -------------------------------------------------------------------------

-- Æw 5AD
SELECT b.cntry_name AS a_name, COUNT(*) 
FROM myst_country_boundaries b, myst_major_cities c
WHERE b.cntry_name = 'Poland' 
AND SDO_WITHIN_DISTANCE(c.stgeom, b.stgeom, 'distance=100 unit=km') = 'TRUE'
GROUP BY b.cntry_name;

-- Æw 5B
INSERT INTO user_sdo_geom_metadata (table_name, column_name, diminfo, srid)
VALUES (
    'MYST_MAJOR_CITIES',
    'STGEOM',
    SDO_DIM_ARRAY(
        SDO_DIM_ELEMENT('X', -180, 180, 0.05),
        SDO_DIM_ELEMENT('Y', -90, 90, 0.05)
    ),
    8307
);

INSERT INTO user_sdo_geom_metadata (table_name, column_name, diminfo, srid)
VALUES (
    'MYST_COUNTRY_BOUNDARIES',
    'STGEOM',
    SDO_DIM_ARRAY(
        SDO_DIM_ELEMENT('X', -180, 180, 0.05),
        SDO_DIM_ELEMENT('Y', -90, 90, 0.05)
    ),
    8307
);
COMMIT;

-- Æw 5C
CREATE INDEX myst_major_cities_idx ON myst_major_cities(stgeom) INDEXTYPE IS MDSYS.SPATIAL_INDEX_V2;
CREATE INDEX myst_country_bnd_idx ON myst_country_boundaries(stgeom) INDEXTYPE IS MDSYS.SPATIAL_INDEX_V2;