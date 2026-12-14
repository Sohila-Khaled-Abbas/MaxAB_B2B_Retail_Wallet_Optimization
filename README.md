<div align="center">

# B2B Retail Wallet Economics — Analytics Scenario

**A Databricks SQL portfolio exercise exploring retailer activity, wallet transactions, collection operations, and cost assumptions.**

![Databricks](https://img.shields.io/badge/Databricks-SQL%20%7C%20Delta-FF3621?style=for-the-badge&logo=databricks&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Data%20Modeling-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Data%20Analysis-3776AB?style=for-the-badge&logo=python&logoColor=white)

</div>

---

## Project context

This repository is an **independent portfolio scenario** focused on B2B retailer wallet activity and collection operations. The repository name is retained for historical continuity; it does not indicate employment, affiliation, endorsement, or access to a company's proprietary production systems.

The analysis uses the CSV files included in the repository and a set of documented assumptions. Treat the data and cost inputs as case-study material that must be validated before any real business decision. No production-company findings or recommendations are claimed here.

## Questions the scenario explores

- How are retailers distributed across the device types represented in the source records?
- How do wallet cash-ins vary by payment method and date?
- What sequence of events appears in collection-operation logs?
- How can operational time and transaction-cost assumptions be translated into transparent, testable metrics?

## Data inventory

| File | Role |
| --- | --- |
| data/Retailers.csv | Retailer identifiers and device-type information |
| data/Cash_ins.csv | Wallet and collection transaction records |
| data/Collection_orders.csv | Collection-order event log |

The repository also contains data_profiles/ with profiling outputs. Review the source and redistribution terms before copying the data elsewhere.

## Data architecture

The committed SQL currently covers a Bronze ingestion pattern and Silver transformations:

| Layer | Implementation | Purpose |
| --- | --- | --- |
| Bronze | databricks_sql/01_bronze.sql | Create raw Delta tables and load source CSV values as strings with file lineage and ingestion timestamps |
| Silver | databricks_sql/02_silver.sql | Parse dates, identifiers, and monetary values into analytical fields |
| Gold | Not included as a committed SQL script at present | Future aggregation layer for business-level metrics |

The SQL assumes a Databricks Unity Catalog environment with the catalogs, schemas, and Volume paths named in the scripts. Update those environment-specific references before running the statements in another workspace.

## Repository structure

| Path | Contents |
| --- | --- |
| data/ | Retailer, cash-in, and collection-order CSVs |
| data_profiles/ | Data profiling outputs |
| databricks_sql/01_bronze.sql | Bronze table definitions and COPY INTO statements |
| databricks_sql/02_silver.sql | Silver transformation tables |
| docs/assumptions_log.md | Business and modeling assumptions |
| docs/data_dictionary.md | Reserved for a detailed field-level dictionary |

There is no Power BI PBIX/PBIT file in the current repository tree, so this README does not describe a committed dashboard or semantic model.

## Assumptions and limitations

Read docs/assumptions_log.md before using any calculated result. The recorded fee assumptions are scenario inputs, not externally verified current commercial rates. The event-ordering assumptions also simplify how overlapping timestamps are interpreted.

Before using the analysis beyond a portfolio demonstration:

1. Verify the provenance, completeness, and permitted use of every source file.
2. Confirm the payment-method definitions and fee schedule with an authoritative source.
3. Validate collection event semantics, timestamp quality, and agent concurrency assumptions.
4. Document the grain, joins, and reconciliation checks for each analytical output.
5. Separate observed source facts from scenario assumptions in every report.

## Running the SQL

1. Open a Databricks workspace with an appropriate Unity Catalog setup.
2. Create or adapt the target catalog, schemas, and Volume paths used in the SQL.
3. Place the source CSV files in the configured Volume location.
4. Review and run databricks_sql/01_bronze.sql.
5. Review and run databricks_sql/02_silver.sql.
6. Reconcile Silver counts and parsed values against the Bronze inputs before building further metrics.

The scripts are environment-dependent examples, not a one-click deployable Databricks project.

## License and data responsibility

Follow the license and terms attached to the included datasets. Do not treat this portfolio scenario as permission to redistribute third-party or confidential records.
