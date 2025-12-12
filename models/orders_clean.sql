{{config (materialized='table')}}

WITH orders_raw AS (
    SELECT
        order_id,
        customer_id,
        order_ts,
        status,
        item_id,
        qty,
        price,
        currency
    FROM
         DA_DEMO_ECOMM.BRONZE.RAW_ORDERS
)

SELECT
    order_id,
    customer_id,
    order_ts,
    upper(status) as status,
    item_id,
    qty,
    price,
    CASE WHEN upper(currency)='USD' THEN 'INR'END as currency
from orders_raw