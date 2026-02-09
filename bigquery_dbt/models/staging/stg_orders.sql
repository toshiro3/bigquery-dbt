with source as (
    select * from {{ source('bq_tutorial', 'orders') }}
)

select
    order_id,
    user_id,
    product_name,
    price,
    quantity,
    price * quantity as total_amount
from source