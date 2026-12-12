Slytherin — Willy Wonka Chocolate Shop Sales Analysis x Valentine’s Day

Project Overview

This project is the end-of-module data analytics capstone completed by the Slytherin team at Ironhack. The objective is to analyze sales performance, product profitability, and seasonal trends—with a special focus on Valentine's Day impact—for Willy Wonka's chocolate factory network.

The analysis is built on a data pipeline that moves from raw data cleaning in Python, relational modeling and querying in MySQL, to final visual insights generated via Matplotlib and Seaborn.

Team Members (Slytherin)

Lineska
Edwin
Gert
Matthieu
Dataset Specifications

Source File: wonka_choc_factory.csv
Volume: 10,194 raw sales transactions
Temporal Scope: Order dates from January 3, 2021, to December 30, 2024
Data Structure: 18 fully cleaned columns categorized into 4 dimensions:
Order Details: order_date, ship_date, ship_mode, units
Product Details: product_name, division, price, cost, gross_profit
Customer Demographics: city, state, country, region, postal_code
Geospatial Coordinates: latitude, longitude
Data Pipeline & Architecture

1. Data Cleaning & Preprocessing (Python / Pandas)

Index Cleanup: Removed redundant or automatically generated indices.
Standardization: Converted all column names to strict snake_case and trimmed trailing whitespaces.
Type Casting: Formatted dates and numerical metrics into optimal data types for database ingestion.
2. Relational Database Modeling (MySQL)

Database Script: Harry Potter.sql
Entity-Relationship Diagram (ERD): erd_slytherin.mwb
Schema Design: Normalization of the flat CSV into a star/snowflake schema featuring 4 core tables:
factory
customer
products
ordering (Fact table utilizing Foreign Keys and Auto-Incremented Keys)
3. SQL Analytics & Insights (Insight.sql)

The analysis focuses on answering strategic business questions:

Geographical Performance: Sales distribution by state and Year-over-Year (YoY) evolution (2024 vs. 2023).
Profitability Mapping: Product classification into High, Medium, and Low margin categories based on gross margin percentages.
Operational Volume: Total distribution volumes handled per factory.
Customer Lifetime Value (CLV): Identification of the Top 10 VIP customers.
Seasonality & Valentine's Day Focus: Evaluation of monthly sales trends with an isolated deep-dive into the peak period of February 5th to February 14th to determine its exact share of annual revenue.
Data Quality & Logistics Watchpoints

Important Logistics Note (Slytherin To-Do):

During exploration, an anomaly was found in the shipping metrics: shipping dates range from 2026 to 2030, resulting in calculated lead times between 2000 and 2011 days (with a median of 2004 days).

Team Assumption & Fix: The baseline value of 2000 likely encodes "Same Day" shipping. To perform accurate logistics or supply chain analysis, 2000 days must be subtracted from the lead times within the Python preprocessing pipeline before evaluating shipping efficiency.

Repository Structure

data/

raw/ # Original wonka_choc_factory.csv

cleaned/ # Preprocessed CSV ready for SQL import

notebooks/

data_cleaning.ipynb # Pandas cleaning pipeline

sql/

Harry Potter.sql # Database schema and table creation

erd_slytherin.mwb # MySQL Workbench ERD file

Insight.sql # Analytical queries

visualizations/ # Matplotlib & Seaborn exported charts

README.md # Project documentation

How to Run the Project

Clone the repository:
git clone https://github.com
Environment Setup: Install required Python libraries:
pip install pandas matplotlib seaborn
Run Preprocessing: Execute the Jupyter notebook or script in notebooks/ to clean the raw data.
Database Ingestion:
Open MySQL Workbench.
Run Harry Potter.sql to build the schema.
Import the cleaned data into the respective tables.
Run Insights: Execute Insight.sql to generate business report tables.
