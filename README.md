# Customer Segmentation and Retention Analysis

An end-to-end BI project on who buys, who returns and which customers need action, using Excel, SQL Server, Python and Tableau Public.


![image alt](https://github.com/Kamal-Tenneti-Analyst/Customer-Segmentation-and-Retention-Analysis/blob/d749d8d8f1a322226b8c8958c2e344570b613579/Data%20Visualization/Screenshot%202026-12-31%20175334.png)

## Business questions
- How many customers return, and how much does revenue depend on a few?
- Are active customers new or returning?
- Which customers matter most, and who is slipping away?

## Dataset
[Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii), UCI Machine Learning Repository (CC BY 4.0). Transactions from 1 December 2009 to 9 December 2011.

## Workflow
| Stage | Tool | Work done |
|---|---|---|
| Cleaning | Excel Power Query | Combined sheets, trimmed text, removed duplicates, separated cancellations |
| Validation | SQL Server | Reconciled rows and revenue, checked customer coverage and the RFM base |
| Analysis | Python (pandas) | Repeat buying, new vs returning, cohort retention, RFM segments |
| Dashboard | Tableau Public | Customers and revenue by segment, new vs returning trend |

## Key results
- 72.3% of 5,852 identified customers ordered at least twice.
- The top 10% of customers bring 63.2% of revenue.
- Champions are 25% of customers and 70.1% of revenue.
- 829 customers are At risk, worth £1.44M (8.8%).
- 88% of active customers in November 2011 were returning.

## Segment rules
Recency and frequency are scored 1 to 5 (5 is best). Rules apply in this order.

| Segment | Rule |
|---|---|
| Champions | R ≥ 4 and F ≥ 4 |
| Loyal | R ≥ 3 and F ≥ 3 |
| New or promising | R ≥ 4 |
| At risk | R ≤ 2 and F ≥ 3 |
| Lost | R ≤ 2 |
| Need attention | All others |

## Recommendations
- Give top customers dedicated follow-up.
- Reward Champions and run a win-back campaign for At risk customers.
- Encourage a second order and track new customers monthly.

## Limitations
- Only product lines with a Customer ID are included, and two large reversed orders are excluded.
- December 2009 includes existing customers as "new", and December 2011 covers 9 days.
- The data has no costs, so profit cannot be measured.

## Author
Tenneti Kamal Sekhar · [LinkedIn](https://www.linkedin.com/in/kamal-sekhar-tenneti-b9a17b349/)****
