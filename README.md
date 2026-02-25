# MaxAB Wallet Recharge Optimization: Databricks & Power BI

![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=for-the-badge&logo=Databricks&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=Power-BI&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)

> An end-to-end data engineering and BI portfolio project demonstrating reproducible medallion architecture, rigorous data profiling, and financial scenario modeling for a B2B retail ecosystem.

## 📌 Executive Summary

This project audits the operational efficiency and financial viability of wallet recharge mechanisms for MaxAB, a B2B retail platform. By ingesting raw operational logs and transaction data into a Databricks Lakehouse, this pipeline cleans, models, and serves data to a Power BI semantic model. The final dashboards provide actionable insights into agent logistics (transit vs. transaction times) and cost optimization (digital vs. manual recharge channels).

## 🏢 Business Problem & Scope

MaxAB retailers fund their digital wallets via two primary channels:
* **UPG_DIGITAL_WALLET:** App/POS based, incurring a variable fee of 0.61% per transaction.
* **COLLECTION (Manual):** POS based, incurring a flat operational fee of 17.5 EGP per transaction.

**Objectives:**
* Calculate the exact financial break-even point between manual and digital recharges.
* Identify routing inefficiencies by isolating agent transit time from transaction time.
* Model the financial impact of shifting specific POS retailer segments from manual to digital channels.

## 🏗️ Architecture & Methodology

This project implements a strict Medallion Architecture using Databricks Unity Catalog.



| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Source** | Raw CSVs | `Retailers`, `Cash_ins`, `Collection_orders_logs` |
| **Bronze** | Databricks SQL (Unity Catalog Volumes) | Idempotent `COPY INTO` ingestion, preserving raw strings and appending lineage metadata (`_load_timestamp`). |
| **Silver** | Databricks SQL | Schema enforcement, string parsing (dates/currencies), anomaly flagging, and referential integrity checks. |
| **Gold** | Databricks SQL | Business-level aggregations (Weekly SLA performance, Monthly financial modeling) optimized for BI consumption. |
| **Semantic** | Power BI (Import Mode) | Star schema modeling, DAX What-If parameters for cost simulation, and executive storytelling. |

## ⚖️ Key Assumptions & Mathematical Baseline

To ensure objective analysis, the following parameters dictate the data model:
* **The Break-Even Constant:** A manual collection costs a flat 17.5 EGP. The digital cost is 0.61%. Mathematically, any transaction strictly greater than **2,868.85 EGP** is cheaper to process via manual collection. The BI model evaluates all transactions against this threshold.
* **Log Sequence Integrity:** Agents process one task sequentially. Overlapping log timestamps are treated as telemetry errors; the earliest `STARTED TASK` and latest terminal state (`COLLECTED`/`FAILED`) define the total duration.
* **Time Grains:** All weekly aggregations utilize the ISO-8601 standard (Monday start) to ensure reproducibility.

## 📊 Key Findings & Recommendations

**(Note: This section is to be updated upon completion of Phase 7)**

* **Operational:** [Insert finding on Agent Transit vs Transaction time]
* **Financial:** [Insert finding on how much capital is lost on POS digital transactions exceeding the break-even point]
* **Strategic:** [Insert actionable recommendation for zone re-allocation]

## 📂 Repository Structure

```text
├── data_profiles/          # Markdown outputs of data quality & anomaly checks
├── databricks_sql/
│   ├── 01_bronze_ingest.sql
│   ├── 02_silver_transform.sql
│   ├── 03_gold_aggregates.sql
├── docs/
│   ├── data_dictionary.md
│   ├── assumptions_log.md
├── powerbi/
│   ├── maxab_analytics.pbix
│   ├── maxab_template.pbit
└── README.md
```
## 👨‍💻 About the Author
**Analytics Engineer & Certified Data Analyst**
Specializing in the Modern Data Stack, scalable BI pipelines, and teaching-oriented data documentation. Dedicated to building reproducible infrastructure and empowering early-to-mid career data professionals across the MENA region.

- **Connect**: [LinkedIn](https://www.linkedin.com/in/sohilakabbas/)
- **Content**: [The Data Tea](https://beacons.ai/thedatatea)