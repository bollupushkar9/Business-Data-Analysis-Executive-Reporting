# Power BI DAX measures

Assume the imported table is named `Sales` and Power Query has created `Revenue`, `Month`, and `IsCancellation`.

```DAX
Total Revenue = SUM(Sales[Revenue])
Valid Orders = DISTINCTCOUNT(Sales[OrderID])
Total Units Sold = SUM(Sales[Quantity])
Average Order Value = DIVIDE([Total Revenue], [Valid Orders])
Average Transaction-Line Revenue = AVERAGE(Sales[Revenue])
Revenue MoM % =
VAR CurrentRevenue = [Total Revenue]
VAR PriorRevenue = CALCULATE([Total Revenue], DATEADD('Date'[Date], -1, MONTH))
RETURN DIVIDE(CurrentRevenue - PriorRevenue, PriorRevenue)
Top Product Revenue = CALCULATE([Total Revenue], TOPN(10, ALL(Sales[Product]), [Total Revenue], DESC))
```

A separate Date table should be marked as a date table and related to `Sales[OrderDate]`. Use currency formatting for revenue measures and whole-number formatting for orders and units.
