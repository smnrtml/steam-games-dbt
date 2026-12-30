{{ config(materialized='table') }}

SELECT
  tag AS tur,
  COUNTIF(EXTRACT(YEAR FROM date_release) = 2015) AS yil_2015,
  COUNTIF(EXTRACT(YEAR FROM date_release) = 2022) AS yil_2022,
  COUNTIF(EXTRACT(YEAR FROM date_release) = 2022)
    - COUNTIF(EXTRACT(YEAR FROM date_release) = 2015) AS artis,
  ROUND(SAFE_DIVIDE(
    COUNTIF(EXTRACT(YEAR FROM date_release) = 2022),
    COUNTIF(EXTRACT(YEAR FROM date_release) = 2015)
  ), 1) AS kat
FROM {{ ref('SNT_temiz_oyunlar') }},
UNNEST(tags) AS tag
WHERE tag IN ('Indie', 'Action', 'Adventure', 'RPG', 'Horror')
GROUP BY tur