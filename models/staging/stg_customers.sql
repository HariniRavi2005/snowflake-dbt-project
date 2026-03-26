{{ config(materialized='view') }}

SELECT
    CUSTOMER_ID,
    NAME,
    CITY
FROM {{ source('source_db', 'customers') }}
