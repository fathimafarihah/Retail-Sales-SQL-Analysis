# Retail Sales SQL Analysis

## Project Overview
This project demonstrates basic SQL database management and data analysis using Microsoft SQL Server.

The project includes:
- Database creation
- Table creation
- Data insertion
- Revenue analysis using SQL queries
- Aggregation and sorting techniques

## Technologies Used
- Microsoft SQL Server 2022
- SQL Server Management Studio (SSMS)
- SQL

## Database Structure

### Table: Sales

| Column | Data Type |
|----------|----------|
| SaleID | INT |
| ProductName | VARCHAR(100) |
| Category | VARCHAR(50) |
| Quantity | INT |
| Price | DECIMAL(10,2) |
| SaleDate | DATE |

## Sample Data

The Sales table contains sample sales records for products from different categories such as Electronics and Furniture.

## SQL Queries Performed

### View All Sales Records

```sql
SELECT * FROM dbo.Sales;
```

### Revenue by Category

```sql
SELECT
    Category,
    SUM(Quantity * Price) AS Revenue
FROM dbo.Sales
GROUP BY Category;
```

### Revenue by Product

```sql
SELECT
    ProductName,
    Quantity * Price AS Revenue
FROM dbo.Sales
ORDER BY Revenue DESC;
```

## Results

### Sales Table
![Sales Table](sales_table.png)

### Revenue by Category
![Category Revenue](category_revenue.png)

### Revenue by Product
![Product Revenue](product_revenue.png)

## Key Insights

- Electronics generated the highest revenue (£3600).
- Furniture generated £780 in revenue.
- Laptop was the highest revenue-generating product.
- SQL aggregation functions helped identify revenue trends across categories.

## Learning Outcomes

Through this project, I learned:

- Creating databases and tables
- Inserting and querying data
- Using aggregate functions
- Using GROUP BY and ORDER BY clauses
- Performing basic business data analysis with SQL

## Author

Fathima Farihah