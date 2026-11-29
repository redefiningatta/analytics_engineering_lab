# Warehouse — dbt Analytics Project

This directory contains the dbt project for the fictional NovaHome Analytics Engineering Lab.

The project transforms independently generated synthetic retail data into tested, documented analytical models using dbt Core and DuckDB.

## Project configuration

- **dbt project name:** `analytics_lab`
- **Local target:** DuckDB
- **Profile directory:** `../config`
- **Seed directory:** `seeds/`
- **Model directory:** `models/`
- **Custom test directory:** `tests/`

## Model layers

### Staging

Location: `models/staging/consumer_tech/`

Staging models standardise the raw seed data, including data types, text values and column naming.

- `stg_products`
- `stg_customers`
- `stg_orders`
- `stg_order_items`

### Intermediate

Location: `models/intermediate/`

`int_sales_order_items` joins order items to orders and products, preserving one row per order item. It also calculates transaction-level sales and profitability measures.

### Marts

Location: `models/marts/consumer_tech/`

- `dim_product` — one row per product.
- `dim_customer` — one row per customer.
- `fct_sales` — one row per order item.

## Seeds

The project uses four synthetic CSV files stored in `seeds/consumer_tech/`:

- `raw_products.csv`
- `raw_customers.csv`
- `raw_orders.csv`
- `raw_order_items.csv`

All data and business scenarios are fictional and independently created.

## Tests

Schema tests are defined in the model YAML files. Custom singular SQL tests are stored in `tests/`.

Run all tests:

```bash
dbt test --project-dir warehouse --profiles-dir config
```

Build seeds, models and tests:

```bash
dbt build --project-dir warehouse --profiles-dir config
```

## Documentation

Generate dbt documentation:

```bash
dbt docs generate --project-dir warehouse --profiles-dir config
```

Serve it locally:

```bash
dbt docs serve --project-dir warehouse --profiles-dir config --port 8081
```

## Local development

The DuckDB database and local profile are stored outside the tracked project artefacts. The profile is configured in `config/profiles.yml` at the repository root.

See the root project README for full setup instructions, architecture and current project limitations.

## Independence statement

NovaHome Analytics, Homeora and all associated products, data, business definitions and transformations are fictional. This project is independently created for learning and portfolio demonstration and has no connection to any current or former employer or client.