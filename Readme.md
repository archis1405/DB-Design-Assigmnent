# BookMyShow Database Project

A comprehensive database design for a movie ticket booking platform.

## Features
- Complete normalized database schema (1NF, 2NF, 3NF, BCNF)
- Sample data for testing
- Ready-to-use SQL queries
- Comprehensive documentation

## Database Schema

### Tables
1. Theatre
2. Movie
3. Screen
4. Show
5. Seat
6. User
7. Booking

## Setup Instructions

### Prerequisites
- MySQL Server 8.0 or higher
- MySQL Client or MySQL Workbench

### Usage

#### P1: Create Database and Tables
Execute files in the `sql/` directory in order.

#### P2: Query Shows by Theatre and Date
```sql
source sql/04_queries.sql
```

## Project Structure
```
bookmyshow-db/
├── docs/             # Documentation
└── README.md         # This file
```