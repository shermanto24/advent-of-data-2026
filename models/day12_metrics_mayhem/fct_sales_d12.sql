with source as
(
    select * from {{ ref('fct_sales') }}
)
select * from source