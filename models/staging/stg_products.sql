SELECT
    PRODUCT_ID,
    TRIM(PRODUCT_NAME) AS PRODUCT_NAME,
    TRIM(CATEGORY) AS CATEGORY,
    PRICE

FROM {{ source('shopkart_raw', 'products') }}