select
    courier_id as sluzba_key,
    naziv,
    obecano_vreme_min,
    round(obecano_vreme_min / 60.0, 1) as obecano_vreme_h
from {{ ref('refined_kurirske_sluzbe') }}
