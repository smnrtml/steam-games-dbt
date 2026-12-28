{{ config(materialized='table') }}

WITH ozet AS (

  SELECT

    tag AS kategori,

    COUNT(*) AS oyun_sayisi,

    SUM(user_reviews) AS toplam_yorum,

    ROUND(AVG(user_reviews), 0) AS ort_yorum,

    APPROX_QUANTILES(user_reviews, 2)[OFFSET(1)] AS medyan_yorum,

    ROUND(AVG(positive_ratio), 1) AS ort_begeni_orani

  FROM {{ ref('SNT_temiz_oyunlar') }},

  UNNEST(tags) AS tag

  WHERE tag IN (

    'Action', 'Adventure', 'RPG', 'Strategy', 'Simulation',
    'Casual', 'Indie', 'Sports', 'Racing', 'Puzzle',
    'Horror', 'Platformer', 'Shooter'
  )

  GROUP BY kategori
)

SELECT

  *,
  
  IF(medyan_yorum > AVG(medyan_yorum) OVER (), 'Ortalamanın üstü', 'Ortalamanın altı') AS yorum_durumu,

  IF(ort_begeni_orani > AVG(ort_begeni_orani) OVER (), 'Ortalamanın üstü', 'Ortalamanın altı') AS begeni_durumu

FROM ozet