{{ config(materialized='table') }}

SELECT
  CASE
    WHEN win AND NOT mac AND NOT linux THEN 'Sadece Windows'
    WHEN win AND mac AND NOT linux THEN 'Windows+Mac'
    WHEN win AND NOT mac AND linux THEN 'Windows+Linux'
    WHEN win AND mac AND linux THEN 'Windows+Mac+Linux'
    WHEN NOT win AND mac AND NOT linux THEN 'Sadece Mac'
    WHEN NOT win AND NOT mac AND linux THEN 'Sadece Linux'
    WHEN NOT win AND mac AND linux THEN 'Mac+Linux'
    ELSE 'Diğer'
  END AS platform_kombinasyonu,
  COUNT(*) AS oyun_sayisi,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS yuzde
FROM `mindful-server-516509-m4.stream_games.SNT_temiz_oyunlar`
GROUP BY platform_kombinasyonu
ORDER BY oyun_sayisi DESC