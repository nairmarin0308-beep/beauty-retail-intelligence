"""Genera el archivo de ventas sintéticas para la etapa de limpieza."""

from pathlib import Path

import numpy as np
import pandas as pd


SEED = 20261127
TRANSACTION_COUNT = 10_000
CLIENT_POOL_SIZE = 2_600
RAW_PATH = Path(__file__).resolve().parents[1] / "data" / "raw" / "transactions.csv"

# Precio y costo en COP. El peso define la demanda relativa de cada producto.
CATALOG = [
    ("DermaBrisa", "Protección solar", "Protector facial SPF 50", 78000, 44000, 15),
    ("DermaBrisa", "Cuidado facial", "Gel limpiador suave", 56000, 31000, 12),
    ("DermaBrisa", "Hidratación corporal", "Loción reparadora", 65000, 41000, 6),
    ("Nativa Clara", "Cuidado facial", "Sérum de niacinamida", 92000, 39000, 7),
    ("Nativa Clara", "Protección solar", "Fluido solar con color", 96000, 52000, 8),
    ("Nativa Clara", "Cuidado capilar", "Mascarilla nutritiva", 62000, 28000, 4),
    ("Flor de Páramo", "Cuidado capilar", "Champú de avena", 36000, 24000, 13),
    ("Flor de Páramo", "Hidratación corporal", "Crema corporal de avena", 42000, 29000, 10),
    ("Flor de Páramo", "Cuidado facial", "Agua micelar", 34000, 21000, 9),
    ("Piel Serena", "Protección solar", "Protector corporal SPF 50", 82000, 59000, 5),
    ("Piel Serena", "Hidratación corporal", "Bálsamo para piel seca", 73000, 36000, 5),
    ("Piel Serena", "Cuidado capilar", "Champú para cuero cabelludo sensible", 64000, 35000, 6),
]


def generate_transactions(rng):
    # Sortea fechas con picos comerciales y un aumento de demanda en el segundo año.
    dates = pd.date_range("2024-01-01", "2025-12-31")
    monthly_weights = np.array([0.85, 0.86, 0.92, 0.95, 1.16, 1.04,
                                0.95, 0.96, 1.02, 1.01, 1.45, 1.60])
    date_weights = monthly_weights[dates.month - 1] * np.where(dates.year == 2025, 1.12, 1)
    purchase_dates = np.sort(rng.choice(
        dates.to_numpy(), size=TRANSACTION_COUNT, p=date_weights / date_weights.sum()
    ))

    # Cada cliente conserva su ciudad y tiene una frecuencia de compra propia.
    cities = ["Bogotá", "Medellín", "Cali", "Barranquilla", "Bucaramanga", "Cartagena"]
    client_cities = rng.choice(cities, size=CLIENT_POOL_SIZE, p=[.39, .21, .16, .10, .08, .06])
    client_weights = rng.gamma(shape=1.4, scale=1, size=CLIENT_POOL_SIZE)
    client_indices = rng.choice(
        CLIENT_POOL_SIZE, size=TRANSACTION_COUNT, p=client_weights / client_weights.sum()
    )
    sale_cities = client_cities[client_indices]
    online_probability = np.where(np.isin(sale_cities, ["Bogotá", "Medellín"]), .44, .30)
    online_sales = rng.random(TRANSACTION_COUNT) < online_probability

    catalog = pd.DataFrame(CATALOG, columns=[
        "brand", "category", "product", "unit_price_cop", "unit_cost_cop", "demand_weight"
    ])
    product_indices = rng.choice(
        len(catalog), size=TRANSACTION_COUNT, p=catalog["demand_weight"] / catalog["demand_weight"].sum()
    )
    transactions = catalog.iloc[product_indices].drop(columns="demand_weight").reset_index(drop=True)

    # Las promociones son más frecuentes en línea y al cierre del año.
    campaign = pd.DatetimeIndex(purchase_dates).month.isin([11, 12])
    promotion_probability = .19 + .10 * online_sales + .22 * campaign
    discounted = rng.random(TRANSACTION_COUNT) < promotion_probability
    discount_options = rng.choice([5, 10, 15, 20, 25, 30], size=TRANSACTION_COUNT,
                                  p=[.12, .28, .26, .20, .10, .04])

    payment_methods = np.empty(TRANSACTION_COUNT, dtype=object)
    payment_methods[online_sales] = rng.choice(
        ["Tarjeta de crédito", "Tarjeta débito", "PSE"], size=online_sales.sum(), p=[.42, .18, .40]
    )
    payment_methods[~online_sales] = rng.choice(
        ["Tarjeta de crédito", "Tarjeta débito", "Efectivo"], size=(~online_sales).sum(),
        p=[.36, .38, .26]
    )

    transactions.insert(0, "transaction_id", [f"TX-{number:05d}" for number in range(1, TRANSACTION_COUNT + 1)])
    transactions.insert(1, "purchase_date", pd.DatetimeIndex(purchase_dates).strftime("%Y-%m-%d"))
    transactions.insert(2, "customer_id", [f"C-{index + 1:05d}" for index in client_indices])
    transactions.insert(3, "city", sale_cities)
    transactions.insert(4, "sales_channel", np.where(online_sales, "En línea", "Tienda física"))
    transactions.insert(8, "quantity", rng.choice([1, 2, 3, 4, 5], size=TRANSACTION_COUNT,
                                                  p=[.72, .19, .06, .02, .01]))
    transactions["discount_pct"] = np.where(discounted, discount_options, 0)
    transactions["payment_method"] = payment_methods
    return transactions


def add_data_quality_issues(transactions, rng):
    # Cada problema afecta filas distintas; los duplicados copian filas intactas.
    selected = rng.choice(len(transactions), size=215, replace=False)
    transactions.loc[selected[:45], "city"] = pd.NA
    transactions.loc[selected[45:95], "payment_method"] = pd.NA
    city_rows = selected[95:135]
    transactions.loc[city_rows, "city"] = transactions.loc[city_rows, "city"].str.lower().map(
        lambda city: f" {city} "
    )
    transactions.loc[selected[135:155], "quantity"] = 0
    transactions.loc[selected[155:180], "discount_pct"] = 120
    duplicates = transactions.loc[selected[180:]]
    return pd.concat([transactions, duplicates], ignore_index=True)


def main():
    rng = np.random.default_rng(SEED)
    transactions = generate_transactions(rng)
    raw_data = add_data_quality_issues(transactions, rng)
    RAW_PATH.parent.mkdir(parents=True, exist_ok=True)
    raw_data.to_csv(RAW_PATH, index=False, encoding="utf-8", lineterminator="\n")
    print(f"{raw_data['transaction_id'].nunique():,} transacciones únicas, {len(raw_data):,} filas brutas.")
    print(RAW_PATH)


if __name__ == "__main__":
    main()
