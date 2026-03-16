{{
  config(
    materialized = 'table'
    )
}}

SELECT 
    flight_id,
    flight_no,
    scheduled_departure,
    scheduled_arrival,
    departure_airport AS departure_airport_id,
    arrival_airport AS arrival_airport_id,
    status,
    aircraft_code AS aircraft_id,
    actual_departure,
    actual_arrival,
    CURRENT_DATE AS load_date
FROM 
    {{ ref('stg_flights__flights') }}