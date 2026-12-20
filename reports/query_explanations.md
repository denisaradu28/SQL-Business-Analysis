# SQL Business Questions — Query Explanations

## 1. Monthly Revenue
**Objective:** Identify monthly sales performance.

**Explanation:** Groups invoices by year and month using
strftime(), counts orders and calculates total revenue
using SUM().

**Business value:** Identifies sales trends and seasonal patterns.

## 2. Top 10 Customers
**Objective:** Identify customers with the highest spending.

**Explanation:** Joins Customer and Invoice, aggregates
customer spending and returns the ten highest-spending customers.

**Business value:** Supports customer retention and loyalty strategies.

## 3. Customers at Risk of Churn
**Objective:** Identify inactive customers.

**Explanation:** Uses CTEs to determine the latest invoice date
and each customer's last purchase. Customers inactive for more
than 180 days are flagged as potentially at risk of churn.

**Business value:** Supports customer reactivation campaigns.

## 4. Revenue by Country
**Objective:** Identify the highest-revenue markets.

**Explanation:** Groups invoices by billing country and calculates
total orders and revenue for each country.

**Business value:** Supports geographical market prioritisation.

## 5. Best-Selling Products
**Objective:** Identify the ten best-selling tracks.

**Explanation:** Joins InvoiceLine and Track, calculates units
sold and revenue, and ranks products by sales volume.

**Business value:** Identifies popular products for promotion.

## 6. Average Order Value
**Objective:** Determine the average customer spending per order.

**Explanation:** Uses COUNT(), SUM() and AVG() to calculate
total orders, total revenue and average invoice value.

**Business value:** Supports pricing and sales strategies.

## 7. Revenue by Product Category
**Objective:** Identify the highest-revenue music genres.

**Explanation:** Joins InvoiceLine, Track and Genre to aggregate
sales quantities and revenue by genre.

**Business value:** Supports product category prioritisation.

## 8. Repeat Customers
**Objective:** Calculate the percentage of repeat buyers.

**Explanation:** Uses a CTE to count orders per purchasing
customer and conditional aggregation to calculate the percentage
of customers with more than one order.

**Business value:** Provides an indicator of customer loyalty.

## 9. Sales Representative Performance
**Objective:** Compare revenue associated with sales representatives.

**Explanation:** Joins Employee, Customer and Invoice to calculate
the number of purchasing customers, orders and revenue associated
with each representative.

**Business value:** Supports sales team performance evaluation.

## 10. Month-over-Month Revenue Growth
**Objective:** Measure monthly revenue changes.

**Explanation:** Aggregates monthly revenue using a CTE and
uses the LAG() window function to retrieve the previous recorded
month's revenue and calculate percentage growth.

**Business value:** Identifies periods of growth and decline.

## Assumptions and Limitations

- Churn risk is defined as more than 180 days of inactivity
  relative to the latest invoice date in the dataset.
- Inactivity does not confirm actual customer churn.
- Repeat customers are customers with at least two purchases.
- Revenue does not represent profit.
- Employee revenue is attributed through assigned customers.
- Monthly growth assumes consecutive months in the dataset.
- The first month has no previous month for comparison.
- Chinook is a sample database, not live commercial data.

## Validation

All ten SQL queries were executed successfully using SQLite.