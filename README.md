# SQL Basics Refresher — Top 10 SQL Skills

A hands-on SQL Server refresher built in **Microsoft SQL Server 2025 and SQL Server Management Studio (SSMS)**. The project uses a fictional healthcare-style dataset to practice common database queries and basic data manipulation.

> **Portfolio scope:** This is a self-directed SQL learning project using synthetic data. It is not a real Facets environment, a production healthcare database, or evidence of access to a payer's proprietary schema.

## Project overview

- **Level:** Beginner to early intermediate
- **Database platform:** Microsoft SQL Server
- **IDE:** SQL Server Management Studio (SSMS)
- **Dataset:** 10 fictional members, 10 enrollments, 5 providers, and 12 claims
- **Topics:** 10 lesson groups covering core querying, aggregation, joins, and data manipulation
- **Self-check:** 5-question knowledge check completed with 5/5

## Learning objectives

1. Retrieve columns and rows with `SELECT`.
2. Filter records with `WHERE`.
3. Sort results with `ORDER BY`.
4. Return unique values with `DISTINCT`.
5. Limit result sets with SQL Server's `TOP`.
6. Summarize data with `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`.
7. Group records with `GROUP BY`.
8. Filter grouped results with `HAVING`.
9. Combine related tables with `INNER JOIN` and table aliases.
10. Add, modify, and remove records with `INSERT`, `UPDATE`, and `DELETE`; test changes using transactions and `ROLLBACK`.

## Repository structure

```text
sql-basics-top-10-refresher/
├── README.md
├── .gitignore
├── sql/
│   ├── 01_setup_database_and_tables.sql
│   ├── 02_top_10_commands.sql
│   ├── 03_lesson_10_dml_and_transactions.sql
│   ├── 04_practice_exercises.sql
│   └── 05_practice_answer_key.sql
├── docs/
│   ├── command-cheatsheet.md
│   ├── practice-exercises.md
│   └── troubleshooting.md
└── screenshots/
    ├── README.md
    └── lesson-*.png
```

## Run the project in SSMS

1. Start SSMS and connect to your local SQL Server instance.
2. Open `sql/01_setup_database_and_tables.sql` and execute it. The setup script creates the database and tables if they do not already exist and inserts seed data only when the corresponding sample IDs are absent.
3. Open `sql/02_top_10_commands.sql`. Run each lesson section separately and review the Results grid.
4. Complete `sql/04_practice_exercises.sql` without using the answer key.
5. Compare your work with `sql/05_practice_answer_key.sql`.
6. Run `sql/03_lesson_10_dml_and_transactions.sql` to practice INSERT, UPDATE, DELETE, and ROLLBACK safely.

**Execution tip:** In SSMS, if text is highlighted, only the selected text is executed. If nothing is highlighted, SSMS executes the current batch. For transaction exercises, select and execute the complete block beginning with `BEGIN TRANSACTION` and ending with `ROLLBACK TRANSACTION`.

## The 10 lesson groups

| # | Topic | What it does | Example use case |
|---:|---|---|---|
| 1 | `SELECT` | Retrieves selected columns | View member IDs and names |
| 2 | `WHERE` | Filters rows | Find members in New York |
| 3 | `ORDER BY` | Sorts results | Show newest service dates first |
| 4 | `DISTINCT` | Returns unique values | List distinct claim statuses |
| 5 | `TOP` | Limits rows in SQL Server | Review the five highest claims |
| 6 | Aggregate functions | Calculates summaries | Count claims and total billed amount |
| 7 | `GROUP BY` | Groups rows for summaries | Total claims by status |
| 8 | `HAVING` | Filters aggregate groups | Find statuses with more than three claims |
| 9 | `JOIN` | Combines related tables | Display member, claim, and provider details |
| 10 | `INSERT`, `UPDATE`, `DELETE` | Changes data | Add, modify, and remove a test member |

## Key learning outcomes

- Practiced selecting specific columns instead of relying only on `SELECT *`.
- Used `WHERE` with `AND` and `OR` and saw why parentheses matter when combining conditions.
- Sorted claim records by service date and amount, including descending order.
- Used `DISTINCT` to identify unique states, claim statuses, and provider types.
- Used `TOP` with `ORDER BY` to return the five highest claim amounts.
- Calculated total, average, minimum, and maximum claim amounts.
- Summarized claims by status with `GROUP BY` and filtered groups with `HAVING`.
- Joined Members, Claims, and Providers using `MemberID` and `ProviderID`.
- Inserted, updated, and deleted a sample member record.
- Used an explicit transaction to demonstrate how `ROLLBACK` reverses uncommitted INSERT and UPDATE statements.

## Troubleshooting and learning notes

The project includes a separate `docs/troubleshooting.md` that records the actual learning issues encountered during practice:

- A missing comma between selected columns in a three-table JOIN, followed by a successful correction.
- A duplicate primary-key error when reusing a `MemberID` that already existed.
- A `ROLLBACK` attempted without first executing `BEGIN TRANSACTION`.
- The corrected transaction exercise using a fresh sample ID, followed by a verification query returning zero rows after rollback.

These are documented as learning experiences, not as defects in SQL Server.

## Selected screenshot evidence

The repository includes the full set of captured practice screenshots in `screenshots/`. A few representative examples are shown below.

### Database setup and querying

![Database setup and sample row counts](screenshots/lesson-01-01.png)

![Filtering members by state](screenshots/lesson-02-11.png)

### Aggregation and JOINs

![Claim aggregates](screenshots/lesson-06-26.png)

![Three-table JOIN syntax error](screenshots/lesson-09-41.png)

![Corrected three-table JOIN](screenshots/lesson-09-42.png)

### Data manipulation and transaction validation

![INSERT, UPDATE, DELETE troubleshooting](screenshots/lesson-10-46.png)

![Successful transaction exercise](screenshots/lesson-10-48.png)

![Final rollback verification showing no matching row](screenshots/lesson-10-49.png)

The bottom connection/status strip was cropped from the screenshots to avoid exposing local Windows account and computer identifiers. The SQL statements and result grids are retained. See `screenshots/INDEX.md` for the full evidence index.

## Suggested GitHub repository metadata

- **Repository name:** `sql-basics-top-10-refresher`
- **Description:** SQL Server refresher covering 10 core SQL skill groups with a fictional healthcare dataset, practical exercises, troubleshooting notes, and SSMS screenshots.
- **Suggested topics:** `sql`, `sql-server`, `ssms`, `sql-learning`, `database`, `healthcare-data`, `uat-testing`

## Important SQL safety practices

- Always inspect the target rows with `SELECT` before running an `UPDATE` or `DELETE`.
- Use a specific `WHERE` clause when modifying or deleting records.
- A `DELETE` without `WHERE` can remove every row in the target table.
- An `UPDATE` without `WHERE` can modify every row in the target table.
- Use transactions in a practice environment when testing changes you intend to undo.
- `ROLLBACK` only reverses changes made within an active, uncommitted transaction.
- Never run practice scripts against production or real patient/member data.

## Next project

The planned follow-on portfolio project is a separate healthcare SQL and Facets-oriented UAT case study. It will use synthetic data to practice member eligibility/enrollment validation, claim review, and simulated 834/837 EDI-to-database reconciliation. This refresher project does not claim to query actual Facets backend tables.
