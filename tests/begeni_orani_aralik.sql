SELECT *
FROM {{ ref('SNT_temiz_oyunlar') }}
WHERE positive_ratio NOT BETWEEN 0 AND 100