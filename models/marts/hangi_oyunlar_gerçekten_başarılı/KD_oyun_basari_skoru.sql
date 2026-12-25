WITH agirlikli_yorumlar AS (
    SELECT
        app_id,
        -- Her yoruma oynanma süresine göre ağırlık veriyoruz
        CASE
            WHEN hours < 2 THEN 0.5
            WHEN hours < 20 THEN 1.0
            WHEN hours < 100 THEN 1.5
            ELSE 2.0
        END AS saat_agirligi,
        is_recommended
    FROM {{ ref('yorum_detay') }}
),

oyun_bazli_memnuniyet AS (
    SELECT
        app_id,
        COUNT(*) AS detayli_yorum_sayisi,
        -- Ağırlıklı olumlu oran (0 ile 100 arasında)
        ROUND(
            SAFE_DIVIDE(
                SUM(CASE WHEN is_recommended THEN saat_agirligi ELSE 0 END),
                SUM(saat_agirligi)
            ) * 100,
        2) AS agirlikli_olumlu_oran
    FROM agirlikli_yorumlar
    GROUP BY app_id
)

SELECT
    o.app_id,
    o.title,
    o.date_release,
    o.price_final,
    o.rating,
    o.win,
    o.mac,
    o.linux,
    o.steam_deck,
    o.user_reviews,
    o.positive_ratio AS ham_olumlu_oran,
    m.agirlikli_olumlu_oran,
    m.detayli_yorum_sayisi,
    -- Gerçek Başarı Skoru = Ağırlıklı Memnuniyet x LOG10(Toplam Yorum Sayısı)
    ROUND(m.agirlikli_olumlu_oran * LOG10(o.user_reviews), 2) AS basari_skoru
FROM {{ ref('SNT_temiz_oyunlar') }} AS o
INNER JOIN oyun_bazli_memnuniyet AS m
    ON o.app_id = m.app_id
WHERE o.user_reviews >= 500
  AND m.detayli_yorum_sayisi >= 100
ORDER BY basari_skoru DESC
