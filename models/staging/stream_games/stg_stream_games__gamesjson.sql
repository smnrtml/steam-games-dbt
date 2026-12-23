with 

source as (

    select * from {{ source('stream_games', 'gamesjson') }}

),

renamed as (

    select
        tags,
        description,
        app_id

    from source

)

select * from renamed