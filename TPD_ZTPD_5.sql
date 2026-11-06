--灣 1A
CREATE TABLE s6_lrs (
    geom SDO_GEOMETRY
);

--灣 1B
INSERT INTO s6_lrs
SELECT sr.geom
FROM ztpd.streets_and_railroads sr, ztpd.major_cities c
WHERE c.city_name = 'Koszalin'
AND SDO_WITHIN_DISTANCE(sr.geom, c.geom, 'distance=10 unit=km') = 'TRUE';
COMMIT;

--灣 1C
SELECT SDO_GEOM.SDO_LENGTH(geom, 0.05, 'unit=km') AS distance, SDO_UTIL.GETNUMVERTICES(geom) AS st_numpoints
FROM s6_lrs;

--灣 1D
UPDATE s6_lrs
SET geom = SDO_LRS.CONVERT_TO_LRS_GEOM(geom, 0, SDO_GEOM.SDO_LENGTH(geom, 0.05, 'unit=km'));
COMMIT;

--灣 1E
INSERT INTO user_sdo_geom_metadata (table_name, column_name, diminfo, srid)
VALUES (
    'S6_LRS',
    'GEOM',
    SDO_DIM_ARRAY(
        SDO_DIM_ELEMENT('X', -180, 180, 0.05),
        SDO_DIM_ELEMENT('Y', -90, 90, 0.05),
        SDO_DIM_ELEMENT('M', 0, 300, 0.05)
    ),
    8307
);
COMMIT;

--灣 1F
CREATE INDEX s6_lrs_idx ON s6_lrs(geom) INDEXTYPE IS MDSYS.SPATIAL_INDEX_V2;

-- ------------------------------------------------------------------------------------

--灣 2A
SELECT SDO_LRS.VALID_MEASURE(geom, 500) AS valid_500
FROM s6_lrs;

--灣 2B
SELECT SDO_LRS.GEOM_SEGMENT_END_PT(geom) AS end_pt
FROM s6_lrs;

--灣 2C
SELECT SDO_LRS.LOCATE_PT(geom, 150) AS km150
FROM s6_lrs;

--灣 2D
SELECT SDO_LRS.CLIP_GEOM_SEGMENT(geom, 120, 160) AS clipped
FROM s6_lrs;

--灣 2E
SELECT SDO_LRS.GET_NEXT_SHAPE_PT(l.geom, SDO_LRS.GET_MEASURE(SDO_LRS.PROJECT_PT(l.geom, c.geom))) AS wjazd_na_s6
FROM s6_lrs l, ztpd.major_cities c
WHERE c.city_name = 'Slupsk';

--灣 2F
SELECT SDO_GEOM.SDO_LENGTH(SDO_LRS.OFFSET_GEOM_SEGMENT(geom, 50, 200, 50, 0.05, 'unit=m'), 0.05, 'unit=km') AS koszt
FROM s6_lrs;