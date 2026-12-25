# Superstore Sales Analytics Dashboard

## Project Overview

An end-to-end Data Analytics project designed to analyse global retail sales, profitability, customer behaviour and business performance using Python, SQL and Power BI.

The project analyses 51,290 retail sales records to identify business trends, evaluate performance and generate actionable insights for data-driven decision-making.

## Project Objectives

- Analyse overall sales and profitability.
- Identify top-performing products and categories.
- Evaluate regional sales performance.
- Understand customer purchasing behaviour.
- Analyse the relationship between discounts and profitability.
- Develop an interactive Power BI dashboard.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data analysis |
| Pandas | Data cleaning and manipulation |
| NumPy | Numerical analysis |
| Matplotlib | Data visualization |
| Seaborn | Exploratory data analysis |
| SQLite | SQL-based business analysis |
| Google Colab | Development environment |
| Power BI | Interactive dashboard |
| DAX | Business KPI calculations |
| GitHub | Project version control |

## Dataset Overview

- Total records: 51,290
- Original columns: 27
- Processed columns: 30
- Analysis period: 2011–2014

The dataset contains information about orders, customers, products, sales, profits, discounts, geographical regions and shipping details.

## Project Workflow

1. Data collection
2. Data understanding
3. Data cleaning and preprocessing
4. Feature engineering
5. Exploratory Data Analysis (EDA)
6. SQL-based business analysis
7. Power BI dashboard development
8. KPI validation
9. Business insights and recommendations

## Data Cleaning and Preprocessing

- Examined dataset structure and data types.
- Checked missing values and duplicate records.
- Converted order and shipping dates into datetime format.
- Performed statistical analysis.
- Created additional features such as shipping duration, order month and order year.
- Exported the processed dataset for Power BI visualization.

## SQL Analysis

Performed business analysis using SQLite within Google Colab.

SQL concepts include:

- SELECT and WHERE
- GROUP BY and ORDER BY
- HAVING
- Aggregate functions
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Records | 51,290 |
| Total Sales | 12.64M |
| Total Profit | 1.47M |
| Total Orders | 25,035 |
| Total Customers | 4,873 |
| Total Quantity Sold | 178,312 |
| Profit Margin | 11.61% |

## Power BI Dashboard

![Superstore Sales Analytics Dashboard](dashboard.png.png)

### Dashboard Features

- Total Sales, Total Profit, Total Orders and Profit Margin KPI cards.
- Sales by Category.
- Profit by Region.
- Sales Trend Analysis.
- Sales by Customer Segment.
- Top 10 Products by Sales.
- Discount vs Profit Analysis.
- Sales by Shipping Mode.
- Interactive slicers for Year, Region, Category and Segment.

## Key Business Insights

- Technology generated the highest sales among product categories.
- The Consumer segment contributed the largest share of total sales.
- The Central region generated the highest overall profit.
- Standard Class contributed the highest sales among shipping modes.
- Overall sales showed growth during the analysis period.
- Some products generated losses despite contributing to sales revenue.

## Business Recommendations

- Prioritize high-performing and profitable products.
- Review discount strategies for loss-making products.
- Improve sales strategies in underperforming regions.
- Strengthen customer retention initiatives.
- Monitor shipping costs and delivery efficiency.
- Track profitability alongside revenue when making business decisions.

## Data Validation

Cross-validated key performance indicators between Python and Power BI.

Identified and corrected a Power Query duplicate-removal step that reduced the number of transaction records, improving the consistency of dashboard calculations.

## Repository Structure

```text
Superstore-Sales-Analytics/
├── Dataset/
├── notebook/
│   └── SalesDataAnalysis.ipynb
├── sql/
│   └── sales_analysis.sql
├── powerbi/
│   └── superstoree.pbix
├── dashboard.png.png
└── README.md
```

## How to Run the Project

1. Clone or download the repository.
2. Open the Jupyter notebook in Google Colab.
3. Upload the original dataset and verify the input filename.
4. Execute the Python and SQLite analysis cells.
5. Open the Power BI file using Power BI Desktop.
6. Update the dataset source path if required.
7. Explore the interactive dashboard using slicers.

## Conclusion

This project demonstrates practical skills in data cleaning, exploratory data analysis, SQL querying, business intelligence, data visualization and analytical problem-solving.

It transforms raw retail data into meaningful business insights through an end-to-end analytics workflow.

## Author

**Jonnalagadda Venkata Datta Sai Kumar**

B.Tech – Computer Science and Engineering (Data Science)

Aspiring Data Analyst | Python | SQL | Power BI

GitHub: [venkatadattasaikumar](https://github.com/venkatadattasaikumar)
