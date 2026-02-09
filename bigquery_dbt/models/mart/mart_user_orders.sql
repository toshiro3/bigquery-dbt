-- models/mart/mart_user_orders.sql
with users as (
    select * from {{ ref('stg_users') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

user_orders as (
    select
        u.user_id,
        u.user_name,
        u.prefecture,
        count(o.order_id) as order_count,
        sum(o.total_amount) as total_spent,
        avg(o.total_amount) as avg_order_amount
    from users u
    left join orders o on u.user_id = o.user_id
    group by u.user_id, u.user_name, u.prefecture
)

select * from user_orders