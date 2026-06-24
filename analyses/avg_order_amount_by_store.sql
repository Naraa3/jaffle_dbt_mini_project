select
    s.name as store_name,
    round(avg(order_totals.total_order_amount), 2) as avg_order_amount,
    count(distinct order_totals.order_id) as total_orders

from (

    select
        f.order_id,
        f.store_id,
        sum(f.total_amount) as total_order_amount
    from {{ ref('fact_orders_items') }} f
    group by f.order_id, f.store_id

) order_totals

left join {{ ref('dim_stores') }} s
    on order_totals.store_id = s.store_id

group by s.name
order by avg_order_amount desc