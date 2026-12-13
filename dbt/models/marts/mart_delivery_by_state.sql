--Q2: worst states, computed correctly instead of averaging averages in the dashboard
select
    c.state,
    count(*)                              as orders_count,
    avg(o.delivery_days)                  as avg_delivery_days,
    avg(o.delivery_delay_days)            as avg_delivery_delay_days,
    avg(cast(o.is_late as int64))         as late_rate,
    avg(o.avg_review_score)               as avg_review_score
from {{ ref('fct_orders') }} as o
join {{ ref('dim_customers') }} as c on o.customer_unique_id = c.customer_unique_id
where o.is_delivered and o.delivered_at is not null
group by c.state