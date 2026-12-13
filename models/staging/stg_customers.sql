SELECT
    CUSTOMER_ID,
    TRIM(CUSTOMER_NAME) AS CUSTOMER_NAME,
    UPPER(TRIM(CITY)) AS CITY

FROM {{ source('shopkart_raw', 'customers') }}