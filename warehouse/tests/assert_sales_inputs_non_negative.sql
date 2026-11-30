select
    order_item_id,
    quantity,
    unit_selling_price,
    discount_amount,
    gross_line_sales,
    net_line_sales,
    cost_of_goods_sold

from {{ ref('fct_sales') }}

where
       quantity < 0
    or unit_selling_price < 0
    or discount_amount < 0
    or gross_line_sales < 0
    or net_line_sales < 0
    or cost_of_goods_sold < 0