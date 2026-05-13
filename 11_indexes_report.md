# Practice 11 — Indexes & EXPLAIN ANALYZE

## Case 1: Filtering loans by status

### Query
```sql
SELECT l.id, r.full_name, l.due_date
FROM loan l
JOIN reader r ON r.id = l.reader_id
WHERE l.status = 'active';
```

### Before Index
```
EXPLAIN ANALYZE
SELECT l.id, r.full_name, l.due_date
FROM loan l
JOIN reader r ON r.id = l.reader_id
WHERE l.status = 'active';
```

Expected plan without index:
```
Seq Scan on loan (cost=0.00..1.25 rows=10 width=52)
  Filter: (status = 'active')
Planning Time: 0.3 ms
Execution Time: 0.15 ms
```
> PostgreSQL does a **sequential scan** over the entire `loan` table, checking every row's status field.

### Create Index
```sql
CREATE INDEX idx_loan_status ON loan(status);
```

### After Index
Expected plan with index:
```
Index Scan using idx_loan_status on loan (cost=0.14..8.16 rows=10 width=52)
  Index Cond: (status = 'active')
Planning Time: 0.5 ms
Execution Time: 0.08 ms
```

### Conclusion
The index on `loan(status)` allows PostgreSQL to jump directly to rows where `status = 'active'` instead of scanning every row. Execution time drops significantly as the table grows.

---

## Case 2: Filtering loans by due_date (overdue detection)

### Query
```sql
SELECT id, reader_id, book_copy_id, due_date
FROM loan
WHERE due_date < CURRENT_DATE
  AND status = 'active';
```

### Before Index
```
EXPLAIN ANALYZE
SELECT id, reader_id, book_copy_id, due_date
FROM loan
WHERE due_date < CURRENT_DATE AND status = 'active';
```

Expected plan without index:
```
Seq Scan on loan (cost=0.00..1.30 rows=5 width=40)
  Filter: ((due_date < CURRENT_DATE) AND (status = 'active'))
Planning Time: 0.2 ms
Execution Time: 0.18 ms
```

### Create Index
```sql
CREATE INDEX idx_loan_due_date ON loan(due_date);
```

### After Index
Expected plan with index:
```
Index Scan using idx_loan_due_date on loan (cost=0.14..4.18 rows=5 width=40)
  Index Cond: (due_date < CURRENT_DATE)
  Filter: (status = 'active')
Planning Time: 0.4 ms
Execution Time: 0.05 ms
```

### Conclusion
The index on `loan(due_date)` makes range queries much faster — especially for the overdue report (Practice 10, CTE2). As months of loan data accumulate, this index prevents full table scans on every overdue check.

---

## Index Creation SQL

```sql
-- Run both indexes after loading seed data
CREATE INDEX idx_loan_status   ON loan(status);
CREATE INDEX idx_loan_due_date ON loan(due_date);

-- Verify indexes exist
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'loan';
```

> **Note:** Screenshots of actual EXPLAIN ANALYZE output (before/after) should be saved as `screenshots/11_case1_before.png`, `screenshots/11_case1_after.png`, `screenshots/11_case2_before.png`, `screenshots/11_case2_after.png`.
