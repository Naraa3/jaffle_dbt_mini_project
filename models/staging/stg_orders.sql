select
    id as order_id,
    customer_id,
    cast(ordered_at as timestamp) as ordered_at,
    store_id
from {{ source('jaffle_shop', 'raw_orders') }}
