# \# SQL Data Warehouse Project

# 

# A comprehensive, end-to-end data warehousing solution built with \*\*PostgreSQL\*\*, covering data architecture, ETL pipeline development, data modelling, and SQL-based analytics — designed as a portfolio project showcasing industry-standard practices in data engineering.

# 

# \---

# 

# \## 🗂️ Table of Contents

# 

# \- \[Project Overview](#project-overview)

# \- \[Data Architecture](#data-architecture)

# \- \[Project Scope](#project-scope)

# \- \[Tech Stack](#tech-stack)

# \- \[Repository Structure](#repository-structure)

# \- \[Getting Started](#getting-started)

# \- \[Data Flow](#data-flow)

# \- \[Data Model](#data-model)

# \- \[Analytics \& Reporting](#analytics--reporting)

# \- \[About Me](#about-me)

# 

# \---

# 

# \## Project Overview

# 

# This project demonstrates my ability to design and implement a \*\*modern SQL data warehouse from scratch\*\* — consolidating raw sales data from two source systems (ERP and CRM) into a single, analytics-ready data model.

# 

# The warehouse follows \*\*Medallion Architecture\*\* (Bronze → Silver → Gold), which mirrors how production-grade data platforms are built in real enterprise environments. It reflects the kind of data pipeline thinking I applied during my time at \*\*Enbridge (Canada)\*\*, where I built SQL-based validation and reporting workflows to support field service operations across multiple Canadian provinces.

# 

# \*\*What this project covers:\*\*

# \- Designing a layered data warehouse architecture

# \- Building ETL pipelines using PostgreSQL stored procedures and functions

# \- Cleaning, standardising, and integrating data from multiple source systems

# \- Modelling data into a star schema (fact + dimension tables)

# \- Writing analytical SQL queries for business reporting

# 

# \---

# 

# \## Data Architecture

# 

# The project follows \*\*Medallion Architecture\*\* with three distinct layers:

# 

# ```

# CSV Source Files (ERP + CRM)

# &#x20;       │

# &#x20;       ▼

# ┌─────────────────┐

# │   BRONZE LAYER  │  Raw data — ingested as-is from CSV files

# │                 │  No transformations. Full load (truncate + insert).

# └────────┬────────┘

# &#x20;        │

# &#x20;        ▼

# ┌─────────────────┐

# │   SILVER LAYER  │  Cleansed, standardised, normalised data

# │                 │  Data quality fixes, type casting, derived columns

# └────────┬────────┘

# &#x20;        │

# &#x20;        ▼

# ┌─────────────────┐

# │    GOLD LAYER   │  Business-ready star schema

# │                 │  Fact + dimension views for reporting \& analytics

# └─────────────────┘

# ```

# 

# | Layer | Purpose | Load Method | Transformations |

# |-------|---------|-------------|-----------------|

# | Bronze | Store raw source data | Full Load | None |

# | Silver | Clean and standardise | Full Load | Cleansing, normalisation, enrichment |

# | Gold | Analytics-ready model | Views | Star schema, business logic |

# 

# \---

# 

# \## Project Scope

# 

# \- \*\*Data Sources:\*\* Two CSV files representing an ERP system and a CRM system

# \- \*\*Goal:\*\* Consolidate sales data to enable accurate analytical reporting

# \- \*\*Focus:\*\* Latest data snapshot — no SCD (Slowly Changing Dimensions) or historisation required

# \- \*\*Output:\*\* A star schema data model queryable for business insights

# 

# \---

# 

# \## Tech Stack

# 

# | Tool | Purpose |

# |------|---------|

# | \*\*PostgreSQL 16\*\* | Database engine |

# | \*\*DBeaver\*\* | Query development and database management GUI |

# | \*\*SQL (PostgreSQL dialect)\*\* | ETL pipeline scripting, stored procedures, views |

# | \*\*Draw.io\*\* | Architecture diagrams and data flow documentation |

# | \*\*Git \& GitHub\*\* | Version control and portfolio publishing |

# 

# \---

# 

# \## Repository Structure

# 

# ```

# sql-data-warehouse-project/

# │

# ├── datasets/               # Raw source CSV files (ERP and CRM)

# │

# ├── documents/              # Architecture diagrams and documentation

# │   ├── data\_architecture.drawio

# │   ├── data\_flow.drawio

# │   └── data\_models.drawio

# │

# ├── scripts/                # All SQL scripts organised by layer

# │   ├── init\_database.sql   # Create database and schemas

# │   ├── bronze/             # Raw ingestion stored procedures

# │   ├── silver/             # Transformation and cleansing scripts

# │   └── gold/               # Star schema views for analytics

# │

# ├── tests/                  # Data quality check scripts

# │

# └── README.md

# ```

# 

# \---

# 

# \## Getting Started

# 

# \### Prerequisites

# \- PostgreSQL 16 — \[Download here](https://www.postgresql.org/download/)

# \- DBeaver Community (free) — \[Download here](https://dbeaver.io/download/)

# \- Git

# 

# \### Setup Steps

# 

# \*\*1. Clone the repository\*\*

# ```bash

# git clone https://github.com/jayeshchaudha/sql-data-warehouse-project.git

# cd sql-data-warehouse-project

# ```

# 

# \*\*2. Create the database and schemas\*\*

# ```bash

# psql -U postgres -f scripts/init\_database.sql

# ```

# 

# \*\*3. Load Bronze Layer — ingest raw CSV data\*\*

# ```sql

# CALL bronze.load\_bronze();

# ```

# 

# \*\*4. Load Silver Layer — clean and transform\*\*

# ```sql

# CALL silver.load\_silver();

# ```

# 

# \*\*5. Query Gold Layer — analytics-ready views\*\*

# ```sql

# SELECT \* FROM gold.fact\_sales;

# SELECT \* FROM gold.dim\_customers;

# SELECT \* FROM gold.dim\_products;

# ```

# 

# \---

# 

# \## Data Flow

# 

# ```

# ERP CSV  ──┐

# &#x20;           ├──► Bronze (raw tables) ──► Silver (clean tables) ──► Gold (star schema views)

# CRM CSV  ──┘

# ```

# 

# The pipeline is executed via \*\*PostgreSQL stored procedures\*\*, making each layer independently re-runnable and easy to debug. Full load strategy (truncate + insert) is used at Bronze and Silver for simplicity and data consistency.

# 

# \---

# 

# \## Data Model

# 

# The Gold layer is structured as a \*\*star schema\*\*, optimised for analytical queries:

# 

# ```

# &#x20;                   ┌──────────────┐

# &#x20;                   │ dim\_customers│

# &#x20;                   └──────┬───────┘

# &#x20;                          │

# ┌──────────────┐    ┌──────┴───────┐    ┌──────────────┐

# │  dim\_products├────┤  fact\_sales  ├────┤  dim\_date    │

# └──────────────┘    └──────┬───────┘    └──────────────┘

# &#x20;                          │

# &#x20;                   ┌──────┴───────┐

# &#x20;                   │  dim\_location│

# &#x20;                   └──────────────┘

# ```

# 

# \- \*\*fact\_sales\*\* — transactional sales records (measures: quantity, price, revenue)

# \- \*\*dim\_customers\*\* — unified customer data from CRM + ERP

# \- \*\*dim\_products\*\* — product catalogue from ERP

# \- \*\*dim\_date\*\* — date spine for time-series analysis

# 

# \---

# 

# \## Analytics \& Reporting

# 

# Sample SQL queries included in the project:

# 

# \- \*\*Sales performance over time\*\* — monthly and yearly revenue trends

# \- \*\*Customer segmentation\*\* — revenue by customer tier and region

# \- \*\*Product performance\*\* — top/bottom performing products by sales volume

# \- \*\*Part-to-whole analysis\*\* — product category contribution to total revenue

# \- \*\*Cumulative metrics\*\* — running totals and moving averages

# 

# \---

# 

# \## About Me

# 

# \*\*Jayesh Chaudhary\*\* — Data Analyst with 3+ years of experience in reporting, SQL pipeline development, and data validation. Previously worked at \*\*Enbridge (Canada)\*\* as a DSM Tracking \& Reporting Analyst, building Excel/VBA and SQL-based workflows that supported field operations across multiple Canadian provinces.

# 

# Currently upskilling in Data Engineering — working with Python, Apache Airflow, dbt, and cloud platforms (Azure, AWS).

# 

# \- 🔗 LinkedIn: \[linkedin.com/in/jchau1503](https://linkedin.com/in/jchau1503)

# \- 💻 GitHub: \[github.com/jayeshchaudha](https://github.com/jayeshchaudha)

# \- 📧 chaudharij1503@gmail.com

# 

# \---

# 

# > \*\*Note:\*\* This project was built as part of my Data Engineering learning journey, following the curriculum from \[Data With Baraa](https://www.youtube.com/@DataWithBaraa). All implementation, documentation, and extensions are my own.

