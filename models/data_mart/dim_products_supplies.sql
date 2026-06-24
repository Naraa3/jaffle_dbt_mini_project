with products as (

    select * from {{ ref('stg_products') }}

),

supplies as (

    select * from {{ ref('stg_supplies') }}

),

supplies_agg as (

    select
        sku as product_sku,
        sum(cost) as supply_cost,
        bool_or(perishable) as is_perishable
    from supplies
    group by sku

)

select
    p.sku as product_sku,
    p.name,
    p.type,
    p.price,

    coalesce(s.supply_cost, 0) as supply_cost,
    coalesce(s.is_perishable, false) as is_perishable

from products p

left join supplies_agg s
    on p.sku = s.product_sku