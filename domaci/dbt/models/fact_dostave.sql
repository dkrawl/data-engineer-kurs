select
    d.delivery_id,
    to_date(d.pickup_datetime) as datum_key,
    d.courier_id as sluzba_key,
    d.pickup_location_id as pickup_zona_key,
    d.dropoff_location_id as dropoff_zona_key,
    d.payment_type,
    d.package_count,
    d.delivery_fee,
    d.delivery_distance,
    cast(d.order_value as double) as order_value,
    d.trajanje_min,
    case
        when d.trajanje_min > k.obecano_vreme_min then 1
        else 0
    end as kasni
from {{ ref('refined_dostave') }} d
left join {{ ref('refined_kurirske_sluzbe') }} k
    on d.courier_id = k.courier_id
