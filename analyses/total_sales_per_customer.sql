select
    c.name as customer_name,
    sum(f.total_amount) as total_sales,
    count(distinct f.order_id) as nb_orders

from {{ ref('fact_orders_items') }} f

left join {{ ref('dim_customers') }} c
    on f.customer_id = c.customer_id

group by c.name
order by total_sales desc