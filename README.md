# Olist E-commerce SQL Analysis

SQL analysis of ~100k orders from Olist, a Brazilian e-commerce marketplace (2016–2018), using DuckDB.

Download the dataset from [Kaggle: Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) and unzip the CSV files into `data/`

## Key findings
- **Late delivery hurts reviews:** : late orders average **2.57** vs **4.29** for on-time orders (Q4)
- **North waits much longer:** : RR averages **29.3 days** to deliver compare with **8.7 days** in SP (Q3)
- **Almost no repeat customers:** : only **3.0%** of customers (2,801 of 93,358) ever ordered again (Q5)
- **Revenue growth:** : monthly revenue grew ~8×, from **$112k** (Jan 2017) to **$925k** (Jan 2018), peaking at **$988k** in Nov 2017 (Black Friday) (Q1)
- **Seller concentration:** : SP's top seller earned **$227k** vs **$1.1k** for SE's top seller (Q6)
- **Top category:** : health_beauty leads with **$1.23M**, ~2.6× of the 10 catagory (Q2)

## Questions
| # | Question | SQL techniques |
|---|---|---|
| Q1 | Monthly revenue | JOIN, DATE_TRUNC, GROUP BY |
| Q2 | Top 10 categories by revenue | 4-table JOIN |
| Q3 | Avg delivery days per state | date_diff, AVG |
| Q4 | Late delivery vs review score | CASE WHEN, subquery |
| Q5 | % repeat customers | nested aggregation |
| Q6 | Top 3 sellers per state | DENSE_RANK window function |

## Data model
- `customers` → `orders` on `customer_id`
- `orders` → `order_items`, `payments`, `reviews` on `order_id`
- `order_items` → `products` on `product_id`
- `order_items` → `sellers` on `seller_id`
- `products` → `category_translation` on `product_category_name`

Notes:
- `customer_unique_id` is used for repeat customers (each order gets a new `customer_id`)
- `order_items` and `payments` are not joined directly (it duplicates rows)

## How to run
1. Download the dataset from Kaggle into `data/`
2. `pip install -r requirements.txt`
3. `python load.py`
4. `python run.py queries/q4.sql`# Olist-E-commerce-SQL-Analysis
