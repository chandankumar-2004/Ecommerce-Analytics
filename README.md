# Ecommerce Sales Analysis (SQL + Python)

Exploratory data analysis of the Online Retail II dataset from the UCI Machine Learning Repository, using MySQL for querying and Python for loading and cleaning the data.

## Dataset

- **Source:** UCI Machine Learning Repository, Online Retail II dataset
- **Raw rows:** 525,461 transactions
- **Period:** December 2010 to December 2011
- **Cleaned rows:** 407,664 transactions, 4,312 customers and 4,017 products after removing cancellations, missing customer IDs, and non-positive quantities and prices

## Key Findings

- **Total revenue:** £8,832,003.26
- **Top country:** United Kingdom, £7,414,755.95 (83.95% of revenue)
- **Top customer:** Customer 14646, £279,489.02
- **Top product:** PAPER CRAFT, LITTLE BIRDIE, £168,469.60
- **Peak month:** November 2011, £1,161,817.38
- **Repeat customers:** 65.56% (2,845 of 4,339 customers ordered more than once)
- **Average order value:** £534.40

## Project Files

- `Schema.sql` - table creation
- `Queries.sql` - analysis queries
- `data_loader.ipynb` - loads the cleaned data into MySQL
- `EDA.ipynb` - exploratory analysis

## Setup

1. Run `Schema.sql` in MySQL to create the database and table.
2. Run `data_loader.ipynb` to load the cleaned data.
3. Run the queries in `Queries.sql`, or open `EDA.ipynb` for the full analysis.
