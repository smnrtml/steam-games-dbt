{{ config(materialized='table') }}

SELECT 
    *

FROM {{ source('stream_games', 'games') }} AS g

LEFT JOIN {{ source('stream_games', 'gamesjson') }} AS j

  USING (app_id)
