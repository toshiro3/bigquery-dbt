-- models/mart/mart_daily_access.sql
{{
    config(
        materialized='table',
        partition_by={
            "field": "access_date",
            "data_type": "date",
            "granularity": "month"
        },
        cluster_by=["page_path"]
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