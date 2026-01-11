# Rentify - Database Design & SQL Queries

## Overview

This project implements **[Rentify](https://github.com/amisadman/rentify-booking-api)** - Vehicle Rental System database with proper ERD design and SQL queries. The system manages Users, Vehicles, and Bookings.

---

## Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    USERS {
        int user_id PK
        varchar name
        varchar email UK
        varchar password
        varchar phone
        enum role "Admin | Customer"
    }
    
    VEHICLES {
        int vehicle_id PK
        varchar name
        varchar type "car | bike | truck"
        varchar model
        varchar registration_number UK
        decimal rental_price
        enum status "available | rented | maintenance"
    }
    
    BOOKINGS {
        int booking_id PK
        int user_id FK
        int vehicle_id FK
        date start_date
        date end_date
        enum status "pending | confirmed | completed | cancelled"
        decimal total_cost
    }
    
    USERS ||--o{ BOOKINGS : ""
    VEHICLES ||--o{ BOOKINGS : ""
```

### DrawSQL Diagram

🔗 **[View ERD on DrawSQL](https://drawsql.app/teams/sadman-swe/diagrams/rentify)**

---

## Relationships

| Relationship | Type | Description |
|:-------------|:-----|:------------|
| User → Bookings | One to Many | A user can make multiple bookings |
| Bookings → Vehicle | Many to One | Multiple bookings can reference the same vehicle |
| Each Booking | One to One (logical) | Each booking connects exactly one user and one vehicle |

---

##  SQL Queries

| # | Question | Concept | Solution |
|:-:|:---------|:--------|:---------|
| 1 | Retrieve booking information along with Customer name and Vehicle name | `INNER JOIN` | [Query 1](./queries/query1.sql) |
| 2 | Find all vehicles that have never been booked | `NOT EXISTS` | [Query 2](./queries/query2.sql) |
| 3 | Retrieve all available vehicles of a specific type (e.g., cars) | `SELECT`, `WHERE` | [Query 3](./queries/query3.sql) |
| 4 | Find the total number of bookings for each vehicle (more than 2 bookings) | `GROUP BY`, `HAVING`, `COUNT` | [Query 4](./queries/query4.sql) |

---