DECLARE OR REPLACE VARIABLE schema_name STRING
DEFAULT 'dbt_sdamnjanovic';

-- 4A1
DELETE FROM IDENTIFIER('workspace.' || schema_name || '.raw_dostave')
WHERE izvorni_fajl = 'dostave_2024-01-03.csv';

-- 4A2
SELECT datum_key, COUNT(*) AS redova, SUM(broj_dostava) AS dostava
FROM IDENTIFIER('workspace.' || schema_name || '.fact_dnevne_dostave_po_sluzbi')
GROUP BY datum_key
ORDER BY datum_key;

-- 4A3
INSERT INTO IDENTIFIER('workspace.' || schema_name || '.raw_dostave')
SELECT *,
    _metadata.file_name AS izvorni_fajl,
    CURRENT_TIMESTAMP() AS ucitano_u
FROM read_files(
    '/Volumes/workspace/' || schema_name || '/sirovi_fajlovi/dnevno/dostave_2024-01-03.csv',
    format => 'csv',
    header => true,
    inferColumnTypes => false);

-- 4A4
SELECT datum_key, COUNT(*) AS redova, SUM(broj_dostava) AS dostava
FROM IDENTIFIER('workspace.' || schema_name || '.fact_dnevne_dostave_po_sluzbi')
GROUP BY datum_key
ORDER BY datum_key;

-- 4A5
SELECT
    (SELECT SUM(broj_dostava)
     FROM IDENTIFIER('workspace.' || schema_name || '.fact_dnevne_dostave_po_sluzbi'))
     AS u_incremental,
    (SELECT COUNT(*)
     FROM IDENTIFIER('workspace.' || schema_name || '.fact_dostave'))
     AS u_fact_dostave;

-- 4B2
DESCRIBE TABLE EXTENDED
IDENTIFIER('workspace.' || schema_name || '.agg_kasnjenje_po_regionu');

-- 4C
SELECT *
FROM IDENTIFIER('workspace.' || schema_name || '.dim_kurirska_sluzba');