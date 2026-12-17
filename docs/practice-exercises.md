# Practice Exercises and Expected Checks

Use the fictional tables `Members`, `Enrollments`, `Providers`, and `Claims`.

## Exercises

1. Return only member ID, first name, and last name.
2. Find members in NY.
3. Sort claims from newest service date to oldest.
4. List distinct claim statuses.
5. Return the five highest claim amounts.
6. Calculate total claim count and total billed amount.
7. Count claims by status.
8. Find status groups with more than three claims.
9. Join members to claims using `MemberID`.
10. Join members, claims, and providers using `MemberID` and `ProviderID`.
11. Insert a test member, update the state code, inspect the row, roll back, and verify the row is absent.

## Dataset checks

After the setup script, the baseline dataset should contain:

| Table | Expected row count |
|---|---:|
| Members | 10 |
| Enrollments | 10 |
| Providers | 5 |
| Claims | 12 |

For the claims table, the known aggregate checks are:

| Metric | Expected value |
|---|---:|
| Total claims | 12 |
| Total claim amount | 2,316.25 |
| Average claim amount | 193.020833... |
| Lowest claim amount | 85.75 |
| Highest claim amount | 410.00 |

Claims grouped by status:

| Claim status | Claim count | Total amount |
|---|---:|---:|
| Paid | 6 | 1,335.00 |
| Pending | 4 | 761.25 |
| Denied | 2 | 220.00 |

These checks help confirm that the setup script and aggregate queries are behaving as expected.
