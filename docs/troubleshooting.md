# Troubleshooting Log — SQL Basics Refresher

This document records the actual issues encountered while practicing in SSMS and how they were resolved.

## 1. Three-table JOIN: missing comma

**Observed message:** `Msg 102 — Incorrect syntax near '.'`.

**Cause:** A comma was missing between the selected columns `c.ClaimStatus` and `p.ProviderName` in the `SELECT` list.

**Incorrect fragment:**

```sql
c.ClaimStatus
p.ProviderName,
p.ProviderType
```

**Correction:** Add the comma after `c.ClaimStatus`.

```sql
c.ClaimStatus,
p.ProviderName,
p.ProviderType
```

**Result:** The three-table `INNER JOIN` executed successfully and returned member, claim, and provider details.

**Learning point:** In a SELECT list, separate every selected expression with a comma. A missing comma can cause SQL Server to report a syntax error near the next token.

## 2. Duplicate primary key during INSERT

**Observed message:** `Msg 2627 — Violation of PRIMARY KEY constraint` for `MemberID = 1012`.

**Cause:** `MemberID = 1012` had already been inserted during an earlier attempt. When the INSERT was run again, SQL Server rejected the duplicate because a primary key must be unique. The subsequent UPDATE found the existing row and changed its StateCode to `NY`; because that UPDATE ran outside an explicit transaction, the change persisted.

**Correction:** Inspect the existing row before reusing an ID and use a fresh test ID for a new insert. The corrected transaction demonstration used `MemberID = 1013`.

**Result:** The new test member was inserted and updated successfully inside an explicit transaction, then removed by the rollback. A final SELECT confirmed that `MemberID = 1013` was absent.

**Learning point:** Check whether a key already exists before inserting. In production systems, do not invent or reuse identifiers; follow the application's key-generation rules.

## 3. ROLLBACK executed without BEGIN TRANSACTION

**Observed message:** `Msg 3903 — The ROLLBACK TRANSACTION request has no corresponding BEGIN TRANSACTION`.

**Cause:** The INSERT and UPDATE statements were executed without first executing `BEGIN TRANSACTION`. In the default autocommit behavior, each statement completed independently. A later ROLLBACK had no active explicit transaction to undo.

**Correction:** Execute the entire transaction block, beginning with `BEGIN TRANSACTION` and ending with `ROLLBACK TRANSACTION`, as one selection/batch.

**Result:** The corrected exercise inserted `MemberID = 1013`, changed the state from CT to NY, displayed the updated row, and then rolled back. A final SELECT for `MemberID = 1013` returned zero rows.

**Learning point:** `ROLLBACK` only undoes uncommitted changes within an active transaction. It cannot reverse a statement that has already committed.

## 4. SSMS selection behavior

**Observed behavior:** A transaction command was run without the transaction-start statement.

**Cause:** In SSMS, when text is highlighted, only the selected text is executed. If no text is selected, the current batch is executed.

**Correction:** Select the full transaction block, including `BEGIN TRANSACTION` and the matching `ROLLBACK TRANSACTION`, before clicking Execute. Review the selected text before running a data-changing query.

**Learning point:** The SQL editor selection is part of the execution context. Always confirm what is highlighted before running a script.

## UAT relevance

These exercises reinforce habits useful in UAT and database validation work:

- Read error messages and identify the failing statement.
- Verify whether the issue is syntax, data integrity, or transaction state.
- Query the target record before changing it.
- Make one controlled correction at a time.
- Re-run the query and verify the expected result.
- Keep evidence of the original issue, correction, and final outcome.

All records in this project are fictional practice data. No real member or patient information is used.
