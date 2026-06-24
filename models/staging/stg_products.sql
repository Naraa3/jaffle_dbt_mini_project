select
    sku,
    name,
    type,
    price
from {{ source('jaffle_shop', 'raw_products') }}