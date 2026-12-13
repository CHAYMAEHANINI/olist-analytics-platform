--Q2: worst sellers
with seller_orders as (
    select seller_id, order_id, sum(price) as revenue
    from {{ ref('fct_order_items') }}
    where order_status = 'delivered'
    group by seller_id, order_id
)

select
    s.seller_id,
    s.state,
    s.city,
    count(*)                              as orders_count,
    sum(so.revenue)                       as revenue,
    avg(o.delivery_delay_days)            as avg_delivery_delay_days,
    avg(cast(o.is_late as int64))         as late_rate,
    avg(o.avg_review_score)               as avg_review_score
from seller_orders as so
join {{ ref('fct_orders') }}  as o on so.order_id = o.order_id
join {{ ref('dim_sellers') }} as s on so.seller_id = s.seller_id
group by s.seller_id, s.state, s.city