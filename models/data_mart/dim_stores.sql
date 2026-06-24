select
    store_id,
    name,
    opened_at,
    tax_rate
from {{ ref('stg_stores') }}