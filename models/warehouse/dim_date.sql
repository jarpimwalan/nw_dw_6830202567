with date_spine as (
    select date_actual
    from generate_series(
        date '2003-01-01',
        date '2006-12-31',
        interval 1 day
    ) as dates(date_actual)
)

select
    strftime(date_actual, '%Y%m%d')::integer as date_key,
    date_actual,
    extract(year from date_actual)::integer as year,
    extract(quarter from date_actual)::integer as quarter,
    extract(month from date_actual)::integer as month,
    strftime(date_actual, '%B') as month_name,
    extract(day from date_actual)::integer as day,
    extract(isodow from date_actual)::integer as day_of_week,
    strftime(date_actual, '%A') as day_name,
    extract(isodow from date_actual) in (6, 7) as is_weekend,
    current_timestamp as insertion_timestamp
from date_spine
