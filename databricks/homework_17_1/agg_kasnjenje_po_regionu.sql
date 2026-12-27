{{ config(materialized='view') }}

-- Jedan red = jedan region

SELECT
    COALESCE(z.region, 'Nepoznat') AS region,
    COUNT(*) AS broj_dostava,
    ROUND(100 * AVG(f.kasni), 1) AS procenat_kasnih,
    SUM(CASE WHEN f.payment_type = '1' THEN 1 ELSE 0 END) AS placanje_1,
    SUM(CASE WHEN f.payment_type = '2' THEN 1 ELSE 0 END) AS placanje_2,
    SUM(CASE WHEN f.payment_type = '3' THEN 1 ELSE 0 END) AS placanje_3,
    SUM(CASE WHEN f.trajanje_min > 60 THEN 1 ELSE 0 END) AS duze_od_60_min,
    ROUND(AVG(f.trajanje_min) / 60, 1) AS prosek_trajanja_h
FROM {{ ref('fact_dostave') }} f
LEFT JOIN {{ ref('dim_zona') }} z ON f.pickup_zona_key = z.zona_key
GROUP BY COALESCE(z.region, 'Nepoznat')