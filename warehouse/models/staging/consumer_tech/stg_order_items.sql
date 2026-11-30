with order_items as (
    select * from {{ ref('raw_order_items') }}
), 
final as (
    select
        CAST(order_item_id AS VARCHAR) AS order_item_id,
        CAST(order_id AS VARCHAR) AS order_id,
        CAST(product_id AS VARCHAR) AS product_id,
        CAST(quantity AS INTEGER) AS quantity,
        CAST(unit_selling_price AS DECIMAL(10,2)) AS unit_selling_price,
        CAST(discount_amount AS DECIMAL(10,2)) AS discount_amount

    from order_items
)

select * from final