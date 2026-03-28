{{
  config(
    materialized = 'table'
    )
}}

SELECT
    tf.ticket_no,
    tf.flight_id,
    tf.fare_conditions,
    tf.amount,
    CASE 
        WHEN bp.boarding_no IS NOT NULL THEN 1
        ELSE 0
    END AS boarding_pass_exists,
    bp.boarding_no,
    bp.seat_no,
    CURRENT_DATE AS load_date
FROM
    {{ ref('stg_flights__ticket_flights') }} AS tf
LEFT JOIN {{ ref('stg_flights__boarding_passes') }} AS bp 
    ON tf.ticket_no = bp.ticket_no 
    AND tf.flight_id = bp.flight_id