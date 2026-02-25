# MaxAB B2B Retail Wallet Optimization

## Business Problem:
MaxAB requires an operational and financial audit of its wallet recharge mechanisms to minimize processing costs and optimize manual collection logistics.

## Explicit Assumptions to Govern the Model:
- Time Grains: A "week" is defined strictly by ISO calendar weeks (Monday–Sunday).
- Order Lifecycle: A complete log sequence dictates an order moves from `STARTED TASK` → `ARRIVED` → `COLLECTED` or `FAILED` or `PARTIALLY_COLLECTED`. Missing intermediate statuses (e.g., missing `ARRIVED`) will force a fallback to the overall delta.
- Data Completeness: We assume the `Cash_ins` table contains the absolute source of truth for transaction amounts and that `Collection_orders_logs` accurately reflects the operational reality of those cash-ins (though the systems must be reconciled if joined).
- Agent Concurrency: Agents can only execute one collection task at a time. Overlapping timestamps in the logs represent data latency or bad telemetry, not multi-tasking.

## Project Charter Extract:
- Objective: Optimize manual collection logistics and model the financial break-even of digital vs. manual wallet recharges.
- KPIs: Collection Success Rate, Agent Transit vs. Transaction Time, Transaction Cost (EGP), Cost as % of Volume.
- Grain: Silver tables will be at the event level (log entry) and transaction level (cash-in). Gold tables will be aggregated to the Weekly/Zone/Agent and Monthly/Method levels.