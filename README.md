# Yalla Eats

A PostgreSQL database project for managing restaurants and their dishes.

## Project overview

The database stores restaurant information and the dishes offered by each restaurant. It supports basic data management (CRUD) and SQL queries for filtering, sorting, calculating, and grouping data.

## Database structure

The project uses two tables:

- **restaurants** — restaurant name, manager, cuisine type, opening status, and registration date.
- **plats** — dish name, category, price, preparation time, calories, order count, date added, and the restaurant it belongs to.

Relationship: one restaurant can have many dishes, while each dish belongs to one restaurant. The foreign key uses `ON DELETE CASCADE`.

## Technologies

- PostgreSQL 16
- Docker and Docker Compose
- SQL

## Project files

| File | Purpose |
|---|---|
| `docker-compose.yml` | Starts the PostgreSQL and pgAdmin services. |
| `schema.sql` | Creates the tables and database constraints. |
| `seed.sql` | Inserts sample restaurants and dishes. |
| `crud.sql` | Demonstrates inserting, updating, and deleting dishes. |
| `queries.sql` | Contains SQL queries for reading, filtering, sorting, calculating, and grouping data. |
| `bonus_jointures.sql` | Contains bonus queries using SQL joins. |

## Getting started

1. Start the services:

   ```bash
   docker compose up -d
   ```

2. Connect to the database:

   ```bash
   docker compose exec postgres psql -U postgres -d yalla_eats
   ```

3. Run the SQL files in order: `schema.sql`, `seed.sql`, `crud.sql`, and `queries.sql`. Run `bonus_jointures.sql` for the bonus section.

   From the `psql` prompt, use `\i` followed by the path to a SQL file, for example:

   ```sql
   \i 'C:/path/to/Yalla Eats/schema.sql'
   ```

   Adjust the path to the location of the project on your computer. The database `yalla_eats` must exist before connecting to it.

## Bonus

The bonus section uses joins to combine restaurant and dish information. It also explores an alternative database design in which a dish can be offered by multiple restaurants, using a junction table to represent the many-to-many relationship.
