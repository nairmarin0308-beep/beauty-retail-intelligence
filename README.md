# Beauty Retail Intelligence

English | [Español](README.es.md)

## Project Overview

Beauty Retail Intelligence is a personal data analytics portfolio project about a fictional Colombian skincare and personal care retailer. It covers January 2024 to December 2025, from synthetic data generation and cleaning to financial analysis, SQL, and an executive dashboard.

## Business Problem

The retailer needs to understand what drives revenue, where gross margins are lower, and how sales patterns vary by time, product, channel, and customer activity. The analysis provides a baseline for testing inventory, pricing, and promotion decisions.

## Project Objectives

- Build a reproducible dataset and document data quality decisions.
- Calculate and validate commercial and financial KPIs in Pandas and SQLite.
- Identify seasonal patterns, low-margin products, and customer purchase behavior.
- Present business recommendations with measurable follow-up actions.

## Dataset Description

The generator uses seed 20261127. The raw file has 10,035 rows, including 35 duplicate copies of otherwise valid rows, and 10,000 distinct transactions. Each transaction covers one product and may contain multiple units. The simulation includes six Colombian cities, two sales channels, four brands, four categories, and 12 products.

| Fields | Description |
| --- | --- |
| transaction_id, purchase_date | Purchase identifier and date (YYYY-MM-DD) |
| customer_id, city, sales_channel | Synthetic customer ID, recorded city, and online or physical store channel |
| brand, category, product | Catalog attributes |
| quantity, unit_price_cop, unit_cost_cop | Units, list price per unit, and cost per unit |
| discount_pct, payment_method | Discount in percentage points and payment method |

All purchases, customers, and brands are synthetic. The generated CSVs and SQLite database are excluded from Git and are rebuilt locally.

## Tools and Technologies

Python 3.12, Pandas, NumPy, Matplotlib, Seaborn, Jupyter Notebook, SQLite through Python's built-in sqlite3 module, Git, and GitHub.

## Project Structure

| Path | Purpose |
| --- | --- |
| [scripts/generate_transactions.py](scripts/generate_transactions.py) | Generate the raw dataset with a fixed seed |
| [notebooks/01_data_cleaning.ipynb](notebooks/01_data_cleaning.ipynb) | Inspect, clean, validate, and export transactions |
| [notebooks/02_exploratory_analysis.ipynb](notebooks/02_exploratory_analysis.ipynb) | Calculate KPIs and explore trends and profitability |
| [notebooks/03_sql_analysis.ipynb](notebooks/03_sql_analysis.ipynb) | Build SQLite, run the queries, and export the dashboard |
| [sql/](sql/) | Database schema and business queries |
| [reports/figures/](reports/figures/) | Portfolio charts and executive dashboard |
| [reports/business_insights.md](reports/business_insights.md) | Findings, recommendations, and limitations |
| data/raw/ and data/processed/ | Local data, rejection log, and SQLite outputs |
| [requirements.txt](requirements.txt) | Pinned Python packages |

## Data Cleaning and Methodology

AI tools assisted with code development and documentation.

The cleaning notebook retains 9,955 rows. It removes 35 duplicate copies, rejects 20 zero-quantity rows and 25 rows with invalid discounts, and saves the 80 excluded rows with source line numbers and reasons. It standardizes 40 city labels and uses **Unknown** for 45 missing cities and 50 missing payment methods. The raw CSV is preserved.

Gross sales are units multiplied by list price. Net revenue is gross sales less discounts. Gross profit is net revenue less cost of goods sold (COGS). Gross margin divides total gross profit by total net revenue. The average transaction value uses net revenue per transaction. A repeat customer made at least two purchases within the 24-month window. Months without a comparable period have blank growth rates.

## Key Performance Indicators

| KPI | Result |
| --- | ---: |
| Transactions | 9,955 |
| Gross sales | COP 878,882,000 |
| Total discounts | COP 35,748,300 |
| Net revenue | COP 843,133,700 |
| COGS | COP 501,188,000 |
| Gross profit | COP 341,945,700 |
| Gross margin | 40.56% |
| Average transaction value | COP 84,694.50 |
| Units sold | 14,078 |
| Unique customers | 2,197 |
| Repeat customer rate | 81.66% |
| December 2025 revenue growth vs. November 2025 | +11.12% |
| December 2025 revenue growth vs. December 2024 | +7.41% |
| 2025 revenue growth vs. 2024 | +10.87% |

## Executive Dashboard

![KPIs and charts for monthly revenue, category margins, brands, discounts, and purchase frequency](reports/figures/executive_summary.png)

## Key Findings

- December led in both years. December 2025 reached COP 52,119,150 in net revenue.
- Sun protection generated the most category revenue. Facial care had the highest category gross margin at 46.29%.
- Champú de avena and Protector corporal SPF 50 were above the product revenue median. Their margins were 30.57% and 24.92%, both below the 40.56% portfolio margin.
- Gross margin was 43.02% on sales without a discount and 22.10% on sales with discounts above 20%. This is an observed association within the simulation.
- Physical stores generated 62.11% of net revenue. Across both channels, 1,794 customers made at least two purchases.

## Business Recommendations

- Plan December stock and staffing, then track stockouts and forecast error.
- Review supplier costs, prices, and promotions for the two low-margin products with above-median revenue.
- Use revenue and margin targets when allocating space across categories.
- Test online discount levels with comparable groups and track conversion and gross profit.
- Pilot a second-purchase campaign with a fixed follow-up period. See the [business report](reports/business_insights.md) for measures and next steps.

## SQL Analysis

The database relates transactions, products, and customers. The SQL notebook executes 17 queries and checks foreign keys, database integrity, and agreement with Pandas. Queries progress from filters, grouping, and joins to subqueries, CTEs, and window functions.

- [01_create_tables.sql](sql/01_create_tables.sql) defines the schema and financial view.
- [02_business_queries.sql](sql/02_business_queries.sql) covers totals, segments, and product volumes.
- [03_advanced_queries.sql](sql/03_advanced_queries.sql) covers growth, repeat purchases, discounts, and rankings.

## How to Run the Project

Download the repository or clone it with Git. Open the project root in PowerShell. Use Python 3.12 and a short checkout path on Windows to avoid long paths during package installation.

```powershell
python --version
python -m venv .venv
$python = ".\.venv\Scripts\python.exe"
& $python -m pip install -r requirements.txt
& $python -m pip check
& $python -m ipykernel install --sys-prefix --name beauty-retail-intelligence --display-name "Python 3.12 (Beauty Retail Intelligence)"
& $python scripts/generate_transactions.py
& $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=120 notebooks/01_data_cleaning.ipynb
& $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=120 notebooks/02_exploratory_analysis.ipynb
& $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=120 notebooks/03_sql_analysis.ipynb
```

The commands regenerate the 9,955-row clean dataset, the rejection log, the SQLite database, and seven figures. They update the notebook outputs in place. To explore them interactively, run `& $python -m notebook` and select **Python 3.12 (Beauty Retail Intelligence)**.

## Limitations

The synthetic data reflect assumptions built into the generator. They cannot establish real demand in Colombia or the causal effect of discounts. One product per transaction rules out multi-product basket analysis. Gross profit covers product costs. Net profit cannot be estimated because operating expenses and taxes are outside the dataset. The data also omit returns and inventory levels.

## Author

**Nair Giovanna Marín Navas**

Aspiring Data Analyst | Python, SQL & Business Intelligence

GitHub: [nairmarin0308-beep](https://github.com/nairmarin0308-beep)
