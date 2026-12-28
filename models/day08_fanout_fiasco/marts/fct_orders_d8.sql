with int_orders as
(
    select * from {{ ref('int_orders_d8')}}
)
select * from int_orders