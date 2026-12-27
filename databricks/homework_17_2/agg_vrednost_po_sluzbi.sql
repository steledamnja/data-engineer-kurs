{% set zone = [1, 2, 3] %}

SELECT
    k.naziv AS naziv_sluzbe,
    COUNT(*) AS broj_dostava,
    ROUND(SUM(f.delivery_fee), 2) AS ukupna_vrednost
    {% for zona in zone %}
    , SUM(CASE WHEN f.pickup_zona_key = '{{ zona }}' THEN 1 ELSE 0 END) AS zona_{{ zona }}
    {% endfor %}
FROM {{ ref('fact_dostave') }} AS f
JOIN {{ ref('dim_kurirska_sluzba') }} AS k ON f.sluzba_key = k.sluzba_key
GROUP BY k.sluzba_key, k.naziv