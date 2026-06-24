with customer_spend as (

    select
        customer_id,
        sum(total_amount) as total_spend
    from {{ ref('fact_orders_items') }}
    group by customer_id

),

ranked as (

    select *,
           ntile(5) over (order by total_spend desc) as spend_quintile
    from customer_spend

)

select
    customer_id,
    total_spend
from ranked
where spend_quintile = 1
order by total_spend desc