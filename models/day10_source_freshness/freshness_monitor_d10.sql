with source as
(
    select * from {{ ref('source_orders') }}
),
monitor as
(
    select
        'source_orders' as source_name,
        max(loaded_at) as last_loaded_at,
        current_timestamp as last_checked_at,
        datediff('hour', max(loaded_at), current_timestamp) as hours_since_load
    from source
)
select * from monitor