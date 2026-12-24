{{ config(materialized='table') }}


SELECT

  CASE

    WHEN discount > 0 THEN 'İndirimli Oyunlar'
    ELSE 'İndirimsiz Oyunlar'

  END AS indirim_durumu,

  COUNT(*) AS oyun_sayisi,

  ROUND(AVG(discount), 1) AS ort_indirim_yuzdesi,

  ROUND(AVG(positive_ratio), 1) AS ort_olumlu_oran,

  ROUND(AVG(user_reviews), 0) AS ort_inceleme_sayisi,

  APPROX_QUANTILES(user_reviews, 2)[OFFSET(1)] AS medyan_inceleme

FROM {{ ref('SNT_temiz_oyunlar') }}

WHERE price_final > 0

GROUP BY indirim_durumu