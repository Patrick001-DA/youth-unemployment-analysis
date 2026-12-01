# Global Youth Unemployment Analysis (2010–2014)

## Project Overview

This project explores youth unemployment rates across countries and economies between 2010 and 2014 using SQL and Python.

The objective is to analyze youth unemployment trends, compare countries, identify the highest and lowest unemployment rates, measure changes over time, and use data to generate meaningful insights.

This is an ongoing data analytics portfolio project demonstrating data cleaning, SQL querying, data manipulation, exploratory analysis, and visualization skills.

## Dataset

- **Dataset:** World Bank Youth Unemployment Dataset
- **Period:** 2010–2014
- **Records:** 219 rows
- **Original columns:** 7
- **Indicator:** Youth unemployment rate (%)
- **Age group:** 15–24 years

The dataset contains country-level observations as well as regional and other aggregate records.

## Tools & Technologies

- **MySQL** – Data querying and analysis
- **Python** – Data analysis
- **Pandas** – Data cleaning, transformation and manipulation
- **NumPy** – Numerical operations
- **Matplotlib** – Data visualization
- **Jupyter Notebook** – Analysis workflow

## Project Workflow

1. Data inspection and understanding
2. Data cleaning and standardization using Python
3. Missing-value and duplicate checks
4. Reshaping data from wide to long format
5. Exporting cleaned data to CSV
6. Importing the cleaned data into MySQL
7. SQL-based analysis
8. Python visualization
9. Interpretation and reporting of findings

## Analytical Questions

The project investigates:

1. Which countries had the highest youth unemployment rates in 2014?
2. Which countries had the lowest youth unemployment rates in 2014?
3. What was the average youth unemployment rate for each year?
4. Which countries experienced the largest increase between 2010 and 2014?
5. Which countries experienced the largest decrease between 2010 and 2014?
6. How did youth unemployment change for a selected country over the five years?
7. Which countries had a 2014 rate above the dataset-wide average?
8. How many records contain missing values?
9. Which countries experienced the largest unemployment-rate range between 2010 and 2014?
10. What patterns, findings and limitations can be identified?

## Project Progress

### Completed
- Dataset exploration
- Data cleaning and preparation using Python
- Data standardization
- Data reshaping
- SQL analysis through Question 7

### In Progress
- Remaining SQL analytical questions
- Further exploratory analysis
- Data visualization using Matplotlib
- Interpretation of results
- Final findings and recommendations

## Data Cleaning

The Python cleaning process involves:

- Inspecting dataset dimensions and structure
- Reviewing data types
- Checking missing values
- Identifying duplicate records
- Standardizing column names
- Cleaning country names and country codes
- Converting unemployment rates to numeric values
- Reshaping the dataset into long format
- Validating the cleaned data
- Exporting the cleaned dataset for SQL analysis

## Project Structure

```text
youth-unemployment-analysis/
│
├── data/
│   ├── original/
│   └── cleaned/
│
├── notebooks/
│   └── youth_unemployment_data_cleaning.ipynb
│
├── sql/
│   └── youth_unemployment_analysis.sql
│
├── visuals/
│
├── README.md
└── requirements.txt
```

## Key Skills Demonstrated

- Data cleaning and preprocessing
- SQL queries
- Filtering and sorting
- Aggregation
- Grouping
- Comparative analysis
- Data reshaping
- Exploratory data analysis
- Data visualization
- Analytical thinking

## Limitations

- The dataset covers only 2010–2014.
- Youth unemployment rates are percentages, not counts of unemployed young people.
- The dataset contains country observations and regional aggregates.
- Simple averages across countries do not represent population-weighted global unemployment.
- The data describes unemployment but does not establish its underlying causes.
- The data is historical and should not be used to describe current
