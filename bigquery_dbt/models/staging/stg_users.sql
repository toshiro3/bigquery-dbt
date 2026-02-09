with source as (
    select * from {{ source('bq_tutorial', 'users') }}
)

select
    user_id,
    name as user_name,
    email,
    age,
    prefecture
from source