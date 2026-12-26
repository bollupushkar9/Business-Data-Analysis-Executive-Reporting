"""Clean UCI Online Retail data without mutating the raw source."""
from pathlib import Path
import pandas as pd

def load_and_clean(path):
    df=pd.read_excel(path)
    df.columns=["order_id","stock_code","product","quantity","order_date","unit_price","customer_id","country"]
    df["order_date"]=pd.to_datetime(df["order_date"],errors="coerce")
    df["quantity"]=pd.to_numeric(df["quantity"],errors="coerce")
    df["unit_price"]=pd.to_numeric(df["unit_price"],errors="coerce")
    df["is_cancellation"]=df["order_id"].astype("string").str.startswith("C",na=False)
    df=df.drop_duplicates()
    valid=df[df["order_date"].notna() & df["quantity"].notna() & df["unit_price"].notna() & (df["quantity"]>0) & (df["unit_price"]>0) & (~df["is_cancellation"])].copy()
    valid["revenue"]=valid["quantity"]*valid["unit_price"]
    valid["month"]=valid["order_date"].dt.to_period("M").astype(str)
    return df, valid
