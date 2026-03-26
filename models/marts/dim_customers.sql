{{ config(materialized='table') }}

SELECT
    CUSTOMER_ID,
    NAME,
    CITY,
    DBT_VALID_FROM  AS START_DATE,
    DBT_VALID_TO    AS END_DATE,
    DBT_IS_CURRENT  AS IS_ACTIVE
FROM {{ ref('customers_snapshot') }}
ORDER BY CUSTOMER_ID, DBT_VALID_FROM
