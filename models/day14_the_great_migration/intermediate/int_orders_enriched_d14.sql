with stg_orders as
(
    select * from {{ ref('stg_orders_d14') }}
),
orders_enriched as
(
    select
        order_id,
        customer_name,
        product_name,
        quantity,
        unit_price,
        unit_price * quantity as order_total,
        order_date,
        status
    from stg_orders
    where status in ('completed', 'pending')
)
select * from orders_enriched