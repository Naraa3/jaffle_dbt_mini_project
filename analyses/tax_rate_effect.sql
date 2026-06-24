select
    round(
        100.0 * sum(tax_amount) / sum(total_amount),
        2
    ) as tax_ratio_pct,
    sum(tax_amount) as total_tax,
    sum(total_amount) as total_revenue
from {{ ref('fact_orders_items') }}