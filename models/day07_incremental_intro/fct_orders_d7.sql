{{
    config(
        materialized='incremental',
        unique_key='order_id'
    )
}}

select *
from {{ ref('raw_orders_large') }}

{% if is_incremental() %}
    where received_at >= (
        select max(received_at) - interval '3 days'
        from {{ this }}
    )
{% endif %}