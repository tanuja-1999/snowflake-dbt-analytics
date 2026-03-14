# snowflake-dbt-analytics
# End-to-End dbt + Snowflake Analytics Engineering Project

## Project Overview

This project demonstrates a **complete analytics engineering pipeline using dbt and Snowflake**, built using **VSCode and Git**.

The goal of the project is to simulate how modern data teams transform **raw data into analytics-ready datasets** using a layered transformation architecture.

The project showcases how dbt enables:

* modular SQL transformations
* dependency management
* automated data testing
* historical data tracking
* automatic documentation
* version control

This repository follows **industry best practices used in modern data teams**.

---

# Tech Stack

| Tool         | Purpose                       |
| ------------ | ----------------------------- |
| dbt          | Data transformation framework |
| Snowflake    | Cloud data warehouse          |
| Python       | Environment setup             |
| Git & GitHub | Version control               |
| VSCode       | Development environment       |

---

# Project Architecture

This project uses the **modern layered dbt architecture**.

```
Seeds
 ├── customers.csv
 └── orders.csv

        ↓

Sources
 ├── raw_data.customers
 └── raw_data.orders

        ↓

Staging Layer
 ├── stg_customers
 └── stg_orders

        ↓

Intermediate Layer
 └── int_customers

        ↓

Mart Layer
 ├── dim_customers
 └── fct_orders
```

This design separates **raw ingestion, transformations, and final business models**.

---

# Data Warehouse Design

The project implements a **Star Schema**.

```
dim_customers
      ↓
   fct_orders
```

### Dimension Table

`dim_customers`

Contains descriptive attributes about customers.

### Fact Table

`fct_orders`

Contains measurable business events such as order amounts.

This structure is widely used in **analytics warehouses and BI systems**.

---

# Project Structure

```
snowflake_dbt_project
│
├── models
│   ├── staging
│   │   ├── stg_customers.sql
│   │   └── stg_orders.sql
│   │
│   ├── intermediate
│   │   └── int_customers.sql
│   │
│   └── marts
│       ├── dim_customers.sql
│       └── fct_orders.sql
│
├── seeds
│   ├── customers.csv
│   └── orders.csv
│
├── macros
│   └── format_name.sql
│
├── snapshots
│   └── customers_snapshot.sql
│
├── tests
│
├── dbt_project.yml
└── packages.yml
```

---

# Key dbt Concepts Demonstrated

## Seeds

CSV files loaded into Snowflake tables.

```
dbt seed
```

Used for small datasets such as:

* reference tables
* lookup tables
* static datasets

---

## Sources

Defines raw tables used in transformations.

Example:

```
{{ source('raw_data','customers') }}
```

Benefits:

* data lineage
* documentation
* reliability

---

## Staging Layer

The staging layer cleans and standardizes raw data.

Responsibilities:

* rename columns
* standardize formats
* cast data types

Example models:

```
stg_customers
stg_orders
```

---

## Intermediate Layer

Contains business transformation logic.

Example:

```
int_customers
```

Transforms staging data before final models.

---

## Mart Layer

Final analytics tables used by BI tools.

Example:

```
dim_customers
fct_orders
```

These tables are optimized for **analytics and reporting**.

---

# dbt Macros

Reusable SQL logic implemented using Jinja.

Example macro:

```
format_name.sql
```

```
{% macro format_name(first_name,last_name) %}
    {{ first_name }} || ' ' || {{ last_name }}
{% endmacro %}
```

Benefits:

* reusable transformations
* cleaner SQL
* improved maintainability

---

# Snapshots

Snapshots track **historical changes in data**.

Command:

```
dbt snapshot
```

Used for:

* Slowly Changing Dimensions (SCD Type-2)
* tracking profile changes
* maintaining historical records

dbt automatically adds metadata columns such as:

```
dbt_valid_from
dbt_valid_to
```

---

# Data Quality Testing

dbt tests ensure data reliability.

Command:

```
dbt test
```

Tests implemented:

* `not_null`
* `unique`
* `relationships`

Example:

```
customer_id must exist in dim_customers
```

These checks prevent bad data from reaching dashboards.

---

# dbt Documentation

dbt automatically generates documentation and lineage graphs.

Commands:

```
dbt docs generate
dbt docs serve
```

This produces a **visual DAG of the transformation pipeline**.

Benefits:

* data discovery
* lineage tracking
* easier debugging

---

# Key dbt Commands Used

| Command           | Purpose                 |
| ----------------- | ----------------------- |
| dbt run           | run models              |
| dbt seed          | load CSV data           |
| dbt test          | run data quality checks |
| dbt snapshot      | capture historical data |
| dbt docs generate | build documentation     |
| dbt docs serve    | view lineage graph      |
| dbt build         | run full pipeline       |
| dbt deps          | install packages        |

---

# How to Run This Project

### 1. Clone Repository

```
git clone <repo-url>
cd snowflake-dbt-analytics
```

### 2. Create Python Environment

```
python -m venv dbt-env
source dbt-env/bin/activate
pip install dbt-snowflake
```

### 3. Configure Snowflake Connection

Update `profiles.yml` with your Snowflake credentials.

### 4. Load Data

```
dbt seed
```

### 5. Run Models

```
dbt run
```

### 6. Run Tests

```
dbt test
```

### 7. Build Documentation

```
dbt docs generate
dbt docs serve
```

---

# Interview Questions & Answers

## What is dbt?

dbt (data build tool) is a transformation framework that allows data teams to transform raw data inside a data warehouse using SQL while managing dependencies, testing, and documentation.

---

## What is the purpose of `ref()`?

`ref()` creates dependencies between dbt models and ensures correct execution order.

Example:

```
{{ ref('stg_customers') }}
```

---

## What is the dbt DAG?

DAG stands for **Directed Acyclic Graph**.

It represents the dependency graph between dbt models.

---

## What is a dbt Seed?

Seeds are CSV files that dbt loads into the warehouse as tables.

---

## What is a dbt Snapshot?

Snapshots capture historical changes in data using Slowly Changing Dimension logic.

---

## What is the difference between Fact and Dimension tables?

| Table Type | Description            |
| ---------- | ---------------------- |
| Fact       | measurable events      |
| Dimension  | descriptive attributes |

Example:

```
Fact Table: fct_orders
Dimension Table: dim_customers
```

---

# Skills Demonstrated

* Data warehouse modeling
* Star schema design
* SQL transformation pipelines
* dbt project architecture
* Snowflake integration
* Data quality testing
* Data lineage documentation
* Version control with Git

---

# Future Improvements

Potential enhancements:

* incremental models
* CI/CD pipelines
* Airflow orchestration
* dbt exposures for dashboards
* data observability tools

---

# Author

Tanuja Kesireddy

Analytics Engineering / Data Engineering Project
