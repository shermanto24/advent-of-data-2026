with int_orders as
(
    select * from {{ ref('int_orders_enriched_d14') }}
),
daily_sales as
(
    select
        order_date,
        count(distinct order_id) as order_count,
        count(distinct customer_name) as customer_count,
        sum(order_total) as total_revenue
    from int_orders
    group by order_date
)
select * from daily_sales