{{ config(materialized='table') }}

SELECT
  CASE
    WHEN win AND NOT mac AND NOT linux THEN 'Sadece Windows'
    WHEN win AND mac AND linux THEN 'Windows+Mac+Linux'
    WHEN win AND mac AND NOT linux THEN 'Windows+Mac'
    WHEN win AND NOT mac AND linux THEN 'Windows+Linux'
    WHEN NOT win AND mac AND NOT linux THEN 'Sadece Mac'
    WHEN NOT win AND NOT mac AND linux THEN 'Sadece Linux'
    WHEN NOT win AND mac AND linux THEN 'Mac+Linux'
    ELSE 'Diğer'
  END AS platform_kombinasyonu,
  COUNT(*) AS oyun_sayisi,
  ROUND(AVG(price_final), 2) AS ortalama_fiyat,
  ROUND(AVG(positive_ratio), 2) AS ortalama_olumlu_oran,
  APPROX_QUANTILES(positive_ratio, 2)[OFFSET(1)] AS medyan_olumlu_oran,
  SUM(user_reviews) AS toplam_yorum_sayisi,
  ROUND(AVG(user_reviews), 2) AS ortalama_yorum_sayisi,
  APPROX_QUANTILES(user_reviews, 2)[OFFSET(1)] AS medyan_yorum
FROM {{ ref('SNT_temiz_oyunlar') }} AS g
GROUP BY platform_kombinasyonu
ORDER BY oyun_sayisi DESC