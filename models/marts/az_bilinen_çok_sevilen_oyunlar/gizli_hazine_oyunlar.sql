{{ config(materialized='table') }}

SELECT

    title,
    positive_ratio,
    user_reviews,
    price_final,

    CASE

        WHEN price_final = 0 THEN 'Ücretsiz Oyun'
        WHEN price_final <= 10 THEN 'Düşük Fiyatlı Oyun'
        WHEN price_final <= 30 THEN 'Orta Fiyatlı Oyun'
        WHEN price_final <= 70 THEN 'Yüksek Fiyatlı Oyun'
        ELSE 'Pahalı Oyun'

    END AS oyun_fiyat_segmenti,

FROM {{ ref('SNT_temiz_oyunlar') }}

WHERE positive_ratio >= 95 AND user_reviews BETWEEN 100 AND 2000

QUALIFY ROW_NUMBER() OVER (
  PARTITION BY oyun_fiyat_segmenti ORDER BY positive_ratio DESC, user_reviews DESC) <= 5