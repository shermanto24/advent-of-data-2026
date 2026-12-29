with days as 
(
    select unnest(generate_series(date '2020-01-01', date '2030-12-31', interval 1 day)) as date_day
)
select cast(date_day as date) as date_day
from days