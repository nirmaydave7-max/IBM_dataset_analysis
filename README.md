# IBM Telco Customer Churn Analysis

An end-to-end Data Analytics project focused on analysing customer churn in the telecommunications industry using Excel, SQL, Python, and Power BI. The project explores customer behaviour, identifies churn patterns, and provides business insights to support customer retention strategies.

## Project Overview

Customer churn is a major challenge for telecommunications companies, as losing customers directly affects revenue and business growth.

This project analyses customer demographics, services, contracts, payment methods, customer status, and churn-related information to identify factors associated with customer attrition.

The objective is to understand:
- Why customers leave the company.
- Which customer segments have higher churn rates.
- How contract types and internet services influence churn.
- How customer tenure and payment methods relate to churn.
- What strategies could help improve customer retention.

## Dataset Description

**Dataset:** IBM Telco Customer Churn  
**Total Customers:** 7,043  
**Total Tables:** 5

The dataset consists of the following tables:

| Table | Description |
|---|---|
| Demographics | Customer age, gender, marital status, dependents, and demographic information |
| Location | Customer city, state, ZIP code, and geographical coordinates |
| Population | Population details based on ZIP codes |
| Services | Internet services, contract types, payment methods, tenure, charges, and revenue information |
| Status | Customer status, churn value, churn category, churn reason, churn score, and CLTV |

## Tools & Technologies

- **Microsoft Excel:** Data inspection, cleaning, and preparation.
- **Power Query:** Data transformation and preprocessing.
- **MySQL:** Database creation, data management, joins, and SQL analysis.
- **Python:** Exploratory Data Analysis (EDA).
- **Pandas & NumPy:** Data manipulation and numerical analysis.
- **Matplotlib & Seaborn:** Data visualization.
- **Power BI:** Interactive dashboard development and DAX measures.
- **Jupyter Notebook:** Python development environment.
- **GitHub:** Project documentation and version control.

## Project Workflow

### 1. Data Cleaning & Preparation – Excel and Power Query

- Inspected the five datasets and their structures.
- Identified missing values and inconsistencies.
- Performed data cleaning and transformation.
- Standardized columns and prepared datasets for analysis.

### 2. SQL Analysis – MySQL

- Created the `IBM_dataset_analysis` database.
- Imported all five tables into MySQL.
- Established relationships between tables using Customer ID and ZIP Code.
- Performed SQL analysis using:
  - SELECT, WHERE, GROUP BY and ORDER BY.
  - INNER JOIN, LEFT JOIN and other joins.
  - Aggregate functions.
  - Subqueries and conditional statements.
- Analysed customer demographics, service subscriptions, churn patterns, and revenue-related metrics.

### 3. Exploratory Data Analysis – Python

Used Pandas, NumPy, Matplotlib, and Seaborn to perform exploratory analysis.

Key areas explored:
- Customer demographics and segmentation.
- Customer status and churn distribution.
- Churn categories and reasons.
- Internet service and contract types.
- Payment methods and subscribed services.
- Customer tenure and monthly charges.
- Customer Lifetime Value (CLTV).
- Revenue and geographical distribution.

### 4. Interactive Dashboard – Power BI

Developed an interactive Customer Churn Analysis Dashboard to present important KPIs and business insights.

**Dashboard Features:**

- Total Churned Customers.
- Overall Churn Rate.
- Total Customers.
- Revenue at Risk.
- Customer Status Distribution.
- Churn Reason Distribution.
- Churn Rate by Internet Service.
- Churn Rate by Contract Type.
- Payment Method Distribution.
- CLTV by Tenure.
- Top 10 Cities by Customer Count.

**Interactive Slicers:**
- Internet Service.
- Contract.
- Device Protection Plan.
- Online Security.
- Payment Method.
- Online Backup.

DAX measures were created to calculate customer counts, churn rate, and other key performance indicators.

## Key Dashboard Metrics

| KPI | Result |
|---|---:|
| Total Customers | 7,043 |
| Total Churned Customers | 1,869 |
| Overall Churn Rate | 26.54% |

The dashboard also provides interactive analysis of customer segments, churn reasons, revenue, and service-related patterns.

## Business Insights & Analytical Focus

The project focuses on understanding customer churn through different business dimensions:

1. **Contract Analysis:** Examining churn differences between month-to-month, one-year, and two-year contracts.
2. **Internet Service Analysis:** Comparing churn rates across Fiber Optic, DSL, and other internet-service categories.
3. **Payment Method Analysis:** Investigating customer distribution and churn patterns across payment methods.
4. **Customer Segmentation:** Understanding churn behaviour across different customer groups.
5. **Customer Lifetime Value:** Exploring the relationship between customer tenure and CLTV.
6. **Churn Reasons:** Identifying the major reasons reported by customers who left the company.

These findings can help businesses identify high-risk customer segments and develop more effective customer retention strategies.

## Project Outcome

This project provided practical experience in the complete data analytics lifecycle, from data cleaning and database management to exploratory analysis and interactive dashboard development.

It demonstrates the application of multiple analytical tools to transform raw business data into meaningful insights.

## Repository

**GitHub:** https://github.com/nirmaydave7-max/IBM_dataset_analysis

## Author

**Nirmay Dave**

Data Analytics | Excel | SQL | Python | Power BI
