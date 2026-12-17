select
    source_system,
    order_id,
    quantity,
    unit_price,
    net_amount
from {{ ref('fact_sales') }}
where net_amount < 0