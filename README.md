# Hotel Reservation Database

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=flat&logo=mariadb&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-047857?style=flat)
![Tables](https://img.shields.io/badge/Tables-11-047857?style=flat)

A relational database for hotel bookings. It covers guests, room, hall and dining reservations, extra services, payments and the administrators who approve each booking.

## Data model

```mermaid
erDiagram
    Guest ||--o{ Guest_Phone_Numbers : has
    Guest ||--o{ Reservation : makes
    Guest ||--o{ Payment : pays
    Reservation_System_Administrator ||--o{ Administrator_Phone_Numbers : has
    Reservation_System_Administrator ||--o{ Reservation : approves
    Reservation ||--o{ Room : includes
    Reservation ||--o{ Hall : includes
    Reservation ||--o{ Dining : includes
    Reservation ||--o{ Reservation_Service : adds
    Service ||--o{ Reservation_Service : "is added as"
```

## Features

- 11 tables linked by 10 foreign keys
- A reservation can combine rooms, halls and dining tables
- Extra services with quantities and prices
- Reserved, approved, updated and canceled times for each booking
- Payments with discounts, and refunds on canceled bookings

## Tech stack

SQL · MySQL / MariaDB (tested on MariaDB 11.4)

## Files

| File | Purpose |
|---|---|
| `schema.sql` | Creates the database and tables |
| `sample_data.sql` | Adds a few made-up records |
| `queries.sql` | Example joins, totals and a combined booking list |

## Run it

```bash
mysql -u <user> -p < schema.sql
mysql -u <user> -p < sample_data.sql
mysql -u <user> -p < queries.sql
```

Example result:

```text
reservation_id  guest         status    approved_by
R001            Sample Guest  APPROVED  Example Admin
R002            Demo Visitor  CANCELED  Example Admin
```

## Design rules

- A guest can make any number of reservations.
- One administrator approves each reservation, and can approve many.
- A reservation can only be updated before check-in. The application using the database must enforce this.

## Team

University database project:

- Induwara Shenuka (leader)
- Dinuka Perera
- Sandupa Egodage
- Pulasthi Tharaka ([PulasthiTharaka](https://github.com/PulasthiTharaka))
