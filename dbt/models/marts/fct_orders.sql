{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='order_id',
    partition_by={'field': 'purchase_date', 'data_type': 'date'},
    cluster_by=['order_status']
) }}

select
    order_id,
    customer_unique_id,
    order_status,
    order_status = 'delivered'  as is_delivered,
    purchase_date,
    purchased_at,
    delivered_at,
    estimated_delivery_at,
    items_count,
    items_revenue,
    freight_value,
    payment_value,
    avg_review_score,
    delivery_days,
    delivery_delay_days,
    is_late
from {{ ref('int_orders_enriched') }}

{% if is_incremental() %}
-- 3-day lookback: orders change status after purchase, so we reprocess recent days
-- and let MERGE update existing rows instead of creating duplicates.
where purchase_date >= date_sub((select max(purchase_date) from {{ this }}), interval 3 day)
{% endif %}