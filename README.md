# BankDB – Centralized Banking Database (MySQL)

A normalized relational database for a centralized banking system, designed and implemented using MySQL. This project demonstrates relational database design principles, data integrity enforcement, and normalization techniques commonly used in banking applications.

## Features

* Relational database design using MySQL
* Third Normal Form (3NF) normalization
* Referential integrity enforcement
* Foreign key relationships
* Customer, Account, Branch, Employee, and Transaction management
* Sample data for testing and demonstration
* Example analytical SQL queries

## Entity Relationship Diagram (ERD)

The following diagram illustrates the database structure and relationships between entities.

![BankDB ERD](docs/erd-diagram.png)

## Database Structure

The database is organized around the following core entities:

### Customers

Stores customer personal information and identification details.

### Branches

Stores bank branch information and location data.

### Employees

Stores employee records and associates employees with branches.

### Accounts

Stores customer bank accounts and balance information.

### Transactions

Stores financial transaction records associated with accounts.

## Normalization

This database has been designed according to **Third Normal Form (3NF)** principles:

* Each table represents a single entity.
* All non-key attributes depend entirely on the primary key.
* Transitive dependencies have been eliminated.
* Data redundancy is minimized.
* Consistency and maintainability are improved.

## Data Integrity

The schema enforces data integrity through:

* Primary Key constraints
* Foreign Key constraints
* Unique constraints
* NOT NULL constraints
* Controlled attribute domains
* Referential integrity rules

## Technologies Used

* MySQL
* SQL
* Relational Database Design
* Database Normalization (3NF)

## Project Structure

```text
BankDB/
├── BankDB.sql
├── README.md
└── docs/
    └── erd-diagram.png
```

## Installation

### Option 1: MySQL Workbench

1. Open MySQL Workbench.
2. Create a new database schema.
3. Open the `BankDB.sql` file.
4. Execute the script.

### Option 2: MySQL Command Line

```bash
mysql -u username -p
```

```sql
SOURCE BankDB.sql;
```

## Example Queries

The project includes example SQL queries for:

* Customer account analysis
* Branch transaction reporting
* Account balance aggregation
* Multi-table joins
* Summary reports

## Learning Objectives

This project demonstrates:

* Relational database modeling
* Entity relationship design
* Database normalization
* Data integrity enforcement
* SQL querying and reporting
* Banking system database architecture

## Author

**Meysam Ahmadi**

University database design project developed using MySQL and normalized according to Third Normal Form (3NF).
