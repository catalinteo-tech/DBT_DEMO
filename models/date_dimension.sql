WITH CTE AS (
select 
to_timestamp(STARTED_AT) STARTED_AT,
date(to_timestamp(STARTED_AT)) date_STARTED_AT,
hour(to_timestamp(STARTED_AT) ) hour_started_at,
dayname(to_timestamp(STARTED_AT) ) day_name,

{{day_type('STARTED_AT')}}  AS DAY_TYPE,

{{get_season('STARTED_AT')}} as station_of_the_year

 FROM
{{ source('demo', 'bike') }}
where started_at <> 'started_at'
)

SELECT * FROM CTE