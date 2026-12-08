import pandas as pd
import os

sales = pd.read_csv("data/raw/retail_sales_ml_apl.csv")
inventory = pd.read_csv("data/raw/retail_inventory_ml_apl.csv")

print("SALES DATA")
print("Shape:", sales.shape)
print("Columns:", sales.columns.tolist())
print(sales.dtypes)
print(sales.head())

print("\nINVENTORY DATA")
print("Shape:", inventory.shape)
print("Columns:", inventory.columns.tolist())
print(inventory.dtypes)
print(inventory.head())


# ==========================================
# STEP 2B: DATA QUALITY ASSESSMENT
# ==========================================

def quality_report(df, name):
    print("\n" + "=" * 60)
    print(f"DATA QUALITY REPORT: {name}")
    print("=" * 60)

    # 1. Missing values
    print("\n1. MISSING VALUES")
    missing = pd.DataFrame({
        "Missing Count": df.isnull().sum(),
        "Missing Percentage": (
            df.isnull().mean() * 100
        ).round(2)
    })
    print(missing[missing["Missing Count"] > 0])

    # 2. Exact duplicate rows
    print("\n2. EXACT DUPLICATE ROWS")
    print(df.duplicated().sum())

    # 3. Unique values in important columns
    print("\n3. UNIQUE BUSINESS VALUES")

    columns = [
        "Product No",
        "Store",
        "Supplier",
        "Sales Channel"
    ]

    for col in columns:
        if col in df.columns:
            print(f"{col}: {df[col].nunique()}")

    # 4. Numerical summary
    print("\n4. NUMERICAL SUMMARY")
    print(df.select_dtypes(include="number").describe().round(2))


# Run quality reports
quality_report(sales, "SALES")
quality_report(inventory, "INVENTORY")


# ==========================================
# STEP 2C: DATE RANGE INVESTIGATION
# ==========================================

print("\n" + "=" * 60)
print("DATE RANGE INVESTIGATION")
print("=" * 60)

sales_dates = pd.to_datetime(
    sales["Transaction Date"], errors="coerce"
)

inventory_start = pd.to_datetime(
    inventory["Start Date"], errors="coerce"
)

print("\nSALES DATE RANGE")
print("Minimum:", sales_dates.min())
print("Maximum:", sales_dates.max())
print("Invalid dates:", sales_dates.isna().sum())

print("\nINVENTORY START DATE RANGE")
print("Minimum:", inventory_start.min())
print("Maximum:", inventory_start.max())
print("Invalid dates:", inventory_start.isna().sum())

print("\nINVENTORY END DATE VALUES")
print(inventory["End Date"].value_counts().head(10))


# ==========================================
# STEP 2D: BUSINESS VALUE INVESTIGATION
# ==========================================

print("\n" + "=" * 60)
print("BUSINESS VALUE INVESTIGATION")
print("=" * 60)

print("\nSALES RETURN DISTRIBUTION")
print(sales["Is Return"].value_counts(dropna=False))

print("\nSALES TYPE DISTRIBUTION")
print(sales["Sales Type"].value_counts(dropna=False))

print("\nINVENTORY STOCK STATUS")
print(inventory["Stock Status"].value_counts(dropna=False))

print("\nNEGATIVE OR ZERO VALUES")

for col in ["Qty Sold", "Sales Amount", "Cogs"]:
    print(f"\nSales - {col}")
    print("Negative:", (sales[col] < 0).sum())
    print("Zero:", (sales[col] == 0).sum())

for col in ["Qty on hand", "Stocks Selling Amount", "Cost of Stocks"]:
    print(f"\nInventory - {col}")
    print("Negative:", (inventory[col] < 0).sum())
    print("Zero:", (inventory[col] == 0).sum())

