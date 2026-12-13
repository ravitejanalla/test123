SELECT
    O.ORDER_ID,
    O.ORDER_DATE,
    O.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    C.CITY,

    O.PRODUCT_ID,
    P.PRODUCT_NAME,
    P.CATEGORY,

    O.QUANTITY,
    P.PRICE,

    O.QUANTITY * P.PRICE AS TOTAL_AMOUNT,

    O.STATUS

FROM {{ ref('stg_orders') }} O

LEFT JOIN {{ ref('stg_customers') }} C
    ON O.CUSTOMER_ID = C.CUSTOMER_ID

LEFT JOIN {{ ref('stg_products') }} P
    ON O.PRODUCT_ID = P.PRODUCT_ID