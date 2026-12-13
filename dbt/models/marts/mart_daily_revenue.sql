--Q1: daily and monthly revenue
select
    d.date_day,
    d.year_month,
    count(*)                                  as orders_count,
    sum(o.items_revenue)                      as revenue,
    sum(o.freight_value)                      as freight,
    safe_divide(sum(o.items_revenue), count(*)) as avg_order_value
from {{ ref('fct_orders') }} as o
join {{ ref('dim_date') }} as d on d.date_day = o.purchase_date
where o.is_delivered
group by d.date_day, d.year_month