# Marvel Movies SQL Project

A PostgreSQL practice project that builds a small Marvel movie database and demonstrates SQL queries ranging from basic filtering to joins, subqueries, and common table expressions (CTEs).

## Database Overview

The project uses three related tables:

- `movies` - Movie names, release dates, and Marvel phases.
- `characters` - Characters, actors, and screen time for each movie.
- `movie_details` - Budgets, box-office totals, IMDb ratings, and runtimes.

Each character and detail record is associated with a movie through `movie_id`.

## Project Structure

Run the SQL files in numbered order. Files marked with a comment section cover the topic listed in their filename.

| File | Topic |
| --- | --- |
| `01_movies.sql` | Database and `movies` table |
| `02_characters.sql` | `characters` table and constraints |
| `03_movie_details.sql` | `movie_details` table and financial data |
| `04_statements.sql` | Basic SQL statements |
| `05_operators.sql` | Operators |
| `06_ORDER_BY.sql` | Sorting results |
| `07_queries.sql` | General query examples |
| `08_JOIN.sql` | Introduction to joins |
| `09_JOIN_statements.sql` | Join statements |
| `10_ALL_JOINS.sql` | Inner and outer joins |
| `11_filtering.sql` | Filtering records |
| `12_grouping.sql` | `GROUP BY` and aggregate functions |
| `13_JOIN_grouping.sql` | Joins with grouped data |
| `14_conditional_logic.sql` | Conditional expressions |
| `15_subqueries.sql` | Subqueries |
| `16_ROI_concat_&_operations.sql` | ROI, concatenation, and operations |
| `17_case_&_conditional.sql` | `CASE` expressions |
| `18_CTEs.sql` | Common table expressions |

## Requirements

- PostgreSQL
- A PostgreSQL client such as `psql`, pgAdmin, or VS Code SQL Tools

## Getting Started

1. Create or select a PostgreSQL database.
2. Run `01_movies.sql` first to create the `marvel_movies` database and `movies` table.
3. Connect to the `marvel_movies` database.
4. Run `02_characters.sql`, `03_movie_details.sql`, and the remaining files in numeric order.

For example, with `psql`:

```bash
psql -U postgres -f 01_movies.sql
psql -U postgres -d marvel_movies -f 02_characters.sql
psql -U postgres -d marvel_movies -f 03_movie_details.sql
```

Replace `postgres` with your PostgreSQL username.

## Example Topics

- Filtering and sorting movie data
- Calculating character counts and screen time
- Comparing budgets, revenue, runtime, and ratings
- Combining tables with inner and outer joins
- Using aggregate functions, subqueries, `CASE`, and CTEs

## License

This project is for educational purposes.
