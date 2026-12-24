{{ config(materialized='table') }}


SELECT

  EXTRACT(YEAR FROM date_release) AS yil,

  COUNTIF(tag = 'Indie') AS indie,

  COUNTIF(tag = 'Action') AS action,

  COUNTIF(tag = 'Adventure') AS adventure,

  COUNTIF(tag = 'RPG') AS rpg,

  COUNTIF(tag = 'Horror') AS horror

FROM {{ ref('SNT_temiz_oyunlar') }},

UNNEST(tags) AS tag

WHERE EXTRACT(YEAR FROM date_release) BETWEEN 2015 AND 2022

GROUP BY yil

ORDER BY yil