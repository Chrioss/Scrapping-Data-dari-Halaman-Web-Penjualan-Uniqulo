# Uniqlo Product Web Scraping

## Project Overview
This project aims to collect product data from the Uniqlo online store using web scraping techniques. The scraped data includes product name, gender category, price, and product rating.

The collected data is stored in a structured dataset and imported into a PostgreSQL database for further analysis and exploration.

This project demonstrates the process of **data extraction, storage, and basic data preparation** for analytical purposes.

---

## Data Description

The dataset contains the following columns:

| Column | Description |
|------|------|
| id | Unique identifier for each product |
| nama_produk | Name of the product |
| gender | Product category based on gender |
| harga | Product price (in Indonesian Rupiah) |
| rating | Customer rating of the product |

Example data:

| id | nama_produk | gender | harga | rating |
|---|---|---|---|---|
| 1 | HEATTECH Beanie | Uniseks | 299000 | 5 |
| 2 | HEATTECH Syal Rajut | Uniseks | 499000 | 4.8 |
| 3 | AIRism Katun Gaun Flare | Wanita | 399000 | 5 |

---

## Database Structure

The scraped data is stored in a PostgreSQL table called **staging**.

```sql
CREATE TABLE staging (
    id SERIAL PRIMARY KEY,
    nama_produk VARCHAR,
    gender VARCHAR,
    harga INTEGER,
    rating FLOAT
);
```

The data is imported from a CSV file into the staging table.

```sql
COPY staging (nama_produk, gender, harga, rating)
FROM 'C:\Temp\Milestone1.csv'
DELIMITER ','
CSV HEADER;
```

Since the dataset is relatively simple, the data does not require normalization and is stored in a single table.

---

## Project Workflow

The workflow of this project consists of the following steps:

1. **Web Scraping**
   - Extract product information from the Uniqlo website.

2. **Data Storage**
   - Store the scraped data into a CSV file.

3. **Database Import**
   - Import the CSV dataset into PostgreSQL.

4. **Data Exploration**
   - Inspect and analyze the data using SQL queries.

---

## Tools and Technologies

This project uses the following tools:

- Python
- BeautifulSoup
- Requests
- Pandas
- PostgreSQL
- Jupyter Notebook

---

## Example Query

To view the stored data:

```sql
SELECT * FROM staging;
```

---

## Project Purpose

This project demonstrates the ability to:

- Perform web scraping from an e-commerce website
- Extract structured product data
- Store data into a relational database
- Prepare datasets for further analysis

---

## Author

Christian August H. Ambarita  
Data Analyst Enthusiast
