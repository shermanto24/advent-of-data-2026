with source as
(
    select * from {{ ref('legacy_customers') }}
),
customers as
(
    select
        customer_id as user_id,
        customer_id,
        customer_name,
        email,
        created_at
    from source
)
select * from customers