# Introduction to Databases Final Project
# Electronics Store Database

This project is a MySQL database for an electronics retail store. It keeps track of employees, customers, products, suppliers, orders, and shipping details.

## Files Included

* `CREATETABLE.sql` - Creates the 10 tables, primary keys, foreign keys, and check constraints.

* `INSERTION.sql` - Populates the tables with sample data (employees, dependents, customers, products, suppliers, orders, and shipping labels).

* `TRANSACTION.sql` - Contains example transactions for placing orders, canceling orders, restocking inventory, updating prices, and shipping orders.

* `QUERIES.sql` - Includes 25 SQL queries for reporting on sales, inventory, suppliers, and employee hierarchies.

## Database Tables

The `PROJECT` database uses the `InnoDB` engine and contains the following tables:

* **EMPLOYEE**: Staff information including national ID (`NID`), contact info, salary, job title, and `TRAINER_ID` (which links to another employee).

* **DEPENDENT**: Family members linked to employees. Deleting an employee removes their dependents.

* **CUSTOMER**: Customer names, emails, and delivery addresses.

* **CUSTOMER_PHONE**: Stores one or more phone numbers for each customer.

* **PRODUCTS**: Store catalog with unit prices and current stock quantities.

* **SUPPLIER**: Vendor names and phone numbers.

* **SUPPLY**: Records which supplier delivered which product and on what date.

* **ORDERS**: Customer order dates, statuses (`PENDING`, `PROCESSING`, `SHIPPED`, `DELIVERED`, `CANCELLED`), and delivery notes.

* **ORDER_ITEMS**: Lists the products, quantities, and prices for each order.

* **SHIPPING_LABELS**: Tracking numbers and courier names assigned to shipped or delivered orders.

## Setup Instructions

Run the SQL files in this order to set up the database properly:

1. Create and select the database:

   ```
   CREATE DATABASE IF NOT EXISTS PROJECT;
   USE PROJECT;
   ```

2. Run `CREATETABLE.sql` to build the schema.

3. Run `INSERTION.sql` to load the sample records.

4. Run `QUERIES.sql` to view the reports, or test state changes using `TRANSACTION.sql`.
