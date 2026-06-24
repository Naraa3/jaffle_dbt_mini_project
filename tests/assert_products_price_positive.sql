select *
from {{ ref('dim_products_supplies') }}
where price <= 0