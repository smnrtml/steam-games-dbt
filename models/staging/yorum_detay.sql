{{ config(materialized='table') }}

SELECT

  r.app_id,
  r.user_id,
  r.date,
  r.hours,
  r.is_recommended,
  u.products,
  u.reviews

FROM {{ source('stream_games', 'recommendations') }} AS r

LEFT JOIN {{ source('stream_games', 'users') }} AS u

  USING (user_id)