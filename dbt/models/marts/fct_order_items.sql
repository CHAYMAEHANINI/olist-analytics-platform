select
    i.order_item_key,
    i.order_id,
    i.order_item_id,
    i.product_id,
    i.seller_id,
    o.purchase_date,
    o.order_status,
    i.price,
    i.freight_value
from {{ ref('stg_order_items') }} as i
join {{ ref('int_orders_enriched') }} as o on i.order_id = o.order_id