with 

source_order_items as (
    select
       *
    from
        {{ ref('stg_order_items') }} 
), 

source_orders as (
    select
        *
    from
        {{ ref('stg_orders') }} 
),

source_products as (
    select
        *
    from
        {{ ref('stg_products') }} 
), 

joined_data as (
    select 
        oi.*,
        o.customer_id,
        o.order_date,
        o.sales_channel,
        o.order_status,
        p.product_name,
        p.category,
        p.brand,
        p.unit_cost,
        p.retail_price

    from source_order_items as oi 
    left join source_orders as o
        on oi.order_id = o.order_id
    left join source_products as p
        on oi.product_id = p.product_id
), 

calculated as (
    select 
        *,
        cast(
            quantity * unit_selling_price
            as decimal(12, 2)) as gross_line_sales,
        cast(
            (quantity * unit_selling_price) - discount_amount
            as decimal(12, 2)) as net_line_sales,
        cast(
            quantity * unit_cost 
            as decimal(12, 2)) as cost_of_goods_sold

    from joined_data
)

select 
    *, 
    cast(
        net_line_sales - cost_of_goods_sold
        as decimal(12, 2)) as gross_profit,
    round(
        ( net_line_sales - cost_of_goods_sold) / nullif(net_line_sales, 0) * 100, 2
    ) as gross_margin_pct

from calculated