\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE nyanlab_csv_edges (
  item_code text,
  external_id text,
  note text
);
\copy nyanlab_csv_edges FROM 'csv-edges.csv' WITH (FORMAT csv, HEADER true)
SELECT item_code, external_id,
  CASE WHEN note IS NULL THEN 'NULL'
       WHEN note = '' THEN 'EMPTY'
       ELSE note END AS note_value
FROM nyanlab_csv_edges ORDER BY item_code;
DO $$
BEGIN
  IF (SELECT count(*) FROM nyanlab_csv_edges) <> 3
     OR (SELECT count(note) FROM nyanlab_csv_edges) <> 2
     OR (SELECT count(*) FROM nyanlab_csv_edges WHERE note IS NULL) <> 1
     OR (SELECT count(*) FROM nyanlab_csv_edges WHERE note = '') <> 1
     OR NOT EXISTS (SELECT 1 FROM nyanlab_csv_edges WHERE item_code = '000123' AND external_id = '9007199254740993' AND note IS NULL)
     OR NOT EXISTS (SELECT 1 FROM nyanlab_csv_edges WHERE item_code = '000124' AND external_id = '1234567890123456' AND note = '')
     OR NOT EXISTS (SELECT 1 FROM nyanlab_csv_edges WHERE item_code = '000125' AND external_id = '1234567890123457' AND note = 'a,b')
  THEN
    RAISE EXCEPTION 'CSV check failed';
  END IF;
END
$$;
ROLLBACK;
\echo PASS
