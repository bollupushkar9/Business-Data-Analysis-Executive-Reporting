# Power BI dashboard implementation guide

Power BI Desktop cannot be executed in this environment, so this repository provides a reproducible implementation guide rather than claiming a completed PBIX file.

## Power Query preparation
1. Import `data/Online Retail.xlsx` after downloading it from the UCI source listed in `data/README.md`.
2. Rename fields to `OrderID`, `Product`, `Quantity`, `OrderDate`, `UnitPrice`, `CustomerID`, and `Country`.
3. Set data types: date for `OrderDate`, whole number for `Quantity`, decimal for `UnitPrice`, and text for identifiers/categories.
4. Remove exact duplicate rows. Add `IsCancellation = Text.StartsWith([OrderID], "C")`, `Revenue = [Quantity] * [UnitPrice]`, and retain returns/cancellations in a quality-review query.
5. For the main valid-sales table filter missing dates/numerics, `Quantity > 0`, `UnitPrice > 0`, and `IsCancellation = false`. Document the filter in the model.

## Layout
- Top: cards for Total Revenue, Valid Orders, Total Units Sold, and Average Order Value.
- Middle: monthly revenue line chart, country revenue bar chart, and product performance table.
- Bottom: Top 10 products bar chart and detailed sales table.
- Slicers: Date, Country, Product.

Validate every card against `outputs/metrics.json` and use the DAX in `dax_measures.md`.
