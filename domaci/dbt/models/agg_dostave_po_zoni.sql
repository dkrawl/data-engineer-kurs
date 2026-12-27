{% set samo_skupi_paketi = true %}
{{
    config(
        materialized='view'
    )
}}

select
    pickup_zona_key as zona_key,
    count(*) as broj_dostava,
    round(avg(order_value), 2) as prosecna_vrednost_dostave,
    round(avg(trajanje_min), 2) as prosecno_trajanje_min

from {{ ref('fact_dostave') }}

{% if samo_skupi_paketi %}
where order_value > 1000
{% endif %}

group by
    pickup_zona_key

