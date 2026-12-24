{{ config(materialized='table') }}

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