{{ config(materialized='table') }}


SELECT

    CASE

        WHEN price_final = 0 THEN 'Ücretsiz Oyun'
        WHEN price_final <= 10 THEN 'Düşük Fiyatlı Oyun'
        WHEN price_final <= 30 THEN 'Orta Fiyatlı Oyun'
        WHEN price_final <= 70 THEN 'Yüksek Fiyatlı Oyun'
        ELSE 'Pahalı Oyun'

    END AS oyun_fiyat_segmenti,


    COUNT(*) AS toplam_oyun_sayisi,

    ROUND(AVG(price_final), 2) AS ortalama_fiyat,

    ROUND(AVG(user_reviews), 0) AS ortalama_inceleme,

    COUNTIF(positive_ratio >= 95) AS gizli_hazine_sayisi,

    ROUND(COUNTIF(positive_ratio >= 95) / COUNT(*) * 100, 1) AS gizli_hazine_orani

FROM {{ ref('SNT_temiz_oyunlar') }}

WHERE user_reviews BETWEEN 100 AND 2000

GROUP BY oyun_fiyat_segmenti