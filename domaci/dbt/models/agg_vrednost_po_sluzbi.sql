{% set zone_ids = [1, 2, 3] %}

select
    k.naziv,
    count(*) as broj_dostava,
    sum(f.delivery_fee) as ukupno_naplaceno,

    {% for zona in zone_ids %}
    sum(
        case
            when f.pickup_zona_key = {{ zona }} then 1
            else 0
        end
    ) as zona_{{ zona }}
    {% if not loop.last %},{% endif %}
    {% endfor %}

from {{ ref('fact_dostave') }} f

inner join {{ ref('dim_kurirska_sluzba') }} k
    on f.sluzba_key = k.sluzba_key

group by
    k.sluzba_key,
    k.naziv
