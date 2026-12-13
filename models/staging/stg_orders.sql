SELECT
    ORDER_ID,
    CUSTOMER_ID,
    PRODUCT_ID,
    QUANTITY,
    UPPER(STATUS) AS STATUS,
    ORDER_DATE

FROM {{ source('shopkart_raw', 'orders') }}