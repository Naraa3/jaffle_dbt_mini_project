select
    id as supply_id,
    name,
    cost,
    perishable
from {{ source('jaffle_shop', 'raw_supplies') }}