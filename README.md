# Superstore Dataset Cleaning Project (MySQL)

## Project Overview

This project demonstrates a complete data cleaning workflow using MySQL on the Superstore Sales dataset. The objective was to transform the raw dataset into a clean, consistent, and analysis-ready dataset by identifying and correcting data quality issues.

The project highlights practical SQL data cleaning techniques commonly used by data analysts and data scientists before performing exploratory data analysis (EDA), reporting, or predictive modeling.

---

## Objectives

* Inspect the dataset for data quality issues.
* Identify and remove duplicate records.
* Standardize text values for consistency.
* Convert columns to appropriate data types.
* Clean and format date columns.
* Handle missing or blank values where necessary.
* Produce a reliable dataset suitable for further analysis.

---

## Dataset

* **Dataset:** Superstore Dataset
* **Source:** Kaggle
* **Author:** Vivek Chowdhury
* **Database:** MySQL

---

## Data Cleaning Tasks Performed

The following data cleaning steps were completed:

* Created a staging table to preserve the original dataset.
* Inspected the dataset for duplicates.
* Removed duplicate records using SQL window functions.
* Standardized text values for consistency.
* Corrected inconsistent formatting where applicable.
* Converted date columns into the appropriate MySQL date format.
* Checked for missing and blank values.
* Validated data integrity after cleaning.
* Produced a final cleaned dataset ready for analysis.

---

## SQL Techniques Used

This project demonstrates the use of:

* SELECT
* CREATE TABLE
* INSERT INTO
* UPDATE
* DELETE
* ALTER TABLE
* ROW_NUMBER()
* Common Table Expressions (CTEs)
* Window Functions
* STR_TO_DATE()
* WHERE

---

## Project Files

This repository contains:

* **README.md** — Project documentation.
* **superstore_data_cleaning.sql** — SQL script containing all data cleaning steps.
* **superstore_cleaned.csv** — Final cleaned dataset.
* **superstore_original.csv** — Original raw dataset.

---

## Skills Demonstrated

* SQL Data Cleaning
* Data Quality Assessment
* Duplicate Detection
* Data Standardization
* Data Transformation
* Data Validation
* MySQL
* Problem Solving
* Documentation

---

## Outcome

The raw Superstore dataset was successfully cleaned and prepared for downstream tasks such as exploratory data analysis, dashboard creation, and machine learning. The resulting dataset is more accurate, consistent, and suitable for business analysis.

---

## Future Improvements

Future work may include:

* Exploratory Data Analysis (EDA)
* Sales trend analysis
* Customer segmentation
* Profitability analysis
* Interactive dashboards using Power BI or Tableau
* Predictive modeling using Python

---

## Author

**Steven**

Aspiring Data Scientist passionate about transforming raw data into meaningful insights through SQL, Python, machine learning, and data visualization.

---

## Connect

If you have suggestions or feedback, feel free to connect or open an issue in this repository.
