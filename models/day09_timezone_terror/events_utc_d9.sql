with source as
(
    select * from {{ ref('events_multi_tz') }}
),
events_utc as
(
    select
        event_id,
        user_id,
        event_type,
        event_timestamp as local_timestamp,
        user_timezone,
        (event_timestamp at time zone user_timezone) at time zone 'UTC' as utc_timestamp
    from source
)
select * from events_utc
