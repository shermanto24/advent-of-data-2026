{{
    config(
        materialized='table',
        contract={'enforced': true}
    )
}}

with source as
(
    select * from {{ ref('contracted_orders') }}
),
contracted_orders as
(
    select
        order_id::integer as order_id,
        customer_id::varchar as customer_id,
        amount::decimal(10, 2) as amount,
        order_date::date as order_date,
        status::varchar as status
    from source
)
select *
from contracted_orders