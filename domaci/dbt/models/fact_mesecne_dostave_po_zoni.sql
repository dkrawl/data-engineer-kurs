{{
    config(
        materialized='incremental',
        unique_key=['mesec_key', 'zona_key']
    )
}}

select
    date_format(f.datum_key, 'yyyy-MM') as mesec_key,
    f.pickup_zona_key as zona_key,
    count(*) as broj_dostava,
    sum(f.delivery_distance) as ukupna_udaljenost_km,
    round(avg(f.delivery_distance), 2) as prosecna_udaljenost_km

from {{ ref('fact_dostave') }} f

{% if is_incremental() %}
where f.datum_key >= (
    select max(to_date(concat(mesec_key, '-01')))
    from {{ this }}
)
{% endif %}

group by
    date_format(f.datum_key, 'yyyy-MM'),
    f.pickup_zona_key
