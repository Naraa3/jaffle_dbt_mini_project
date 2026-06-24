with customer_orders as (

    select * from {{ ref('customer_orders_intermediate') }}

),

customer_status as (

    select * from {{ ref('customers_status') }}

)

select
    co.customer_id,
    co.name,
    cs.status,

    co.nb_orders,
    co.first_order_at,
    co.last_order_at

from customer_orders co

left join customer_status cs
    on co.customer_id = cs.customer_id