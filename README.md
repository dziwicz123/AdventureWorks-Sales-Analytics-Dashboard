# AdventureWorks Sales Analytics Dashboard

This project presents an interactive sales analytics dashboard created in **Microsoft Power BI** using the **AdventureWorksDW2025** data warehouse.

The dashboard was connected directly to a **SQL Server** database. The data was prepared with SQL views and then used in Power BI to build the data model, DAX measures, and interactive visualizations.

Project repository: **AdventureWorks-Sales-Analytics-Dashboard**

---

## Project Objective

The goal of this project was to create a complete Business Intelligence report for analyzing sales, products, customers, and time-based trends using data from the AdventureWorksDW2025 data warehouse.

The dashboard allows users to analyze:

- total sales,
- gross profit,
- gross margin,
- number of orders,
- number of customers,
- average order value,
- sales by country,
- sales by product category and subcategory,
- low-margin products,
- customer structure,
- sales seasonality,
- year-over-year sales changes.

---

## Technologies Used

- Microsoft Power BI
- SQL Server
- AdventureWorksDW2025
- SQL
- DAX
- Power Query
- GitHub

---

## Data Source

The project uses the **AdventureWorksDW2025** database.

AdventureWorksDW2025 is a sample Microsoft data warehouse commonly used for learning data modeling, business intelligence, and reporting.

The dashboard was connected directly to the SQL Server database. For reporting purposes, custom SQL views were created in the `bi` schema to simplify the data structure and prepare the data for analysis in Power BI.

---

## Data Model

The data was prepared as an analytical model based on a sales fact table and multiple dimension tables.

Main fact table:

- `FactInternetSales`

Main dimension tables:

- `DimDate`
- `DimCustomer`
- `DimProduct`
- `DimProductSubcategory`
- `DimProductCategory`
- `DimSalesTerritory`
- `DimPromotion`
- `DimCurrency`

Example database model layout:

![Database Model](images/database-model.png)

---

## Dashboard Structure

The report consists of four main pages:

1. **Executive Summary**
2. **Product Analysis**
3. **Customer Analysis**
4. **Time Analysis**

Each page includes filters that allow the user to analyze the data by:

- year,
- product category,
- sales territory country.

---

## 1. Executive Summary

The **Executive Summary** page presents the most important business KPIs in one view.

It includes:

- Total Sales,
- Gross Profit,
- Gross Margin %,
- Total Orders,
- Total Customers,
- Average Order Value,
- sales by country,
- sales by product category,
- sales trend over time,
- Top 10 products by sales.

![Executive Summary](images/executive-summary.png)

---

## 2. Product Analysis

The **Product Analysis** page focuses on product performance, categories, subcategories, and margins.

It includes:

- sales by product category,
- sales by product subcategory,
- sales share by category,
- gross margin analysis,
- low-margin products table.

![Product Analysis](images/product-analysis.png)

---

## 3. Customer Analysis

The **Customer Analysis** page presents customer-related insights and their contribution to sales.

It includes:

- total number of customers,
- total number of orders,
- average order value,
- sales by customer country,
- sales by gender,
- sales by education level.

![Customer Analysis](images/customer-analysis.png)

---

## 4. Time Analysis

The **Time Analysis** page is used to analyze sales over time.

It includes:

- Sales YTD,
- Sales Previous Year,
- Sales YoY %,
- sales seasonality by month,
- monthly sales by year,
- year-over-year sales comparison table.

![Time Analysis](images/time-analysis.png)

---

## Example DAX Measures

DAX measures were used to calculate the main business indicators in the dashboard.

### Total Sales

```DAX
Total Sales = 
SUM(bi_vw_FactInternetSales[SalesAmount])
```

### Gross Profit

```DAX
Gross Profit = 
SUM(bi_vw_FactInternetSales[GrossProfit])
```

### Gross Margin %

```DAX
Gross Margin % = 
DIVIDE([Gross Profit], [Total Sales])
```

### Average Order Value

```DAX
Average Order Value = 
DIVIDE([Total Sales], [Total Orders])
```

### Sales Previous Year

```DAX
Sales Previous Year = 
CALCULATE(
    [Total Sales],
    SAMEPERIODLASTYEAR(bi_vw_DimDate[FullDate])
)
```

### Sales YoY %

```DAX
Sales YoY % = 
DIVIDE(
    [Total Sales] - [Sales Previous Year],
    [Sales Previous Year]
)
```

## Key Dashboard Features

- Interactive filters for year, product category, and country.
- Page navigation between report sections.
- KPI cards with the most important business metrics.
- Sales analysis by products, customers, and regions.
- Time trend and seasonality analysis.
- Year-over-year sales comparison.
- Identification of low-margin products.
- Clean visual layout prepared for a BI portfolio project.

---

## Repository Structure

Suggested project structure:

```text
AdventureWorks-Sales-Analytics-Dashboard/
│
├── README.md
├── AdventureWorks Sales Analytics Dashboard.pbix
├── bi_project.sql
│
└── images/
    ├── executive-summary.png
    ├── product-analysis.png
    ├── customer-analysis.png
    ├── time-analysis.png
    └── database-model.png
```

---

## How to Run the Project

1. Download or restore the **AdventureWorksDW2025** database in SQL Server.
2. Run the `bi_project.sql` script to create views in the `bi` schema.
3. Open the Power BI file `AdventureWorks Sales Analytics Dashboard.pbix`.
4. If necessary, update the data source connection in Power BI:

```text
Transform data → Data source settings → Change Source
```

5. Refresh the report data:

```text
Home → Refresh
```

---

## Business Insights

Based on the dashboard, the following insights can be observed:

- products from the **Bikes** category generate the largest share of total sales,
- sales reached the highest level in 2013,
- the strongest sales markets include **United States** and **Australia**,
- some products generate low margins and require further analysis,
- customer analysis allows sales comparison by country, gender, and education level.
