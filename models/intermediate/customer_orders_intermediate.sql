with orders as (

    select * from {{ ref('stg_orders') }}

),

customers as (

    select * from {{ ref('stg_customers') }}

)

select
    o.order_id,
    o.ordered_at,
    o.store_id,

    c.customer_id,
    c.name as customer_name

from orders o
left join customers c
    on o.customer_id = c.customer_id