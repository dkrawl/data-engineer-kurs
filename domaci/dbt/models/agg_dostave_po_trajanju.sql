with kategorije_dostave as (
    select
        {{ kategorija_trajanja('trajanje_min') }} as kategorija_trajanja,
        order_value

    from {{ ref('fact_dostave') }}
)
select
    kategorija_trajanja,
    count(*) as broj_dostava,
    sum(order_value) as ukupna_vrednost,
    round(avg(order_value), 2) as prosecna_vrednost

from kategorije_dostave
group by
    kategorija_trajanja
