SELECT
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY,

    SUM(
        CASE
            WHEN STATUS = 'COMPLETED'
            THEN QUANTITY
            ELSE 0
        END
    ) AS TOTAL_QUANTITY_SOLD,

    SUM(
        CASE
            WHEN STATUS = 'COMPLETED'
            THEN TOTAL_AMOUNT
            ELSE 0
        END
    ) AS TOTAL_REVENUE

FROM {{ ref('int_order_details') }}

GROUP BY
    PRODUCT_ID,
    PRODUCT_NAME,
    CATEGORY