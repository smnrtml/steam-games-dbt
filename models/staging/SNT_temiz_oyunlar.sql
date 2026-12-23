{{ config(materialized='table') }}

SELECT 

    *

FROM {{ ref('stg_oyun_detay') }} 

WHERE NOT EXISTS (

  SELECT 1

  FROM UNNEST(tags) AS tag

  WHERE tag IN (

    'Utilities', 'Software', 'Design & Illustration',
    'Animation & Modeling', 'Web Publishing',
    'Audio Production', 'Video Production', 'Photo Editing'
  )
)