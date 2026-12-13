SELECT
    DATE_TRUNC('MONTH', ORDER_DATE) AS REVENUE_MONTH,

    COUNT(DISTINCT CASE
        WHEN STATUS = 'COMPLETED'
        THEN ORDER_ID
    END) AS TOTAL_ORDERS,

    SUM(
        CASE
            WHEN STATUS = 'COMPLETED'
            THEN TOTAL_AMOUNT
            ELSE 0
        END
    ) AS TOTAL_REVENUE

FROM {{ ref('int_order_details') }}

GROUP BY DATE_TRUNC('MONTH', ORDER_DATE)