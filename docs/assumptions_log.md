# Assumptions Log

- **A001 - Break-even Mathematical Constant:** The cost of a manual collection is a flat 17.5 EGP. The digital cost is 0.61%. Therefore, any transaction strictly greater than 2,868.85 EGP is mathematically cheaper to process via manual collection. The analysis assumes minimizing cost is the primary business driver.

- **A002 - Log Sequence Integrity:** We assume an agent cannot process two orders concurrently. If timestamp overlaps exist in `Collection_orders.csv`, the analysis assumes the earliest `STARTED TASK` and latest `COLLECTED`/`FAILED` state define the true duration, ignoring intermediate overlaps.

- **A003 - Time Grains:** All "weekly" aggregations will use the ISO-8601 standard (Monday start) to ensure reproducibility across SQL and DAX.

- **A004 - Data Completeness:** The analysis assumes that the `Cash_ins.csv` file contains a complete record of all digital wallet transactions. Any transactions not present in this file are assumed to be negligible or out of scope for this analysis.
