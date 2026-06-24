select
    p.type as category,
    sum(f.total_amount) as total_sales,

    round(
        100.0 * sum(f.total_amount)
        / sum(sum(f.total_amount)) over(),
        1
    ) as pct

from {{ ref('fact_orders_items') }} f

left join {{ ref('dim_products_supplies') }} p
    on f.sku = p.product_sku

group by p.type
order by total_sales desc