{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key=['datum_key', 'payment_type']
    )
}}

select
    datum_key,
    payment_type,
    count(*) as broj_dostava,
    sum(order_value) as ukupna_vrednost,
    round(avg(order_value), 2) as prosecna_vrednost

from {{ ref('fact_dostave') }}

{% if is_incremental() %}
where datum_key >= (
    select max(datum_key) - INTERVAL 1 DAY
    from {{ this }}
)
{% endif %}

group by
    datum_key,
    payment_type
