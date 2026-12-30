# PYTHON
# Python Analysis

Python script to clean, merge and analyze the Superstore sales data using pandas and matplotlib.

## What main.py does

- Loads customers, products and sales from the data folder
- Checks for null values and duplicated rows
- Removes duplicate customers and products, keeping 793 unique customers and 1,862 unique products
- Merges the three tables into one dataset of 9,994 sales records
- Summarizes sales and profit by category, region and sub-category
- Finds the top 10 products by sales
- Saves charts and summary CSV files in the output folder

## Key findings

- Technology is the category with the highest sales
- West is the region with the highest sales and profit
- Tables, Bookcases and Supplies have negative profit
- Copiers is the most profitable sub-category

## How to run

    pip install -r requirements.txt
    python main.py
