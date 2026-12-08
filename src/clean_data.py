"""Clean the raw retail sales file (Module 2 of the project).

The raw file is never edited. This script reads it, applies every cleaning step
described in the report, prints the data-quality checks (Table 2.2) and writes a
cleaned CSV ready for MySQL, Python EDA and Power BI.

Usage:
    python src/clean_data.py
    python src/clean_data.py --raw data/raw/superstore.csv --out data/processed/sales_clean.csv
"""
from __future__ import annotations

import argparse
from pathlib import Path

import pandas as pd

TEXT_COLS = [
    "Order ID", "Ship Mode", "Customer ID", "Customer Name", "Segment", "Country",
    "City", "State", "Region", "Product ID", "Category", "Sub-Category", "Product Name",
]
TITLE_COLS = ["Ship Mode", "Segment", "Region", "Category", "Sub-Category"]


def snake(col: str) -> str:
    return col.strip().lower().replace("-", "_").replace(" ", "_")


def read_raw(path: Path) -> pd.DataFrame:
    for enc in ("utf-8", "latin-1"):
        try:
            return pd.read_csv(path, encoding=enc)
        except UnicodeDecodeError:
            continue
    raise ValueError(f"Could not decode {path}")


def clean(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()

    # 1. Trim and standardise text columns
    for c in TEXT_COLS:
        df[c] = df[c].astype("string").str.strip()
    for c in TITLE_COLS:
        df[c] = df[c].str.title()

    # 2. Dates stored as text -> proper dates
    for c in ("Order Date", "Ship Date"):
        df[c] = pd.to_datetime(df[c], format="mixed", errors="raise")

    # 3. Postal codes are identifiers, not numbers
    df["Postal Code"] = df["Postal Code"].astype("string").str.zfill(5)

    # 4. Derived columns used by the analysis
    df["order_year"] = df["Order Date"].dt.year
    df["order_month"] = df["Order Date"].dt.month
    df["delivery_days"] = (df["Ship Date"] - df["Order Date"]).dt.days
    df["profit_margin"] = (df["Profit"] / df["Sales"]).where(df["Sales"] != 0)

    df.columns = [snake(c) for c in df.columns]
    return df


def quality_report(raw: pd.DataFrame, df: pd.DataFrame) -> None:
    """Print the checks summarised in Table 2.2 and the control totals."""
    print("=" * 60)
    print("DATA QUALITY REPORT")
    print("=" * 60)
    print(f"Rows: raw={len(raw):,}  cleaned={len(df):,}   Columns (raw): {raw.shape[1]}")
    print(f"Missing values in key numeric columns: "
          f"{int(df[['sales', 'quantity', 'discount', 'profit']].isnull().sum().sum())}")
    print(f"Fully duplicated rows: {int(df.duplicated().sum())}")
    print(f"Ship date earlier than order date: {int((df['delivery_days'] < 0).sum())}")
    print(f"Discount range: {df['discount'].min():.0%} – {df['discount'].max():.0%}")
    print(f"Quantity range: {df['quantity'].min()} – {df['quantity'].max()}")

    # Outliers (IQR rule) are reviewed and retained, not removed
    for col in ("sales", "profit"):
        q1, q3 = df[col].quantile([0.25, 0.75])
        iqr = q3 - q1
        n = int(((df[col] < q1 - 1.5 * iqr) | (df[col] > q3 + 1.5 * iqr)).sum())
        print(f"IQR outliers in {col}: {n:,} (reviewed and retained as valid business events)")

    print("-" * 60)
    print("CONTROL TOTALS (use these to validate SQL and Power BI)")
    print(f"Total sales : {df['sales'].sum():,.2f}")
    print(f"Total profit: {df['profit'].sum():,.2f}")
    print(f"Margin      : {df['profit'].sum() / df['sales'].sum():.2%}")
    print("=" * 60)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--raw", default="data/raw/superstore.csv", type=Path)
    ap.add_argument("--out", default="data/processed/sales_clean.csv", type=Path)
    args = ap.parse_args()

    if not args.raw.exists():
        raise SystemExit(f"Raw file not found: {args.raw}\nSee data/README.md")

    raw = read_raw(args.raw)
    df = clean(raw)
    quality_report(raw, df)

    args.out.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(args.out, index=False, date_format="%Y-%m-%d")
    print(f"Saved cleaned data -> {args.out}")


if __name__ == "__main__":
    main()
