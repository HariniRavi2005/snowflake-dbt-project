{% snapshot customers_snapshot %}

{{
  config(
    target_database = 'DBT_WORKSPACE_DB',
    target_schema   = 'SNAPSHOTS',
    unique_key      = 'CUSTOMER_ID',
    strategy        = 'check',
    check_cols      = ['CITY'],
  )
}}

SELECT
    CUSTOMER_ID,
    NAME,
    CITY
FROM {{ source('source_db', 'customers') }}

{% endsnapshot %}
