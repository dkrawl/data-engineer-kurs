-- Zamenite dbt_ime imenom svoje dbt šeme.
{{config (materialized='ephemeral')}}

SELECT DISTINCT
  delivery_id, courier_id, pickup_datetime, dropoff_datetime, package_count,
  CAST(replace(delivery_fee, ',', '.') AS DOUBLE) AS delivery_fee,
  CAST(delivery_distance AS DOUBLE) AS delivery_distance, pickup_location_id, dropoff_location_id,
  payment_type, handling_fee, extra_fee, order_value,
  (unix_timestamp(dropoff_datetime) - unix_timestamp(pickup_datetime)) / 60 AS trajanje_min
FROM {{ source('raw', 'raw_dostave') }}
WHERE (package_count IS NULL OR CAST(package_count AS DOUBLE) > 0)
  AND CAST(replace(delivery_fee, ',', '.') AS DOUBLE) >= 0
  AND CAST(delivery_distance AS DOUBLE) > 0 AND CAST(delivery_distance AS DOUBLE) <= 100
  AND dropoff_datetime > pickup_datetime

