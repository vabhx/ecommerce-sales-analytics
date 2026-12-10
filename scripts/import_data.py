
import pandas as pd
from pathlib import Path
from sqlalchemy import text

from db_connection import engine

# Project paths
PROJECT_ROOT = Path(__file__).resolve().parent.parent
RAW_DATA_DIR = PROJECT_ROOT / "data" / "raw"

# CSV filename -> MySQL table name
DATASETS = {
    "olist_customers_dataset.csv": "customers",
    "olist_geolocation_dataset.csv": "geolocation",
    "olist_order_items_dataset.csv": "order_items",
    "olist_order_payments_dataset.csv": "order_payments",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_orders_dataset.csv": "orders",
    "olist_products_dataset.csv": "products",
    "olist_sellers_dataset.csv": "sellers",
    "product_category_name_translation.csv": "category_translation",
}


def import_csv(filename, table_name):
    file_path = RAW_DATA_DIR / filename

    if not file_path.exists():
        raise FileNotFoundError(f"Missing dataset: {file_path}")

    print(f"\nImporting {filename}...")

    df = pd.read_csv(
        file_path,
        dtype=str,
        encoding="utf-8",
        keep_default_na=False
    )

    df.to_sql(
        name=table_name,
        con=engine,
        if_exists="replace",
        index=False,
        chunksize=5000,
        method="multi"
    )

    with engine.connect() as connection:
        row_count = connection.execute(
            text(f"SELECT COUNT(*) FROM `{table_name}`")
        ).scalar()

    print(f"Successfully imported {table_name}: {row_count:,} rows")


def main():
    print("Starting Olist CSV import...")

    for filename, table_name in DATASETS.items():
        import_csv(filename, table_name)

    print("\nAll datasets imported successfully!")


if __name__ == "__main__":
    main()
