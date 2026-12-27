{{
    config(
        materialized='view'
    )
}}

select
    payment_type,
    count(*) as broj_dostava,
    round(sum(order_value), 2) as ukupna_vrednost,
    round(avg(order_value), 2) as prosecna_vrednost_dostave,
    round(
        100.0 * count(*) / sum(count(*)) over (),
        2
    ) as procenat_u_ukupnom_broju

from {{ ref('fact_dostave') }}

group by
    payment_type

