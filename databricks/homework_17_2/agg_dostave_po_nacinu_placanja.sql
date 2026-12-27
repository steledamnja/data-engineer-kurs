{{ config(materialized='view') }}

WITH po_nacinu_placanja AS (
    SELECT
        payment_type,
        COUNT(*) AS broj_dostava,
        ROUND(SUM(order_value), 2) AS ukupna_vrednost,
        ROUND(AVG(order_value), 2) AS prosecna_vrednost_dostave
    FROM {{ ref('fact_dostave') }}
    GROUP BY payment_type
)

SELECT
    payment_type,
    broj_dostava,
    ukupna_vrednost,
    prosecna_vrednost_dostave,
    ROUND(100.0 * broj_dostava / SUM(broj_dostava) OVER (), 2) AS procenat_u_ukupnom_broju
FROM po_nacinu_placanja