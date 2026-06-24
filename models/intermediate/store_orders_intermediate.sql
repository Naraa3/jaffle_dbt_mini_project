with orders as (

    select * from {{ ref('stg_orders') }}

),

stores as (

    select * from {{ ref('stg_stores') }}

)

select
    o.order_id,
    o.customer_id,
    o.ordered_at,

    s.store_id,
    s.name as store_name,
    s.tax_rate

from orders o
left join stores s
    on o.store_id = s.store_id