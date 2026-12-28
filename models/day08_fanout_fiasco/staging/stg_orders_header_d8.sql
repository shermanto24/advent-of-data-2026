with source as
(
    select * from {{ ref('orders_header') }}
)
select * from source