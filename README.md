# Hospital Management Relational Database (T-SQL)

Relational database design, sample data seeding, analytical querying, and automated schema version migrations implemented in **T-SQL** for **Microsoft SQL Server 2025** (run via **Docker** on **macOS** in **Visual Studio Code**).

## Overview & Data Engineering Relevance

This repository documents three progressive database labs built around a **Hospital Management** domain:

1. **Relational Schema Design (`01_schema_hospital.sql`, `HospitalDiagrama.vuerd.json`):** Normalized relational model with 11 core tables covering one-to-many (`1:N`) and many-to-many (`M:N`) relationships, primary/foreign keys, `IDENTITY` columns, and `UNIQUE` constraints.
2. **Data Seeding (`02_seed_data_hospital.sql`):** Sample records across doctors, patients, hospital departments, medications, medical devices, appointments, leaves, and prescriptions.
3. **Analytical & Operational Queries (`03_queries_hospital.sql`):** 10 T-SQL queries exercising multi-table `INNER JOIN`s, `WHERE` filters, `DISTINCT`, `GROUP BY`, `HAVING`, and `M:N` junction traversals.
4. **Schema Versioning & Rollbacks (`04_schema_versioning_procedures.sql`):** Up/down migration stored procedures and a version-control stored procedure (`GestiuneVersiuni`) that upgrades or rolls back DDL changes cleanly using a `Versiuni` state table.

## Database Schema (11 Tables)

* **Entities / Reference Tables:** `Doctori`, `Pacienti`, `Sectii`, `Medicamente`, `DispozitiveMedicale`
* **Operational / Event Tables:** `Programari`, `Concedii`, `Retete`
* **Junction / Assignment Tables (`M:N`):** `DoctoriSectii`, `ReteteMedicamente`, `SectiiDispozitive`

An ERD diagram definition is included in `HospitalDiagrama.vuerd.json`.

## Running on macOS with Docker & VS Code

1. Start a Microsoft SQL Server 2025 container in Docker (via Docker Desktop or Docker CLI).
2. Connect to the SQL Server instance from **Visual Studio Code** (using the SQL Server / `mssql` extension).
3. Create the `Hospital` database (`CREATE DATABASE Hospital;`), then execute the scripts in order:
   * `01_schema_hospital.sql`
   * `02_seed_data_hospital.sql`
   * `03_queries_hospital.sql`
   * `04_schema_versioning_procedures.sql`

## Key Skills Demonstrated

* **Relational Modeling & Data Integrity:** Primary/foreign keys, constraints, normalization, `1:N` and `M:N` relationships.
* **SQL Querying & Aggregations:** Multi-table joins, filtering, deduplication (`DISTINCT`), and grouped aggregations (`GROUP BY` / `HAVING`).
* **Schema Evolution & Automation:** Repeatable DDL migrations, rollback procedures, and version tracking in T-SQL.
* **Local Dev Environment:** Running SQL Server 2025 in Docker on macOS and managing scripts in Visual Studio Code.