# E-Commerce ETL Pipeline Using Python and MySQL

## Project Overview
This project implements an ETL (Extract, Transform, Load) pipeline using Python and MySQL. It extracts e-commerce data from multiple CSV and Excel files, performs data cleaning and transformation using Pandas, and loads the processed data into a MySQL database.

The project manages five datasets: Products, Users, Orders, Payments, and Reviews.

## Technologies Used
- Python
- MySQL
- Pandas
- MySQL Connector
- Jupyter Notebook
- Excel and CSV
- OpenPyXL

## Database Design

The project uses an `ecomm` database containing five relational tables:

1. **Products** – Stores product details, descriptions, prices, stock quantities, and categories.
2. **Users** – Stores usernames, email addresses, passwords, and addresses.
3. **Orders** – Stores order dates, total amounts, user references, and email addresses.
4. **Payments** – Stores payment methods, payment dates, amounts, and order references.
5. **Reviews** – Stores product reviews, ratings, and user references.

Primary keys, AUTO_INCREMENT, and foreign key constraints are used to maintain database relationships.

## ETL Process

### 1. Extract
- Read CSV files using Pandas `read_csv()`.
- Read Excel files using Pandas `read_excel()`.
- Load data into Pandas DataFrames.

### 2. Transform
- Handle missing values using `fillna()`.
- Convert numeric columns using `pd.to_numeric()`.
- Convert date columns using `pd.to_datetime()`.
- Replace invalid values.
- Generate unique fallback email addresses using a custom Python function.
- Map old user, product, and order IDs to newly generated MySQL IDs.
- Remove records with missing foreign key mappings.

### 3. Load
- Establish database connectivity using MySQL Connector.
- Insert cleaned records into MySQL tables.
- Use `cursor.execute()` for SQL insert operations.
- Use `conn.commit()` to save database changes.

### 4. Data Verification
- Verify inserted record counts using a custom Python function.
- Compare actual MySQL table records with expected DataFrame records.

## Python Functions

### 1. generate_unique_email(index)
Generates a unique fallback email address for invalid or missing email entries.

### 2. verify_record_count(table_name, expected_count)
Checks the number of records inserted into a MySQL table and verifies whether it matches the expected count.

## Project Files

| File Name | Description |
|---|---|
| ETL_Pro.ipynb | Python ETL implementation |
| ETL.sql | MySQL database and table creation |
| orders_data - orders_data.csv | Orders dataset |
| payments_data.xlsx | Payments dataset |
| products_data - products_data.csv | Products dataset |
| reviews_data.xlsx | Reviews dataset |
| users_data - users_data.csv | Users dataset |

## How to Run the Project

1. Install Python and MySQL.
2. Install the required Python libraries:
   - pandas
   - numpy
   - mysql-connector-python
   - openpyxl
3. Create the database and tables using the SQL schema in `ETL.sql`.
4. Update the file paths in the Python notebook.
5. Configure your MySQL database connection.
6. Run the `ETL_Pro.ipynb` notebook cell by cell.
7. Verify the inserted records using the record count verification function.

## Key Learning Outcomes
- Understanding ETL pipeline implementation.
- Python and MySQL database connectivity.
- Data cleaning and preprocessing.
- Handling missing and invalid data.
- Working with primary keys and foreign keys.
- Data mapping and database operations.
- Record count verification.

## Author
Omkar Patil
