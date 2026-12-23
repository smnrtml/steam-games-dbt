{{ config(materialized='table') }}


SELECT

   CASE

        WHEN price_final = 0 THEN 'Ücretsiz Oyun'
        WHEN price_final <= 10 THEN 'Düşük Fiyatlı Oyun'
        WHEN price_final <= 30 THEN 'Orta Fiyatlı Oyun'
        WHEN price_final <= 70 THEN 'Yüksek Fiyatlı Oyun'
        ELSE 'Pahalı Oyun'

    END AS oyun_fiyat_segmenti,

    COUNT(*) AS oyun_sayisi,

    SUM(user_reviews) AS toplam_inceleme_hacmi,

    ROUND(AVG(user_reviews), 0) AS ortalama_inceleme,

    APPROX_QUANTILES(user_reviews, 2)[OFFSET(1)] AS medyan_inceleme

FROM {{ ref('SNT_temiz_oyunlar') }}

GROUP BY oyun_fiyat_segmenti

ORDER BY 
    CASE oyun_fiyat_segmenti
        WHEN 'Ücretsiz Oyun' THEN 1
        WHEN 'Düşük Fiyatlı Oyun' THEN 2
        WHEN 'Orta Fiyatlı Oyun' THEN 3
        WHEN 'Yüksek Fiyatlı Oyun' THEN 4
        WHEN 'Pahalı Oyun' THEN 5
    END