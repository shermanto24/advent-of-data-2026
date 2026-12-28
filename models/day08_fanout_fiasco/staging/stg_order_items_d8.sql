with source as
(
    select * from {{ ref('order_items') }}
)
select * from source