with stg_order_items as
(
    select * from {{ ref('stg_order_items_d8') }}
),
stg_orders_header as
(
    select * from {{ ref('stg_orders_header_d8') }}
),
order_totals as
(
    select
        order_id,
        sum(unit_price * quantity) as total_price,
        sum(quantity) as total_quantity
    from stg_order_items
    group by order_id
),
final as
(
    select
        ot.order_id,
        customer_id,
        order_date,
        total_quantity,
        total_price,
        shipping_cost,
        total_price + shipping_cost as order_total
    from order_totals as ot
        inner join orders_header as o
            on ot.order_id = o.order_id
)
select * from final