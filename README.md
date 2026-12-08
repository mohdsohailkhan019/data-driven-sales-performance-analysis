# Data-Driven Sales Performance Analysis & Interactive Dashboard for a Retail Business

End-to-end data analytics project completed during the **Data Analytics Internship** at **ApexPlanet Software Pvt. Ltd.** (Virtual, 01 Nov 2026 – 01 Dec 2026).

| | |
|---|---|
| **Author** | Mohammed Sohail Khan |
| **Certificate ID** | APSPL2652379 |
| **Tools** | Excel · MySQL · Python (Pandas, NumPy, Matplotlib, Seaborn) · Jupyter · Power BI (DAX) · Git/GitHub |

## Problem statement

A retail business records thousands of orders every year, but the raw order sheet does not show where it earns or loses money. This project answers three questions:

1. Which product categories and regions actually generate **profit**, not just sales?
2. How does **discounting** affect profitability?
3. How do sales change **over time**?

The dataset has **9,994 order lines and 21 columns** (order/ship dates, ship mode, segment, region, state, category, sub-category, sales, quantity, discount, profit).

## Workflow

![Workflow](docs/images/workflow.png)

Raw data → cleaning (Excel, Pandas) → MySQL queries → EDA & charts (Python) → Power BI dashboard → insights & report. Totals are validated at every stage.

## Key findings

| Area | Finding |
|---|---|
| Overall | Sales ≈ USD 2.30M, profit ≈ USD 0.29M, margin ≈ 12.5% |
| Category | Technology earned the most profit (≈ USD 145K), then Office Supplies (≈ USD 122K); Furniture earned only ≈ USD 18K (≈ 2.5% margin) |
| Region | West led with ≈ 14.9% margin; Central was weakest at ≈ 7.9% despite healthy sales |
| Discounts | Orders discounted above ≈ 20% were generally loss-making; the Tables sub-category had a net loss, so discounting, not weak demand, drove low profit |
| Seasonality | Sales rise every year in the last quarter; November and December are strongest |

![Sales, profit and margin](docs/images/sales_profit_by_category_region.png)

**Recommendations:** review the discount policy for Furniture and Tables, set a discount ceiling, investigate the Central region's cost structure, and plan stock and marketing for October–December.

## Repository structure

```
.
├── data/                 # raw + cleaned data (not committed, see data/README.md)
├── src/clean_data.py     # repeatable Pandas cleaning script + data-quality report
├── sql/                  # MySQL schema, load/validation and 13 analysis queries
├── notebooks/            # Jupyter EDA notebook (distributions, outliers, discounts, trends)
├── powerbi/              # data model, DAX measures and dashboard layout
├── outputs/figures/      # charts exported by the notebook
├── docs/                 # internship report (PDF), seminar slides (PPTX), images
├── requirements.txt
└── LICENSE
```

## How to run

```bash
# 1. Install
git clone https://github.com/<your-username>/sales-performance-analysis-dashboard.git
cd sales-performance-analysis-dashboard
python -m venv .venv && source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt

# 2. Add the raw dataset as data/raw/superstore.csv  (see data/README.md), then clean it
python src/clean_data.py

# 3. Explore
jupyter notebook notebooks/01_eda_sales_analysis.ipynb

# 4. SQL (MySQL 8+, run in order)
#    sql/01_schema.sql -> sql/02_load_and_validate.sql -> sql/03_analysis_queries.sql

# 5. Dashboard: open Power BI Desktop, load data/processed/sales_clean.csv, follow powerbi/README.md
```

## Validation

The same totals were calculated in Excel, SQL and Power BI and matched; row count after loading into MySQL equals the cleaned file (9,994); category and region totals sum to the overall total; slicers filter all visuals together. Details are in Table 2.3 of the [report](docs/Internship_Report_Mohammed_Sohail_Khan.pdf).

## Documents

- [Internship Report (PDF)](docs/Internship_Report_Mohammed_Sohail_Khan.pdf)
- [Seminar Presentation (PPTX)](docs/Internship_Seminar_Mohammed_Sohail_Khan.pptx)

## Future scope

Live database connection with scheduled refresh · automated cleaning pipeline · sales forecasting (time-series / ML) · customer segmentation · publishing through the Power BI service.

## License

MIT — see [LICENSE](LICENSE).
