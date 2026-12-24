{{ config(materialized='table') }}

SELECT
  CASE
    WHEN win AND NOT mac AND NOT linux THEN 'Sadece Windows'
    WHEN win AND mac AND linux THEN 'Windows+Mac+Linux'
    WHEN win AND mac AND NOT linux THEN 'Windows+Mac'
    WHEN win AND NOT mac AND linux THEN 'Windows+Linux'
    ELSE 'Diğer'
  END AS platform_kombinasyonu,
  COUNT(*) AS oyun_sayisi,
  ROUND(AVG(price_final), 2) AS ortalama_fiyat,
  ROUND(AVG(positive_ratio), 2) AS ortalama_olumlu_oran,
  APPROX_QUANTILES(positive_ratio, 2)[OFFSET(1)] AS medyan_olumlu_oran,
  SUM(user_reviews) AS toplam_yorum_sayisi,
  ROUND(AVG(user_reviews), 2) AS ortalama_yorum_sayisi
FROM `mindful-server-516509-m4.stream_games.SNT_temiz_oyunlar`
GROUP BY platform_kombinasyonu
ORDER BY oyun_sayisi DESC