"""Reusable KPI calculations for the cleaned retail dataset."""
import pandas as pd
def calculate_kpis(valid):
    orders=valid.groupby("order_id",as_index=False)["revenue"].sum()
    return {"total_revenue":valid['revenue'].sum(),"valid_orders":orders.order_id.nunique(),"total_units":valid['quantity'].sum(),"average_order_value":orders.revenue.mean(),"average_line_revenue":valid['revenue'].mean()}
