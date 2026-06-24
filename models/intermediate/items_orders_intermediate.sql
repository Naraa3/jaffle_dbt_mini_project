with orders as (

    select * from {{ ref('stg_orders') }}

),

items as (

    select * from {{ ref('stg_items') }}

)

select
    o.order_id,
    o.customer_id,
    o.store_id,
    o.ordered_at,

    i.item_id,
    i.sku

from orders o
left join items i
    on o.order_id = i.order_id