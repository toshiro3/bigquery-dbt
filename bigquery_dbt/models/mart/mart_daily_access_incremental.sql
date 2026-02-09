-- models/mart/mart_daily_access_incremental.sql
{{
    config(
        materialized='incremental',
        partition_by={
            "field": "access_date",
            "data_type": "date",
            "granularity": "month"
        },
        cluster_by=["page_path"],
        incremental_strategy='insert_overwrite'
    )
}}

with source as (
    select * from {{ ref('daily_access_summary') }}
)

select
    cast(access_date as date) as access_date,
    user_id,
    page_path,
    page_views,
    unique_visitors
from source

{% if is_incremental() %}
where access_date > (select max(access_date) from {{ this }})
{% endif %}