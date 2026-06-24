with customer_totals as (

    select
        customer_id,
        sum(total_amount) as total_orders_amount
    from {{ ref('fact_orders_items') }}
    group by customer_id

)

select *
from customer_totals
where total_orders_amount <= 0