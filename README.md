# E---commerce-sales-analysis
Data cleaning, SQL analysis and Power BI dashboard on 50,000 e-commerce orders

 E-Commerce Sales Analysis | Python · MySQL · Power BI
An end-to-end data analysis project on 50,000 e-commerce orders (2024–2025). I cleaned a messy raw dataset in Python, answered business questions with SQL, and built an interactive Power BI dashboard covering revenue, customers, products, payments and returns.
Note: The dataset is synthetic (generated for practice) and deliberately messy to simulate real-world data problems. It does not belong to any real company.
________________________________________
 Project Objective
 
Help a fictional online retailer answer:
1.	How much revenue are we making, and how is it trending?
2.	Which categories, products and cities drive sales?
3.	Who are our customers (age, gender, repeat behaviour)?
4.	How much revenue do we lose to cancellations and returns?
5.	Which payment methods do customers prefer?
________________________________________
 Tools Used
 
Tool	Purpose
Python (pandas, numpy, matplotlib)	Data cleaning, feature engineering, EDA
MySQL	Business queries (aggregations, subqueries, window functions)
Power BI	Data modelling, DAX measures, interactive dashboard
Jupyter Notebook	Documentation of the cleaning workflow
________________________________________
 Project Structure
├── data/
│   ├── ecommerce_orders_raw.csv      
│   └── ecommerce_orders_clean.csv   
│   └── cleaning_and_eda.ipynb       
│   └── queries.sql                   
│   └── ecommerce_dashboard.pbix      
│   ├── dashboard_page1
└── README.md
________________________________________
 Dataset Description
 
Raw data: 50,000 rows × 15 columns
Column	Description
order_id	Unique order number
order_date	Date of order (mixed formats in raw data)
customer_id	Customer identifier
gender	Customer gender
age	Customer age
city	Delivery city
state	Delivery state
product_category	Electronics, Fashion, Home & Kitchen, Beauty, Books & Stationery, Sports
product_name	Product sold
quantity	Units ordered
unit_price	Price per unit (₹)
discount_pct	Discount given (%)
payment_method	UPI, Credit Card, Debit Card, Cash on Delivery, Net Banking
order_status	Delivered, Shipped, Pending, Cancelled, Returned
customer_rating	Rating from 1 to 5 (only given for some orders)
Columns I created: gross_amount, discount_amount, net_sales, order_year, order_month, month_name, age_group
________________________________________
 Data Cleaning (Python)
Issue found in raw data	How I fixed it
~750 duplicate rows	Removed with drop_duplicates() (50,000 → 49,250 rows)
Dates in 3 formats (2025-04-29, 27/07/2024, 14-Feb-2025)	Parsed each format separately and combined into one datetime column
Inconsistent text (pune, PUNE , Bangalore, Bombay, upi, COD, canceled)	Trimmed spaces, standardised case, mapped aliases to one clean value
State written as MH, maharashtra etc.	Mapped abbreviations to full state names
unit_price stored as text (Rs. 1,299)	Removed Rs. and commas, converted to float
discount_pct mixed (10% and 10)	Removed % sign, converted to float
Invalid ages (-1, 0, 120, 999)	Set to null (kept 18–70), filled with median
Invalid quantity (0, -1, 100)	Set to null, filled with 1
Invalid ratings (0, 6, 10)	Set to null (valid range 1–5)
Missing city	Recovered from the customer's other orders, else "Unknown"
Missing unit_price	Filled with the median price of the same product
Missing gender / payment method	Filled with "Unknown"
Missing ratings (~30%)	Left blank on purpose. No rating means the customer did not rate
________________________________________
SQL Analysis

The cleaned data was loaded into MySQL (ecommerce_project.orders). Queries in sql/queries.sql cover:
•	Total revenue, orders and average order value
•	Revenue by category and top cities
•	Monthly revenue trend
•	Cancellation and return rate by category
•	Payment method share
•	Repeat customer count
•	Top 3 products per category (window function RANK() OVER (PARTITION BY ...))
Revenue is calculated excluding Cancelled and Returned orders.
________________________________________
Key DAX measures

Total Revenue = CALCULATE(SUM(orders[net_sales]),
                  orders[order_status] <> "Cancelled", orders[order_status] <> "Returned")
Total Orders = COUNTROWS(orders)
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])
Return Cancel Rate % = DIVIDE(CALCULATE(COUNTROWS(orders),
                  orders[order_status] IN {"Cancelled","Returned"}), [Total Orders])
Unique Customers = DISTINCTCOUNT(orders[customer_id])
Avg Rating = AVERAGE(orders[customer_rating])
Dashboard features: KPI cards, monthly revenue trend, category and city breakdowns, payment mix, age-group analysis, and slicers for Year, Category, State and Order Status.
________________________________________
 Key Metrics
 
KPI	Value
Total Revenue (net of discounts, excl. cancelled/returned)	₹20.81 crore (₹208.1 million)
Total Orders	49,250
Average Order Value (revenue ÷ total orders)	₹4,226
Unique Customers	11,834
Cancellation + Return Rate	12.9% (6.0% cancelled, 6.8% returned)
Average Customer Rating	3.95 / 5
________________________________________
 Key Insights
 
1.	Electronics drives almost half of revenue. It contributes 46.4% of sales, followed by Home & Kitchen (21.2%) and Fashion (18.3%). Books & Stationery is only 1.5%.
2.	One product dominates. Smartphone alone brings in about ₹8.28 crore, roughly 40% of total revenue. The business is heavily dependent on a single product line.
3.	Revenue grew 20% year over year. 2025 revenue (₹11.37 crore) was 20.4% higher than 2024 (₹9.44 crore).
4.	Festive season is the peak. October and November are the top two months (about ₹2.6 crore each) and together generate 25% of annual revenue, versus 16.7% if sales were even. December comes third.
5.	Four metros make up half of sales. Mumbai (₹2.77 cr), Pune (₹2.64 cr), Delhi (₹2.48 cr) and Bengaluru (₹2.35 cr) contribute ~49%. By state, Maharashtra leads with ~30%.
6.	Young professionals are the core buyers. Customers aged 26–35 generate 44% of revenue; with the 36–45 group, that rises to 71%. The 46+ group contributes only 7%.
7.	UPI is the most preferred payment method (39.9% of orders), followed by Credit Card (18.0%) and Cash on Delivery (16.8%).
8.	About 1 in 8 orders is lost to cancellation or return (12.9%). The rate is similar across all categories (12.0%–13.2%), so the cause is likely operational rather than category-specific.
9.	Customers come back. Over 93% of customers placed more than one order, averaging 4.2 orders each.
10.	Heavy discounts are rare. About 61% of completed orders carried a discount of 10% or less, and only 5% were at 30%.
	________________________________________
 Recommendations
 
•	Reduce dependence on smartphones by promoting Home & Kitchen and Fashion, which are already the second and third largest categories.
•	Plan inventory and ad spend ahead of October–November, as these two months bring a quarter of yearly revenue.
•	Investigate the 12.9% cancellation/return rate (delivery delays, product quality, COD refusals), since the rate is similar everywhere and a fix could recover meaningful revenue.
•	Target the 26–35 age group with loyalty offers, and test campaigns to bring in the 46+ segment.
•	Test whether deep discounts are needed. Most orders convert at low discount levels.
________________________________________
Limitations

•	The data is synthetic, so patterns reflect how it was generated, not a real market.
