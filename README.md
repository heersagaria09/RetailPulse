# 🛍️ RetailPulse — Business Sales Intelligence Dashboard

> **RetailPulse** is a sales analysis and business intelligence project built using Python, MySQL, and Power BI. It explores sales, profit, customers, product categories, regions, and order trends using the Superstore dataset.

## 📊 Dashboard Preview

The Power BI dashboard brings the key business metrics and interactive analysis into one view.

![RetailPulse Power BI Dashboard](images/RetailPulse_Dashboard.png)

## 🎯 Project Objectives

- Analyze overall sales, profit, orders, and customer performance.
- Compare sales across product categories and business regions.
- Explore sales trends over time.
- Examine customer segments and product-level performance.
- Present key metrics and comparisons in an interactive Power BI dashboard.

## 🧰 Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn — data understanding, cleaning, and exploratory analysis.
- **MySQL:** SQL queries, aggregations, grouping, filtering, and business analysis.
- **Power BI:** KPI cards, charts, and interactive slicers for dashboard reporting.
- **Dataset:** Superstore sales dataset.

## 📁 Project Structure

```text
RetailPulse/
│
├── dashboard/
│   └── RetailPulse_Dashboard.pbix
│
├── dataset/
│   ├── raw_superstore.csv
│   └── superstore.csv
│
├── images/
│   ├── RetailPulse_Dashboard.png
│   └── sql_queries/
│       ├── sql-query-01.jpg
│       ├── sql-query-02.jpg
│       ├── ...
│       └── sql-query-16.jpg
│
├── notebooks/
│   └── sales_analysis.ipynb
│
├── sql/
│   ├── RetailPulse_Sales_Analysis_Cleaned.sql
│   └── RetailPulse_Sales_Analysis.sql
│
├── README.md
└── .gitignore
```

## 🗄️ SQL Analysis Evidence

The following screenshots are captured directly from MySQL Workbench. They are included as image evidence of the executed SQL statements and result grids; the values have not been manually retyped into this README.

<details>
<summary>🔎 View all 16 MySQL query screenshots</summary>

### Query screenshot 01
![SQL query 01](images/sql_queries/sql-query-01.jpg)

### Query screenshot 02
![SQL query 02](images/sql_queries/sql-query-02.jpg)

### Query screenshot 03
![SQL query 03](images/sql_queries/sql-query-03.jpg)

### Query screenshot 04
![SQL query 04](images/sql_queries/sql-query-04.jpg)

### Query screenshot 05
![SQL query 05](images/sql_queries/sql-query-05.jpg)

### Query screenshot 06
![SQL query 06](images/sql_queries/sql-query-06.jpg)

### Query screenshot 07
![SQL query 07](images/sql_queries/sql-query-07.jpg)

### Query screenshot 08
![SQL query 08](images/sql_queries/sql-query-08.jpg)

### Query screenshot 09
![SQL query 09](images/sql_queries/sql-query-09.jpg)

### Query screenshot 10
![SQL query 10](images/sql_queries/sql-query-10.jpg)

### Query screenshot 11
![SQL query 11](images/sql_queries/sql-query-11.jpg)

### Query screenshot 12
![SQL query 12](images/sql_queries/sql-query-12.jpg)

### Query screenshot 13
![SQL query 13](images/sql_queries/sql-query-13.jpg)

### Query screenshot 14
![SQL query 14](images/sql_queries/sql-query-14.jpg)

### Query screenshot 15
![SQL query 15](images/sql_queries/sql-query-15.jpg)

### Query screenshot 16
![SQL query 16](images/sql_queries/sql-query-16.jpg)

</details>

## 📈 Dashboard Components

- **KPI cards:** Total Sales, Total Profit, Total Orders, Total Customers, Profit Margin, and Average Order Value.
- **Sales by Category:** compares Technology, Furniture, and Office Supplies.
- **Sales Trend:** displays sales over time.
- **Profit by Region:** compares regional profitability.
- **Interactive filters:** Region, Segment, and Category.

## ▶️ How to Run

1. Clone or download this repository.
2. Open the SQL script in `sql/RetailPulse_Sales_Analysis.sql` using MySQL Workbench.
3. Connect to your local MySQL instance and select the `retailpulse` schema.
4. Run the required SQL statements against the `superstore` table.
5. Open `notebooks/sales_analysis.ipynb` to review the Python analysis.
6. Open `dashboard/RetailPulse_Dashboard.pbix` in Power BI Desktop to explore the dashboard.

## 📝 Notes

- Keep the folder names and image paths unchanged so that the screenshots render correctly on GitHub.
- The dashboard preview is stored at `images/RetailPulse_Dashboard.png`.
- All 16 SQL screenshots are stored at `images/sql_queries/`.
- The SQL screenshots are retained as visual evidence of the MySQL Workbench query outputs.

---

**RetailPulse | Business Sales Intelligence Dashboard**

---

## 👨‍💻 Developer

**Heer Sagaria**

B.Tech Computer Science & Engineering

Machine Learning & Data Analytics Enthusiast

---

## ⭐ Project Category

**Data Analytics | SQL | Python | Power BI | Business Intelligence**
