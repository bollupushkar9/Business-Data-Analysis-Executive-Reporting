# Business Data Analysis & Executive Reporting

An end-to-end portfolio project that converts retail transaction data into validated KPIs, visual evidence, executive reporting and measurable recommendations.

> **Data provenance:** This implementation uses the public UCI Online Retail dataset. Results are calculated from the downloaded source; no company-sensitive data is included.

## Business problem
Management needs a concise view of sales performance across time, products and markets, with transparent definitions for orders, revenue, returns and data-quality exceptions.

## Verified headline results
- Total revenue: **£10,642,110.80**
- Valid orders: **19,960**
- Units sold: **5,572,420**
- Average order value: **£533.17**
- Analysis period: **2010-12-01 to 2011-12-09**

## Workflow
1. Define objectives and stakeholder questions.
2. Inspect and clean the source without altering the raw file.
3. Engineer revenue, month and order-level fields.
4. Calculate KPIs and validate AOV separately from line revenue.
5. Generate charts and evidence-based insights.
6. Produce executive reports, recommendations and Power BI implementation guidance.

## Repository structure
```text
data/          Source instructions and derived sample
notebooks/      Five executable Jupyter notebooks
src/            Reusable cleaning and analysis modules
sql/            Commented business-analysis queries
visualizations/ Generated charts
dashboard/      DAX measures and Power BI build guide
reports/        Executive summary, detailed report, recommendations
outputs/        Reproducible KPI and aggregate tables
```

## Visual previews
![Monthly revenue trend](visualizations/monthly_revenue_trend.png)
![Top products](visualizations/top_10_products.png)
![Country revenue](visualizations/country_revenue.png)

## Installation and execution
```bash
pip install -r requirements.txt
# Place Online Retail.xlsx in data/
python -m jupyter notebook
```
The generated outputs and charts in this repository were produced from the UCI source using the same cleaning rules documented in the notebooks and reports.

## KPI definitions
Revenue is `Quantity × UnitPrice` for valid positive-quantity, positive-price, non-cancellation lines. Valid orders are distinct order IDs in that view. AOV is total order-level revenue divided by valid orders; average line revenue is reported separately.

## Limitations and future scope
The source does not include margin, stock, discount, campaign or delivery data. Customer IDs are incomplete. Future work should add a governed data dictionary, profitability measures, inventory joins, forecasting and a published Power BI model.

## Author
**Pushkar** — Data Science & Data Analytics portfolio project.
