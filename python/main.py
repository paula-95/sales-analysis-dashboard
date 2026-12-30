import pandas as pd

customers = pd.read_csv("data/customers_Clean.csv")
products = pd.read_csv("data/products_Clean.csv")
sales = pd.read_csv("data/sales_Clean.csv")

print("Customers:", customers.shape)
print("Products:", products.shape)
print("Sales:", sales.shape)

print(customers.head())

print("\nNull values:")
print(sales.isnull().sum())

print("\nUnique customers:", customers["Customer ID"].nunique())
print("Unique products:", products["Product ID"].nunique())
print("Duplicated rows in sales:", sales.duplicated().sum())

customers = customers.drop_duplicates(subset="Customer ID")
products = products.drop_duplicates(subset="Product ID")

df = sales.merge(customers, on="Customer ID", how="left")
df = df.merge(products, on="Product ID", how="left")

print("\nMerged data:", df.shape)
print(df.columns.tolist())

print("\nSales and profit by category:")
category = df.groupby("Category")[["Sales", "Profit"]].sum().sort_values("Sales", ascending=False)
print(category.round(2))

print("\nSales and profit by region:")
region = df.groupby("Region")[["Sales", "Profit"]].sum().sort_values("Sales", ascending=False)
print(region.round(2))



print("\nTop 10 products by sales:")
top_products = df.groupby("Product Name")[["Sales", "Profit"]].sum().sort_values("Sales", ascending=False).head(10)
print(top_products.round(2))

print("\nProfit by sub-category:")
sub_category = df.groupby("Sub-Category")[["Sales", "Profit"]].sum().sort_values("Profit")
print(sub_category.round(2))



import matplotlib.pyplot as plt
import os

os.makedirs("output", exist_ok=True)

category["Sales"].plot(kind="bar", color="#1F4E79")
plt.title("Sales by Category")
plt.ylabel("Sales")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig("output/sales_by_category.png")
plt.close()

region["Profit"].plot(kind="bar", color="#2E75B6")
plt.title("Profit by Region")
plt.ylabel("Profit")
plt.xticks(rotation=0)
plt.tight_layout()
plt.savefig("output/profit_by_region.png")
plt.close()

print("\nCharts saved in output folder")



category.round(2).to_csv("output/category_summary.csv")
region.round(2).to_csv("output/region_summary.csv")
top_products.round(2).to_csv("output/top_products.csv")
sub_category.round(2).to_csv("output/sub_category_summary.csv")

print("Summary files saved")