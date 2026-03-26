# my_dbt_project — SCD Type 2 Snapshot on Snowflake

## Project Structure

```
my_dbt_project/
├── dbt_project.yml                  # dbt config
├── profiles.yml                     # Snowflake connection (update credentials)
├── models/
│   ├── staging/
│   │   ├── sources.yml              # points to SOURCE_DB.PUBLIC.CUSTOMERS
│   │   └── stg_customers.sql        # view over source table
│   └── marts/
│       └── dim_customers.sql        # final table with START_DATE/END_DATE/IS_ACTIVE
├── snapshots/
│   └── customers_snapshot.sql       # SCD Type 2 snapshot logic
└── scripts/
    └── setup_workspace.sql          # Run this first in Snowflake
```

## Setup

### 1. Run Snowflake setup
Open `scripts/setup_workspace.sql` in your Snowflake worksheet and run it.

### 2. Update profiles.yml
Replace `<your_account>` and `<your_password>` with your Snowflake details.

### 3. Install dbt
```bash
pip install dbt-snowflake
```

### 4. Test connection
```bash
dbt debug
```

### 5. Run snapshot (first time — T1)
```bash
dbt snapshot
```

### 6. Update source data
```sql
UPDATE SOURCE_DB.PUBLIC.CUSTOMERS SET CITY = 'Bangalore' WHERE CUSTOMER_ID = 1;
```

### 7. Run snapshot again (T2)
```bash
dbt snapshot
```

### 8. Build final model
```bash
dbt run --select dim_customers
```

## Expected Snapshot Output (after T2)

| CUSTOMER_ID | NAME | CITY      | START_DATE | END_DATE | IS_ACTIVE |
|-------------|------|-----------|------------|----------|-----------|
| 1           | Ravi | Chennai   | T1         | T2       | FALSE     |
| 1           | Ravi | Bangalore | T2         | NULL     | TRUE      |
| 2           | Anu  | Mumbai    | T1         | NULL     | TRUE      |
