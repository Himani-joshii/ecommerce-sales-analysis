# E-Commerce Sales Analysis (MySQL + Power BI + Python)

End-to-end analysis of 99K+ orders from a Brazilian e-commerce marketplace (Olist), covering sales, products, customers, payments and delivery performance.

## Dashboard
![Dashboard](dashboard/dashboard.png)

## Business Questions
- How much revenue does the store make, and how does it change over time?
- Which product categories and states drive the most sales?
- How do customers pay?
- How often are orders delivered late, and does it hurt customer reviews?

## Tools Used
- MySQL: data storage, cleaning checks, analysis queries
- Power BI: interactive dashboard
- Python (pandas, matplotlib): late delivery vs review score analysis
- Excel: first look at the data

## Key Findings
- Revenue of R$13.2M from 96K+ delivered orders; average order value R$137
- Health & Beauty is the top category by revenue
- Sao Paulo (SP) places about 42% of orders
- Credit card is the most used payment method
- About 6.8% of delivered orders arrived late
- Late orders average a 2.27 review score vs 4.29 for on-time orders

![Late vs Rating](dashboard/late_vs_rating.png)

## Project Structure
- data/ : source CSV files (not uploaded, see dataset link below)
- sql/ : MySQL scripts (create tables, load data, analysis)
- dashboard/ : Power BI file and screenshots
- late_delivery_analysis.ipynb : Python analysis

## Dataset
Brazilian E-Commerce Public Dataset by Olist (Kaggle):
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Notes
- Revenue is the sum of item prices for delivered orders (freight excluded).
- The review score gap shows a pattern, not proof that lateness alone causes low ratings.