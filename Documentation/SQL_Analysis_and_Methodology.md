# SQL Analysis & Methodology

This document describes the main investigation steps, SQL concepts, analytical decisions, and lessons from the **Retail Business Performance & Customer Analytics** project.

The full SQL queries are maintained separately in `SQL/Store.sql`. This document focuses on the reasoning behind the analysis rather than repeating every query.

## 1. Database Exploration

### Database structure and schemas

The project database is named `store`. During exploration in DBeaver, I found that the nine tables visible in the database were organized under PostgreSQL's `public` schema.

A **schema** is a logical structure inside a database used to organize objects such as tables, views, and functions. A table can be referenced using the format `schema_name.table_name`, for example, `public.customers`.

I also learned that PostgreSQL provides the `information_schema` schema, which contains metadata about database objects. I used it to list the tables in the `public` schema:

```sql
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
```

This was more efficient than trying to inspect each table individually.

### Data types and data quality

While inspecting columns in DBeaver, I encountered `SERIAL4`. In PostgreSQL, this is a shorthand for an auto-incrementing four-byte integer, commonly used for generated identifiers.

I also checked columns for missing values. Most of the data I examined did not contain NULL values, while `customers.address2` appeared to be NULL throughout the examined records. This is an observation about the dataset, not necessarily evidence of a data-quality problem: a second address line may simply be optional.

### Table relationships

While exploring the database structure, I identified recurring identifiers such as `orderid`, `customerid`, and `prod_id`. These helped me understand how records in different tables could be related.

An important relationship for product analysis was the connection between `orders` and `products` through the intermediate `orderlines` table:

`orders → orderlines → products`

The `orderlines` table contains order and product identifiers, allowing an order to be connected to the products included in it.

## 2. Sales Performance Analysis

### Total and monthly revenue

I used aggregate functions such as `SUM()` and date extraction with `EXTRACT()` to examine sales revenue over time.

The monthly analysis grouped orders by year and month and calculated the sum of `orders.netamount`. I also checked the date range separately after noticing that the results contained only one year.

The date investigation showed:

- Number of orders: **12,000**
- Earliest order date: **2004-01-01**
- Latest order date: **2004-12-31**
- Year represented: **2004**

This confirmed that the dataset contained sales records for 2004 only. The results should therefore be interpreted as historical dataset findings, not as a picture of current retail performance.

### Using a CTE to organize a query

I initially tried to use a subquery to identify the month with the highest revenue. As the query became harder to read, I rewrote the calculation using a **Common Table Expression (CTE)**.

A CTE is a named temporary result set introduced with `WITH`. It can make a query easier to read by separating a calculation into a named step before the final `SELECT`.

In this analysis, the CTE calculated revenue by year and month. The outer query then sorted the monthly results by revenue and selected the highest one.

### Monthly revenue finding

December 2004 had the highest monthly net revenue at **202,769.80**. July had the lowest monthly net revenue at **190,953.70**. December's result was approximately **6.19% higher** than July's.

This is a difference observed in the dataset. Because the database contains only one year of sales, it is not enough to establish a recurring seasonal trend. Holiday shopping is one possible explanation to investigate, rather than a proven cause.

## 3. Product Performance Analysis

### Connecting orders, order lines, and products

To analyze revenue by product and category, I needed information from multiple tables. The `orderlines` table provided the link between orders and products.

This reinforced an important SQL concept: understanding table relationships before joining tables is essential for producing meaningful results.

### Avoiding duplicated order totals

My first approach to category revenue used `SUM(o.netamount)` after joining `orders` to `orderlines` and `products`.

I learned that this could overcount revenue. An order can contain multiple order lines, so the order-level `netamount` is repeated across the joined rows. Summing that repeated order total would count it more than once. If an order contains products from different categories, the full order amount could also be attributed to multiple categories.

I changed the calculation to use the product-level order-line information:

```sql
SUM(ol.quantity * p.price)
```

This calculates an estimated line-item sales amount from quantity and the product price recorded in the `products` table. It is distinct from the order-level `netamount`; it should not automatically be treated as an exact net-revenue measure if discounts, adjustments, or other pricing differences apply.

### Finding products with no recorded sales

For the top-selling products, I aggregated line-item sales by product and sorted the results in descending order.

For the lowest-performing products, I needed to retain products even when they had no matching order lines. I therefore started from `products` and used a `LEFT JOIN` to `orderlines`.

I also used `COALESCE()` to display zero instead of NULL when a product had no matching sales rows.

Key concepts learned:

- `SUM()` combines multiple order-line values into a product-level total.
- `LEFT JOIN` retains all rows from the left-hand table, including products without matching order lines.
- `COALESCE(value, 0)` replaces a NULL result with zero.
- The table chosen on the left side of a `LEFT JOIN` matters when some records must be retained.

## 4. Customer Behavior Analysis

### Customer spending and order frequency

I used grouping and aggregate functions to examine customer spending and purchasing frequency.

Examples of the measures explored include:

- Total spending per customer.
- Average order amount per customer.
- Number of orders per customer.
- Customers with more than one recorded order.
- The highest-spending customers.

This analysis showed why customer registration and purchasing activity should be treated separately. A customer record does not, by itself, prove that the customer has placed an order.

### Customer spending-frequency segments

I used a `CASE` expression with order counts to create project-defined purchasing-frequency groups:

| Number of orders | Project segment |
|---:|---|
| 1 | One-Time Buyer |
| 2–3 | Occasional Buyer |
| 4–7 | Repeat / Regular Buyer |
| 8 or more | VIP / Loyal Buyer |

These thresholds were chosen for this project to group customers by recorded order frequency. They are not universal industry definitions of customer value or loyalty.

The segmentation query was based on the `orders` table, so it classified customers with recorded orders. Customers registered in `customers` but with no orders would need to be included through a separate `LEFT JOIN`-based analysis.

## 5. Inventory Investigation

I examined inventory information using a `CASE` expression to assign descriptive stock categories based on stock quantity and sales values.

The categories used in the project included:

- Out of Stock
- Low Demand / Low Stock
- Restock Soon / Low Stock
- Healthy Stock
- Overstock
- Deadstock
- Not in a Category

This exercise helped me practice conditional logic and translate numeric values into labels that are easier to interpret.

The thresholds in the query are project-defined rules, not validated operational inventory standards. They should be reviewed with business context before being used to make real purchasing decisions. The order of `WHEN` conditions also matters: SQL returns the result for the first condition that matches.

The database's `reorder` table contained no records. As a result, I could not perform the planned analysis of frequently reordered products using that table.

## 6. Advanced SQL Practice

I also used a separate part of the project for SQL practice beyond the core business questions.

The concepts explored included:

- Subqueries.
- `HAVING` for filtering grouped results.
- Window functions.
- `RANK()` with `PARTITION BY`.
- `LAG()` for accessing a value from a preceding row.

These exercises helped me practice more advanced SQL syntax. They were practice queries and should be distinguished from the main business findings unless their results are explicitly used in the analysis.

## 7. Excel Visualization

After completing selected SQL analyses, I exported query results to CSV and worked with them in Microsoft Excel.

The visualizations created for the project were:

1. Top 10 Products by Revenue.
2. Revenue by Product Category.
3. Top 10 Customers by Spending.
4. Customer Spending Segmentation.

This step helped me practice moving query results from DBeaver into Excel and presenting analytical results visually.

## 8. Main Lessons

Through this project, I gained practical experience with:

- Exploring a PostgreSQL database and its metadata.
- Inspecting table structures, data types, and NULL values.
- Understanding relationships between tables before joining them.
- Aggregating order and order-line data without duplicating totals.
- Using `INNER JOIN` and `LEFT JOIN` according to the analysis goal.
- Applying `SUM()`, `COUNT()`, `AVG()`, `ROUND()`, and `EXTRACT()`.
- Organizing queries with CTEs and subqueries.
- Handling missing aggregate results with `COALESCE()`.
- Applying conditional logic with `CASE`.
- Practicing window functions such as `RANK()` and `LAG()`.
- Turning SQL query results into Excel visualizations.
- Recognizing dataset limitations before drawing business conclusions.

---

*This document summarizes the methodology and selected learning outcomes of the project. The executable SQL queries are available in `SQL/Store.sql`.*
