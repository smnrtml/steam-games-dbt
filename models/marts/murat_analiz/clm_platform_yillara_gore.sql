{{ config(materialized='table') }}

SELECT
  EXTRACT(YEAR FROM date_release) AS yil,
  COUNT(*) AS toplam_oyun,
  ROUND(SAFE_DIVIDE(COUNTIF(win AND NOT mac AND NOT linux) * 100.0, COUNT(*)), 2) AS sadece_windows_orani,
  ROUND(SAFE_DIVIDE(COUNTIF(win AND (mac OR linux)) * 100.0, COUNT(*)), 2) AS coklu_platform_orani
FROM `mindful-server-516509-m4.stream_games.SNT_temiz_oyunlar`
WHERE EXTRACT(YEAR FROM date_release) >= 2015
GROUP BY yil
ORDER BY yil ASC