# Power BI Dashboard (Module 5)

The `.pbix` file is binary; add it to this folder as `Sales_Performance_Dashboard.pbix` after exporting from Power BI Desktop
(and optionally a `dashboard.png` screenshot to show in the main README).

## Data model

- Fact table: `sales_clean` (from `data/processed/sales_clean.csv` or the MySQL table)
- Date table: `DateTable`, related to `sales_clean[order_date]` (many-to-one, single direction)

## DAX

```dax
DateTable =
ADDCOLUMNS (
    CALENDAR ( DATE ( 2014, 1, 1 ), DATE ( 2017, 12, 31 ) ),   -- adjust to your data's range
    "Year", YEAR ( [Date] ),
    "Month No", MONTH ( [Date] ),
    "Month", FORMAT ( [Date], "MMM" )
)
-- Set "Month" to sort by "Month No" so months appear in the correct order.

Total Sales   = SUM ( sales_clean[sales] )
Total Profit  = SUM ( sales_clean[profit] )
Profit Margin = DIVIDE ( [Total Profit], [Total Sales] )
Order Count   = DISTINCTCOUNT ( sales_clean[order_id] )

Sales PY = CALCULATE ( [Total Sales], SAMEPERIODLASTYEAR ( DateTable[Date] ) )
Sales YoY % = DIVIDE ( [Total Sales] - [Sales PY], [Sales PY] )
```

## Page layout (single page)

| Area | Visual |
|---|---|
| Top row | Cards: Total Sales, Total Profit, Profit Margin, Order Count |
| Middle left | Line chart: monthly sales trend |
| Middle right | Clustered bar: sales and profit by category |
| Bottom left | Bar chart: profit margin by region |
| Bottom right | Map: state-wise sales |
| Side panel | Slicers: Year, Region, Segment, Category |

## Validation

Compare the cards with the control totals printed by `src/clean_data.py` and with `sql/02_load_and_validate.sql`;
test the slicers in different combinations (Table 2.3 in the report).
