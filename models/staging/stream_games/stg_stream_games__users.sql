with 

source as (

    select * from {{ source('stream_games', 'users') }}

),

renamed as (

    select
        user_id,
        products,
        reviews

    from source

)

select * from renamed