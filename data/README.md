# Data

The retail sales dataset (9,994 order lines, 21 columns) is **not committed** to this repository.

1. Place your raw file at `data/raw/superstore.csv`.
2. Run `python src/clean_data.py` — the cleaned file is written to `data/processed/sales_clean.csv`.

Expected raw columns:

`Row ID, Order ID, Order Date, Ship Date, Ship Mode, Customer ID, Customer Name, Segment, Country, City, State, Postal Code, Region, Product ID, Category, Sub-Category, Product Name, Sales, Quantity, Discount, Profit`

The raw file is never modified; all cleaning is done by the script so it can be repeated.
