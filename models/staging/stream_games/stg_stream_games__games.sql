with 

source as (

    select * from {{ source('stream_games', 'games') }}

),

renamed as (

    select
        app_id,
        title,
        date_release,
        win,
        mac,
        linux,
        rating,
        positive_ratio,
        user_reviews,
        price_final,
        price_original,
        discount,
        steam_deck

    from source

)

select * from renamed