# SQL Server Quick Command Cheat Sheet

| Command / clause | Purpose | Example |
|---|---|---|
| `SELECT` | Choose columns to retrieve | `SELECT FirstName FROM dbo.Members;` |
| `FROM` | Identify the source table | `FROM dbo.Members` |
| `WHERE` | Filter rows before grouping | `WHERE StateCode = 'NY'` |
| `AND` | Require both conditions | `WHERE StateCode = 'NY' AND FirstName = 'Jordan'` |
| `OR` | Accept either condition | `WHERE StateCode = 'NY' OR StateCode = 'NJ'` |
| `ORDER BY` | Sort returned rows | `ORDER BY ServiceDate DESC` |
| `DISTINCT` | Return unique combinations | `SELECT DISTINCT ClaimStatus FROM dbo.Claims;` |
| `TOP` | Limit rows in SQL Server | `SELECT TOP (5) * FROM dbo.Claims;` |
| `COUNT` | Count rows / non-NULL values | `COUNT(*)` |
| `SUM` | Add numeric values | `SUM(ClaimAmount)` |
| `AVG` | Calculate average | `AVG(ClaimAmount)` |
| `MIN` / `MAX` | Find lowest / highest value | `MIN(ClaimAmount), MAX(ClaimAmount)` |
| `GROUP BY` | Create groups for aggregate calculations | `GROUP BY ClaimStatus` |
| `HAVING` | Filter aggregate groups | `HAVING COUNT(*) > 3` |
| `INNER JOIN` | Return matching rows from both tables | `ON m.MemberID = c.MemberID` |
| `INSERT` | Add a row | `INSERT INTO ... VALUES ...` |
| `UPDATE` | Change existing row values | `UPDATE ... SET ... WHERE ...` |
| `DELETE` | Remove matching rows | `DELETE FROM ... WHERE ...` |
| `BEGIN TRANSACTION` | Start a transaction | `BEGIN TRANSACTION;` |
| `COMMIT` | Save transaction changes | `COMMIT TRANSACTION;` |
| `ROLLBACK` | Undo uncommitted transaction changes | `ROLLBACK TRANSACTION;` |

## Query order reminder

A common SELECT query is written in this order:

```sql
SELECT column_list
FROM table_name
JOIN another_table ON join_condition
WHERE row_condition
GROUP BY grouping_columns
HAVING group_condition
ORDER BY sort_columns;
```

## Important distinctions

- `WHERE` filters individual rows before grouping.
- `HAVING` filters groups after `GROUP BY`.
- `ORDER BY ... DESC` sorts highest/newest first; `ASC` sorts lowest/oldest first.
- `DISTINCT` applies to the entire selected column combination.
- `TOP` without `ORDER BY` does not guarantee which rows are returned.
- A `JOIN` condition should use the correct key relationship.
- `UPDATE` and `DELETE` should normally include a carefully checked `WHERE` clause.
- `ROLLBACK` requires an active transaction and only undoes work that has not been committed.
