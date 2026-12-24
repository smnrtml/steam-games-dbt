{{ config(materialized='table') }}

SELECT
  y.is_recommended AS tavsiye_durumu,
  COUNT(DISTINCT g.app_id) AS benzersiz_oyun_sayisi,
  COUNT(*) AS toplam_inceleme_sayisi,
  ROUND(AVG(y.hours), 2) AS ortalama_oynanma_saati,
  APPROX_QUANTILES(y.hours, 2)[OFFSET(1)] AS medyan_oynanma_saati,
  ROUND(AVG(g.price_final), 2) AS ortalama_fiyat,
  ROUND(AVG(g.positive_ratio), 2) AS ortalama_olumlu_oran
FROM `mindful-server-516509-m4.stream_games.SNT_temiz_oyunlar` AS g
INNER JOIN `mindful-server-516509-m4.stream_games.yorum_detay` AS y
  ON g.app_id = y.app_id
GROUP BY tavsiye_durumu