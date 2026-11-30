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
## SQL Analysis Results

Database: MySQL · Table: `orders` · 49,250 rows after cleaning (750 duplicates removed from 50,000).
Revenue figures exclude Cancelled and Returned orders. All queries are in [`sql/queries.sql`](sql/queries.sql).

### 1. Overall business summary
| Total Revenue | Valid Orders | Avg Order Value |
|---|---|---|
| ₹20,81,26,803 (₹20.8 Cr) | 42,914 | ₹4,850 |

### 2. Revenue by category
| Category | Revenue (₹) |
|---|---|
| Electronics | 9,64,76,559 |
| Home & Kitchen | 4,40,85,946 |
| Fashion | 3,80,97,627 |
| Sports | 1,72,14,074 |
| Beauty | 92,09,698 |
| Books & Stationery | 30,42,900 |

### 3. Top 5 cities by revenue
| City | Revenue (₹) |
|---|---|
| Mumbai | 2,77,26,330 |
| Pune | 2,64,19,913 |
| Delhi | 2,47,71,474 |
| Bengaluru | 2,35,47,804 |
| Hyderabad | 1,72,47,127 |

### 4. Monthly revenue trend
| Month | 2024 (₹) | 2025 (₹) |
|---|---|---|
| Jan | 67,90,978 | 73,74,590 |
| Feb | 61,64,626 | 75,34,470 |
| Mar | 63,67,059 | 85,53,753 |
| Apr | 65,65,619 | 79,95,248 |
| May | 70,09,619 | 93,82,275 |
| Jun | 67,78,507 | 79,88,629 |
| Jul | 73,15,453 | 81,28,366 |
| Aug | 68,00,429 | 91,28,985 |
| Sep | 69,85,826 | 84,42,154 |
| Oct | 1,18,99,813 | 1,41,80,872 |
| Nov | 1,18,87,677 | 1,40,36,368 |
| Dec | 98,73,548 | 1,09,41,939 |

### 5. Cancellation + return rate by category
| Category | Loss Rate |
|---|---|
| Home & Kitchen | 13.2% |
| Electronics | 13.1% |
| Fashion | 12.9% |
| Beauty | 12.9% |
| Books & Stationery | 12.5% |
| Sports | 12.0% |

### 6. Payment method share
| Payment Method | Orders | Share |
|---|---|---|
| UPI | 19,651 | 39.9% |
| Credit Card | 8,845 | 18.0% |
| Cash on Delivery | 8,251 | 16.8% |
| Debit Card | 7,187 | 14.6% |
| Net Banking | 4,832 | 9.8% |
| Unknown (missing in raw data) | 484 | 1.0% |

### 7. Repeat customers
**11,028** customers placed more than one order.

### 8. Top 3 products in each category
| Category | #1 | #2 | #3 |
|---|---|---|---|
| Electronics | Smartphone (₹8.28 Cr) | Bluetooth Speaker (₹53.0 L) | Smartwatch (₹37.1 L) |
| Home & Kitchen | Air Fryer (₹2.12 Cr) | Cookware Set (₹1.14 Cr) | Mixer Grinder (₹75.8 L) |
| Fashion | Sneakers (₹1.34 Cr) | Jeans (₹86.9 L) | Kurta (₹75.6 L) |
| Sports | Dumbbell Set (₹72.1 L) | Badminton Racket (₹30.8 L) | Yoga Mat (₹24.8 L) |
| Beauty | Hair Dryer (₹39.2 L) | Perfume (₹34.2 L) | Lipstick (₹6.9 L) |
| Books & Stationery | Study Guide (₹12.4 L) | Novel (₹6.9 L) | Notebook Pack (₹5.1 L) |

## Key Insights

1. **Electronics drives the business**, contributing about 46% of revenue, and Smartphones alone make up about 40% of total revenue.
2. **Festive season spike:** October and November are the two strongest months in both years. In 2025, they brought in about 25% of the year's revenue.
3. **Year-over-year growth:** revenue grew from about ₹9.44 Cr in 2024 to ₹11.37 Cr in 2025, an increase of about 20%.
4. **Top markets:** Mumbai, Pune, Delhi and Bengaluru are the top four cities, and each brings in over ₹2.3 Cr.
5. **Digital payments dominate:** UPI is used for about 40% of orders, while Cash on Delivery is still about 17%.
6. **About 13% of orders are cancelled or returned**, and the rate is fairly even across categories (12.0% to 13.2%). Home & Kitchen is the highest.
7. **Customer loyalty:** most customers (11,028) have ordered more than once, so repeat business is strong.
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
