IBM Telco Customer Churn Analysis

Author: Nirmay Dave

Project Overview

This project is an end-to-end Data Analyst portfolio project based on the IBM Telco Customer Churn dataset.

The project follows a complete data-analysis workflow using:

Excel / Power Query for data cleaning, transformation, pivot tables, and dashboarding
SQL for database creation, relationships, JOINs, aggregations, window functions, and business analysis
Python for exploratory data analysis, statistics, correlation analysis, and visualization
Power BI planned as a future addition for an interactive consolidated dashboard

The main objective is to analyze customer demographics, services, revenue, churn behavior, customer value, and geographic patterns.

Project Structure
ibm_telco_folder/
│
├── csv_files/
│   ├── Demographics CSV
│   ├── Location CSV
│   ├── Population CSV
│   ├── Services CSV
│   └── Status CSV
│
├── excel_files/
│   ├── Demographics Excel
│   ├── Location Excel
│   ├── Population Excel
│   ├── Services Excel
│   ├── Status Excel
│   └── Excel Dashboard
│
├── sql_analysis/
│   ├── SQL Analysis Queries
│   ├── SQL Import Script
│   └── Table Relationships.png
│
├── python_analysis/
│   └── IBM_data_analysis_complete.ipynb
│
└── README.md

The Excel Dashboard will be added to the excel_files folder as part of the project.

1. Dataset Structure

The project is divided into five related tables.

Demographics

Contains customer demographic information:

Customer ID
Gender
Age
Senior Citizen
Married
Dependents
Number of Dependents
Location

Contains customer geographic information:

Location ID
Customer ID
Country
State
City
ZIP Code
Latitude
Longitude
Population

Contains population information associated with ZIP codes.

Services

Contains customer service and financial information:

Tenure
Offer
Phone Service
Internet Service
Internet Type
Online Security
Online Backup
Device Protection Plan
Premium Tech Support
Streaming Services
Contract
Paperless Billing
Payment Method
Monthly Charge
Total Charges
Total Refunds
Total Extra Data Charges
Total Long Distance Charges
Total Revenue
Status

Contains customer satisfaction and churn information:

Customer Status
Churn Label
Churn Value
Churn Score
CLTV
Churn Category
Churn Reason
2. Excel & Power Query

Excel was used as an important part of the data preparation and analysis workflow.

Data Cleaning

Power Query was used to:

Inspect the source data
Clean and prepare the tables
Handle missing values
Standardize the data
Prepare the tables for SQL analysis
Maintain separate cleaned Excel tables

Special attention was given to fields such as Offer, where missing values were handled appropriately for analysis rather than blindly replacing or removing records.

Excel Analysis

The Excel section contains:

Cleaned datasets
Pivot tables
Customer analysis
Churn analysis
Revenue analysis
Service analysis
Geographic analysis
Dashboard
Excel Dashboard

An Excel dashboard will be included in the excel_files folder.

The dashboard will focus on significant business KPIs and analysis such as:

Total Customers
Churn Rate
Total Revenue
Average Monthly Charge
Average Tenure
Churn by Contract
Churn by Internet Service
Churn by Demographics
Revenue Analysis
Geographic Analysis
3. SQL Analysis

The SQL section demonstrates relational database analysis using the five tables.

Database Relationships

The main customer-level relationship is based on:

Customer ID

The geographic relationship is based on:

Location ZIP Code
        ↓
Population ZIP Code
Main Relationships
                    Demographics
                    PK: Customer ID
                          │
             ┌────────────┼────────────┐
             │            │            │
             ▼            ▼            ▼
         Location      Services      Status
         PK:           PK:           PK:
         Location ID   Service ID    Status ID
         FK:           FK:           FK:
         Customer ID   Customer ID   Customer ID
             │
             │ FK: ZIP Code
             ▼
         Population
         PK: Population ID
         UNIQUE: ZIP Code

The complete relationship structure is also included as a PNG file inside the sql_analysis folder.

SQL Work Includes
Database creation
Table creation
CSV import
Primary keys
Foreign keys
Data validation
INNER JOINs
Multiple-table JOINs
GROUP BY
Aggregate functions
Filtering
CASE-based analysis
Window functions
Ranking
Customer-level analysis
Business Analysis

The SQL analysis covers questions such as:

Customer churn by gender
Customer churn by age
Customer churn by dependents
Churn by internet service
Churn by offers
Revenue by customer segment
Revenue by services
Churn by geographic area
Revenue by city
Population vs customer activity
City revenue ranking
High-revenue and high-churn segments
Customer-level churn profiles
4. Python Analysis

The Python analysis is available in:

python_analysis/
└── IBM_data_analysis_complete.ipynb

The notebook uses the main Python data-analysis libraries:

Pandas
NumPy
Matplotlib
Seaborn

The Python analysis focuses on meaningful exploratory analysis rather than repeating every SQL query.

Customer Demographic Analysis

Includes:

Gender distribution
Age distribution
Senior citizen analysis
Marital status
Dependents
Demographic churn analysis
Churn by age group
Churn Analysis

Includes:

Overall churn rate
Churned vs retained customers
Churn categories
Top churn reasons
Service Analysis

Includes:

Internet Service vs churn
Contract vs churn
Tenure distribution
Offer vs churn
Payment Method vs churn
Revenue Analysis

Includes:

Revenue statistics
Monthly charge distribution
Revenue by churn status
Monthly charge by churn status
Tenure vs churn
Customer Value & Risk

Includes:

Churn Score
CLTV
Churn Score vs actual churn
CLTV vs Churn Score
Geographic Analysis

Includes:

Top cities by revenue
City-level churn rates
Customer distribution by geography

Since the current location data is concentrated in California, the Python analysis focuses on city-level geographic analysis rather than forcing a state-level comparison.

Population Analysis

Includes:

ZIP-code population
Customer count
Revenue
Population vs customer count
Statistical Analysis

Includes:

Descriptive statistics
Numeric variable analysis
Correlation analysis
Correlation heatmap

Visualizations use different colors for different analyses and include value labels on relevant bar charts to improve readability.

5. End-to-End Workflow
                 IBM TELCO DATASET
                         │
                         ▼
                    CSV FILES
                         │
                         ▼
              POWER QUERY / EXCEL
              Cleaning & Preparation
                         │
                         ▼
                  CLEANED TABLES
                         │
             ┌───────────┴───────────┐
             ▼                       ▼
       SQL ANALYSIS            PYTHON ANALYSIS
             │                       │
       ┌─────┴─────┐           ┌─────┴─────┐
       │           │           │           │
     JOINs     Aggregation     EDA     Visualization
       │           │           │           │
       │       Window          Statistics  Correlation
       │       Functions
       │
       ▼
   BUSINESS QUESTIONS
             │
             ▼
       EXCEL DASHBOARD
             │
             ▼
       FUTURE POWER BI
6. Tools & Technologies
Tool	Purpose
Excel	Data exploration, Pivot Tables and Dashboard
Power Query	Data cleaning and transformation
MySQL	Database creation and SQL analysis
Python	EDA and statistical analysis
Pandas	Data manipulation
NumPy	Numerical analysis
Matplotlib	Visualization
Seaborn	Statistical visualization
Power BI	Planned interactive dashboard
7. Key Skills Demonstrated

This project demonstrates practical skills in:

Data cleaning
Data transformation
Exploratory Data Analysis
Excel
Power Query
Pivot Tables
Dashboard development
SQL
Database relationships
Primary and Foreign Keys
JOINs
Aggregation
Window Functions
Ranking
Python
Pandas
NumPy
Matplotlib
Seaborn
Statistical analysis
Data visualization
Business-oriented analysis
8. Future Inclusion — Power BI Dashboard

A Power BI dashboard will be added as the next stage of the project.

The planned dashboard will consolidate the major findings from the Excel, SQL, and Python analysis into an interactive BI report.

Planned components include:

Customer KPIs
Churn KPIs
Revenue KPIs
Churn by demographics
Churn by services
Churn by contract
Revenue analysis
Geographic analysis
Customer value and risk indicators
Interactive slicers
Drill-down analysis

The Power BI dashboard will serve as the final interactive reporting layer of the project.

9. Project Objective

The overall objective is to demonstrate an end-to-end Data Analyst workflow:

Raw Data
   ↓
Data Cleaning
   ↓
Data Validation
   ↓
Database Design
   ↓
SQL Business Analysis
   ↓
Python EDA & Statistics
   ↓
Excel Dashboard
   ↓
Power BI Dashboard

This project brings together multiple analytical tools while keeping each tool focused on a different stage of the data-analysis process.

Author

Nirmay Dave

Data Analyst Portfolio Project
IBM Telco Customer Churn Analysis
