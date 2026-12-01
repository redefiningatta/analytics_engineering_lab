# Analytics Engineering Lab

An independent portfolio of analytics engineering, data engineering and applied AI projects.

This repository documents practical work in data modelling, transformation, orchestration, data quality, analytics and scalable data platforms. Projects are independently designed and use fictional business scenarios, synthetic data or appropriately attributed public datasets.

## Portfolio projects

### 1. NovaHome — Sales Analytics Warehouse

**Status:** Initial implementation complete - Further development planned

A fictional consumer-products sales analytics warehouse built to demonstrate core analytics engineering practices.

**Technologies:** dbt Core, SQL, DuckDB, YAML, Git

**Focus areas:**
- Dimensional modelling and warehouse architecture
- Staging, intermediate and mart layers
- Fact and dimension tables
- Fact-table grain and analytical relationships
- Data quality tests and financial reconciliations
- Model documentation and lineage

[View project documentation](warehouse/README.md)

### 2. Financial Data Intelligence

**Status:** Planned

An independently developed financial analytics project using public financial and economic datasets.

**Potential data sources:** SEC EDGAR, FRED and CFPB Consumer Complaint Database.

**Planned focus areas:**
- Financial data ingestion and modelling
- Reporting-period and historical data management
- Financial metrics and reconciliations
- Data quality and anomaly detection
- Analytical models for financial performance and trends

**Planned technologies:** Python, SQL, dbt, DuckDB and public APIs.

### 3. Large-Scale Data Engineering Platform

**Status:** Planned

A data engineering project focused on building reliable, scalable ingestion and transformation pipelines using substantial public datasets.

**Planned technologies:** Fivetran, Dagster, Python, Parquet, dbt and cloud data platforms.

**Planned focus areas:**
- ELT architecture and ingestion patterns
- Data orchestration and dependency management
- Incremental processing and partitioning
- Large-volume data processing and performance optimisation
- Pipeline observability, reliability and recovery
- Data validation and reconciliation

The aim is to progressively work with datasets containing millions and eventually hundreds of millions of records.

### 4. AI Data Quality Toolkit

**Status:** Planned

A reusable data intelligence solution combining deterministic Python-based validation with an AI-powered interface.

The project will have two complementary components:

**Python data quality library**
- Automated data profiling
- Schema and data-type inspection
- Missing-value and duplicate analysis
- Key and referential-integrity checks
- Business-rule validation
- Distribution and anomaly monitoring
- Reconciliation and validation reporting
- Candidate dbt test generation

**AI data quality agent**
- Explore datasets using natural language
- Explain profiling and validation results
- Recommend relevant quality checks
- Suggest SQL and dbt tests
- Explain anomalies and potential causes

The AI agent will propose and explain checks, while the deterministic validation engine will execute them and determine pass or fail.

### 5. Sales Forecasting and Demand Analytics

**Status:** Planned

A forecasting project exploring how historical sales data can support demand planning and commercial decision-making.

**Planned technologies:** Python, pandas, SQL, dbt and forecasting libraries.

**Planned focus areas:**
- Time-series exploration
- Feature engineering
- Forecasting models
- Backtesting and evaluation
- Forecast accuracy and performance monitoring
- Integration of forecasting outputs into analytical models

## Engineering principles

Projects in this repository aim to demonstrate:

- Clear and documented data architecture
- Reproducible development environments
- Version-controlled development and code review
- Modular, reusable transformation logic
- Automated testing and data validation
- Reliable orchestration and incremental processing
- Performance-conscious data modelling
- Transparent documentation and business definitions

## Technology roadmap

| Area | Technologies |
|---|---|
| Analytics engineering | dbt Core, SQL |
| Data processing | Python, DuckDB, Parquet |
| Data integration | Fivetran, Python ingestion |
| Orchestration | Dagster |
| Data quality | Python, dbt tests |
| AI and automation | LLMs, AI agents |
| Development practices | Git, GitHub, Docker, CI/CD |
| Cloud platforms | To be explored through future projects |

Technologies listed as planned are learning objectives, not claims of completed project experience.

## Repository structure

The repository is currently organised around the first dbt project. Its structure will evolve as additional projects are developed.

```text
analytics_engineering_lab/
│
├── README.md
│
├── warehouse/
│   ├── README.md
│   ├── dbt_project.yml
│   ├── models/
│   ├── seeds/
│   └── tests/
│
├── requirements.txt
├── .gitignore
└── .vscode/
```

A future structural migration will introduce dedicated project directories and shared reusable components as the portfolio expands.

## Independence and data provenance

All projects are independently developed for learning and portfolio purposes.

Business scenarios and company names are fictional unless explicitly identified as public entities. Public datasets will be attributed to their original providers. No confidential employer data, proprietary processes or internal company materials are used.
