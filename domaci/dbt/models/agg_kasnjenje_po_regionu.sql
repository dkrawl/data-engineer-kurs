{{ config(materialized='view') }}

select
    z.region,
    count(*) as broj_dostava,
    round(100 * avg(f.kasni), 1) as procenat_kasnih,

    sum(case
        when f.payment_type = '1' then 1
        else 0
    end) as placanje_1,

    sum(case
        when f.payment_type = '2' then 1
        else 0
    end) as placanje_2,

    sum(case
        when f.payment_type = '3' then 1
        else 0
    end) as placanje_3,

    sum(case
        when f.trajanje_min > 60 then 1
        else 0
    end) as duze_od_60_min,

    round(avg(f.trajanje_min) / 60, 1) as prosek_trajanja_h

from {{ ref('fact_dostave') }} f
left join {{ ref('dim_zona') }} z
    on f.pickup_zona_key = z.zona_key

group by
    z.region
