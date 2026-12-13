--Q1: which categories drive revenue
select
    d.year_month,
    p.category_name,
    count(distinct i.order_id)   as orders_count,
    count(*)                     as items_sold,
    sum(i.price)                 as revenue
from {{ ref('fct_order_items') }} as i
join {{ ref('dim_products') }} as p on i.product_id = p.product_id
join {{ ref('dim_date') }}     as d on i.purchase_date = d.date_day
where i.order_status = 'delivered'
group by d.year_month, p.category_name