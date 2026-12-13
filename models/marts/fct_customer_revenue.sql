SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY,

    COUNT(DISTINCT ORDER_ID) AS TOTAL_ORDERS,

    SUM(
        CASE
            WHEN STATUS = 'COMPLETED'
            THEN TOTAL_AMOUNT
            ELSE 0
        END
    ) AS TOTAL_REVENUE

FROM {{ ref('int_order_details') }}

GROUP BY
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY