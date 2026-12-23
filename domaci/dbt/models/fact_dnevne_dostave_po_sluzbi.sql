{{ config(
    materialized='incremental',
    unique_key=['datum_key', 'sluzba_key']
) }}

select
    f.datum_key,
    f.sluzba_key,
    count(*) as broj_dostava,
    sum(f.kasni) as broj_kasnih,
    round(sum(f.order_value), 2) as ukupna_vrednost,
    round(avg(f.trajanje_min) / 60, 1) as prosek_trajanja_h
from {{ ref('fact_dostave') }} f

{% if is_incremental() %}
    where f.datum_key >= (
        select max(datum_key)
        from {{ this }}
    )
{% endif %}

group by
    f.datum_key,
    f.sluzba_key
