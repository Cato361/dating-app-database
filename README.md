# Dating App Database

Relational database for a dating app, built with MariaDB for the **B103 Databases & Big Data** individual project at Gisma University of Applied Sciences.

**Author:** Cagatay Kocak (GH1061054)
**Video demonstration:** https://www.youtube.com/watch?v=MSEwX8G6BGM

## ER Diagram

![ER Diagram](DATING_APP_ER.drawio.png)

## Files

| File | Description |
|---|---|
| `schema.sql` | Creates the database, the 7 tables, constraints, indexes and the age trigger |
| `data.sql` | Inserts sample data |
| `queries.sql` | Example queries, CRUD operations and constraint tests |
| `DATING_APP_ER.drawio` / `.png` | ER diagram (draw.io source and image) |

## How to Run

Requirements: MariaDB (tested with DBeaver as the SQL client).

Run the files in this order:

1. `schema.sql`
2. `data.sql`
3. `queries.sql`

`schema.sql` starts with `DROP DATABASE IF EXISTS dating_app`, so running it again resets the database. The constraint tests at the end of `queries.sql` are expected to fail.