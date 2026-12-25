{{ config(materialized='table') }}

WITH joined_data AS (
  SELECT
    g.app_id,
    y.hours,
    CASE
      WHEN g.win = TRUE AND g.mac = FALSE AND g.linux = FALSE THEN 'Sadece Windows'
      WHEN g.win = TRUE AND g.mac = TRUE AND g.linux = TRUE THEN 'Windows+Mac+Linux'
      WHEN g.win = TRUE AND g.mac = TRUE AND g.linux = FALSE THEN 'Windows+Mac'
      WHEN g.win = TRUE AND g.mac = FALSE AND g.linux = TRUE THEN 'Windows+Linux'
      WHEN g.win = FALSE AND g.mac = TRUE AND g.linux = FALSE THEN 'Sadece Mac'
      WHEN g.win = FALSE AND g.mac = FALSE AND g.linux = TRUE THEN 'Sadece Linux'
      WHEN g.win = FALSE AND g.mac = TRUE AND g.linux = TRUE THEN 'Mac+Linux'
      ELSE 'Diğer'
    END AS platform_grubu
  FROM {{ ref('SNT_temiz_oyunlar') }} AS g
INNER JOIN {{ ref('yorum_detay') }} AS y
    ON g.app_id = y.app_id
)

SELECT
  platform_grubu,
  COUNT(DISTINCT app_id) AS benzersiz_oyun_sayisi,
  ROUND(AVG(hours), 2) AS ortalama_oynanma_saati,
  APPROX_QUANTILES(hours, 2)[OFFSET(1)] AS medyan_oynanma_saati
FROM joined_data
GROUP BY platform_grubu
ORDER BY benzersiz_oyun_sayisi DESC