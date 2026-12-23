-- Zamenite dbt_ime imenom svoje dbt šeme.
SELECT courier_id, naziv, obecano_vreme_min FROM {{source('raw', 'raw_kurirske_sluzbe')}}

