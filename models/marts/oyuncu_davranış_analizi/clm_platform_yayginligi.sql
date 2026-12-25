{{ config(materialized='table') }}

SELECT
  COUNT(*) AS toplam_oyun_sayisi,
  COUNTIF(win) AS windows_destekleyen,
  ROUND(SAFE_DIVIDE(COUNTIF(win) * 100.0, COUNT(*)), 2) AS windows_yuzde,
  COUNTIF(mac) AS mac_destekleyen,
  ROUND(SAFE_DIVIDE(COUNTIF(mac) * 100.0, COUNT(*)), 2) AS mac_yuzde,
  COUNTIF(linux) AS linux_destekleyen,
  ROUND(SAFE_DIVIDE(COUNTIF(linux) * 100.0, COUNT(*)), 2) AS linux_yuzde
FROM {{ ref('SNT_temiz_oyunlar') }} AS g
