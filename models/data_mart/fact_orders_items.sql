with items_orders as (

    select * from {{ ref('items_orders_intermediate') }}

),

store_orders as (

    select * from {{ ref('store_orders_intermediate') }}

),

products as (

    select * from {{ ref('dim_products_supplies') }}

),

enriched as (

    select
        io.order_id,
        io.item_id,
        io.sku,
        io.customer_id,
        io.store_id,
        io.ordered_at,
        io.quantity,

        p.price,
        s.tax_rate

    from items_orders io

    left join store_orders s
        on io.order_id = s.order_id

    left join products p
        on io.sku = p.product_sku

)

select
    order_id,
    item_id,
    sku,
    customer_id,
    store_id,

    quantity,
    price,

    -- calculs business
    (price * quantity) as subtotal,
    (price * quantity) * tax_rate as tax_amount,
    (price * quantity) * (1 + tax_rate) as total_amount,

    cast(ordered_at as date) as order_date

from enriched