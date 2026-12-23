select
    location_id as zona_key,
    zone,
    region
from {{ ref('refined_zone_dostave') }}
