# Executive Summary

## Business objective
Evaluate retail sales performance across time, products and markets so management can prioritise merchandising, market review, inventory planning and reporting-quality improvements.

## Dataset and scope
The analysis uses the UCI Online Retail dataset, a public UK online-retail transaction extract covering **2010-12-01 to 2011-12-09**. The dataset is a demonstration source, not the company's private operational data.

## Verified KPIs
| KPI | Result | Definition |
|---|---:|---|
| Total revenue | £10,642,110.80 | Sum of valid line revenue |
| Valid orders | 19,960 | Distinct order IDs after documented filters |
| Units sold | 5,572,420 | Sum of positive quantities |
| Average order value | £533.17 | Order-level revenue divided by valid orders |
| Average line revenue | £20.28 | Mean transaction-line revenue; not AOV |

## Major findings
1. **Product concentration:** `DOTCOM POSTAGE` is the highest-revenue product at £206,248.77; the top 10 products contribute 10.8% of total revenue.
2. **Market concentration:** `United Kingdom` is the largest market at £9,001,744.09, representing 84.6% of revenue.
3. **Time pattern:** Revenue peaks in **2011-11** at £1,503,866.78 and is lowest in **2011-02** at £522,545.56; this should be validated against promotions, stock availability and trading-calendar effects.
4. **Data quality:** The raw extract contains 10,587 negative-quantity lines and 5,268 exact duplicate rows. These were investigated and excluded from the valid-sales KPI view under the documented portfolio rule.

## Business impact and conclusion
The dataset indicates that revenue is concentrated in a small set of products and markets, which supports focused stock and merchandising review. These are evidence-based portfolio findings, not causal claims. Management should validate margin, stock-outs, returns and campaign activity before changing commercial plans.
