# etl-dbt-demo

Independent dbt-core + dbt-postgres transformations repository for the DIY ETL Auto-Remediation demo.

## Layers
- `models/staging/`: `stg_customers`, `stg_orders`, `stg_payments` (views + data quality tests)
- `models/intermediate/`: `int_order_payments` (view)
- `models/marts/`: `fct_orders`, `dim_customers`, `fct_daily_revenue` (tables)

## Warehouse
Targets **Neon Postgres** (`target: neon`, `sslmode: require`) via `NEON_PG_HOST`, `NEON_PG_PORT`, `NEON_PG_USER`, `NEON_PG_PASSWORD`, `NEON_PG_DB`.
