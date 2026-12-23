with 

source as (

    select * from {{ source('stream_games', 'recommendations') }}

),

renamed as (

    select
        app_id,
        helpful,
        funny,
        date,
        is_recommended,
        hours,
        user_id,
        review_id

    from source

)

select * from renamed