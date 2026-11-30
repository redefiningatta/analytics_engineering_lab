with sales as (

    select *
    from {{ ref('int_sales_order_items') }}

),

final as (

    select
        order_item_id,
        order_id,
        customer_id,
        product_id,
        order_date,
        sales_channel,
        order_status,

        quantity,
        unit_selling_price,
        discount_amount,

        gross_line_sales,
        net_line_sales,
        cost_of_goods_sold,
        gross_profit,
        gross_margin_pct

    from sales

)

select * from final