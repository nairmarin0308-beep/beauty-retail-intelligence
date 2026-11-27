# Beauty Retail Intelligence

A portfolio project about a fictional Colombian retailer that sells skincare and personal care products. The project will use about 10,000 synthetic transactions over 24 months. The data will not represent a real company or real customers.

## Project status

Stage 1: project setup. Data generation and analysis are planned for later stages.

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
