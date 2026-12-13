-- In Olist, customer_id is created per order. customer_unique_id identifies the person.
select
    customer_unique_id,
    order_id,
    purchased_at,
    row_number() over (
        partition by customer_unique_id
        order by purchased_at, order_id
    ) as order_sequence
from {{ ref('int_orders_enriched') }}
where order_status = 'delivered'