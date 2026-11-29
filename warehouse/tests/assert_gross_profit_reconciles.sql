select
    order_item_id,
    net_line_sales,
    cost_of_goods_sold,
    gross_profit

from {{ ref('fct_sales') }}

where abs(
    gross_profit - (net_line_sales - cost_of_goods_sold)
) > 0.01