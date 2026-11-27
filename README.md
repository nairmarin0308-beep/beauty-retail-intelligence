# Beauty Retail Intelligence

A portfolio project about a fictional Colombian retailer that sells skincare and personal care products. The project will use about 10,000 synthetic transactions over 24 months. The data will not represent a real company or real customers.

## Project status

Stage 5: exploratory analysis and business KPIs complete. SQL analysis is planned for a later stage.

## Setup on Windows

From the repository root, use PowerShell and Python 3.12 on your PATH:

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m pip check
.\.venv\Scripts\python.exe -m ipykernel install --sys-prefix --name beauty-retail-intelligence --display-name 'Python 3.12 (Beauty Retail Intelligence)'
.\.venv\Scripts\python.exe -m notebook
```

Using the environment's Python directly keeps the commands working without activating the environment. SQLite is available through Python's built-in `sqlite3` module.

Select **Python 3.12 (Beauty Retail Intelligence)** when creating a notebook.

## Project structure

| Path | Purpose |
| --- | --- |
| `data/raw/` | Original synthetic files before cleaning. |
| `data/processed/` | Cleaned data and the local SQLite database. |
| `scripts/` | Python scripts for repeatable tasks such as data generation. |
| `notebooks/` | Jupyter notebooks for exploration, cleaning, and analysis. |
| `sql/` | SQL queries for business metrics. |
| `reports/figures/` | Charts exported for the portfolio. |
| `requirements.txt` | Python packages used in the project. |
| `.gitignore` | Local and generated files that Git should ignore. |

Empty folders contain a `.gitkeep` placeholder so Git can track their structure.

## Generate the synthetic data

From the repository root:

```powershell
.\.venv\Scripts\python.exe scripts/generate_transactions.py
```

The script uses seed `20261127` and writes a UTF-8 CSV to `data/raw/transactions.csv`. Running it again replaces that file. The default output contains 10,000 unique transactions and 35 exact duplicate rows. Each transaction contains one product with a quantity. The simulated purchases cover January 2024 through December 2025.

The simulation uses higher demand in November and December, repeat customers, different purchase frequencies across products, and more frequent promotions online and at year-end. Price and cost vary by product. All brands, customers, and purchases are part of the simulation.

| Column | Description |
| --- | --- |
| `transaction_id` | Transaction identifier. |
| `purchase_date` | Purchase date in YYYY-MM-DD format. |
| `customer_id` | Synthetic customer identifier. |
| `city` | Customer city associated with the sale. |
| `sales_channel` | Online or physical store. |
| `brand`, `category`, `product` | Product catalog details. |
| `quantity` | Number of units purchased. |
| `unit_price_cop`, `unit_cost_cop` | List price and cost per unit in Colombian pesos. |
| `discount_pct` | Discount in percentage points. For example, 15 means 15%. |
| `payment_method` | Payment method used for the purchase. |

### Intentional data quality issues

| Issue | Affected rows |
| --- | ---: |
| Missing city | 45 |
| Missing payment method | 50 |
| City in lowercase with extra spaces | 40 |
| Zero quantity | 20 |
| Invalid 120% discount | 25 |
| Exact duplicate rows appended at the end | 35 |

Each issue uses a separate set of original rows. Exact duplicates are copied from otherwise valid rows. The generated CSV is ignored by Git and can be rebuilt from the script.

## Clean the data

Open `notebooks/01_data_cleaning.ipynb` with the project kernel and run all cells after generating the raw CSV. The notebook writes `data/processed/transactions_clean.csv` and `data/processed/transactions_rejected.csv`. The rejection log includes the source CSV line and the reason each row was excluded. Both outputs can be regenerated locally.

## Explore sales and business KPIs

After cleaning the data, open `notebooks/02_exploratory_analysis.ipynb` with the project kernel and run all cells. The notebook uses the clean CSV and explains the financial formulas, monthly comparisons, and business findings. It exports six charts to `reports/figures/`.
