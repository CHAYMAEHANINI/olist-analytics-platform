{{ config(severity='warn') }}

-- Delivered orders where payments differ from items + freight by more than 1 BRL
select
    order_id,
    payment_value,
    items_revenue + freight_value as expected_value
from {{ ref('fct_orders') }}
where is_delivered
  and items_count > 0
  and abs(payment_value - (items_revenue + freight_value)) > 1