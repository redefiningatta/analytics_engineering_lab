select
    order_item_id,
    gross_line_sales,
    discount_amount,
    net_line_sales

from {{ ref('fct_sales') }}

where abs(
    net_line_sales - (gross_line_sales - discount_amount)
) > 0.01