# Practice 15 — Project Defense Report
## Library Information System — Database Project
**Students:** Farhad Zamanov, Kamran Imanov, Fuad Nasirli, Elmira Karimova and Muhammad Gasimov
**Database:** `projectdb_student`
**Course:** Databases in Information Systems — 3rd Year
**Date:** 2026

---

## 1. Subject Domain & Roles (1 min)

### What is this system?
A **Library Information System** that manages books, physical copies, readers, and borrowing (loan) operations.

### Roles
| Role | Responsibilities |
|------|-----------------|
| **Reader** | Borrows books, returns books, views availability |
| **Librarian** | Manages books, authors, copies, and loans |
| **Administrator** | Manages user accounts and access rights |

### Key Business Rules
- Each reader's email is unique
- A book copy can only be loaned to one reader at a time
- Loan `status` can only be `active` or `returned`
- Copy `status` can only be `available`, `on_loan`, or `lost`
- Due date must always be after the issue date

---

## 2. ER Diagram & Tables (2 min)

### Entities
`genre` · `author` · `book` · `book_copy` · `reader` · `loan`

### Key Relationships
```
author  1──N  book        (one author writes many books)
genre   1──N  book        (one genre has many books)
book    1──N  book_copy   (one book title has many physical copies)
reader  1──N  loan        (one reader has many loans)
book_copy 1──N loan       (one copy has many loans over time)
```

> `loan` resolves the M:N relationship between `reader` and `book` through physical copies.

### Tables Summary
| Table | Rows (seed) | Purpose |
|-------|-------------|---------|
| genre | 10 | Literary categories |
| author | 10 | Book authors |
| book | 15 | Book titles |
| book_copy | 30 | Physical copies |
| reader | 15 | Library members |
| loan | 20 | Borrowing events |

---

## 3. Two Strongest Queries (2 min)

### Query 1 — Library Availability Report (CTE)
```sql
WITH copy_counts AS (
    SELECT book_id,
           COUNT(*) FILTER (WHERE status = 'available') AS available,
           COUNT(*) FILTER (WHERE status = 'on_loan')   AS on_loan,
           COUNT(*) FILTER (WHERE status = 'lost')      AS lost
    FROM book_copy
    GROUP BY book_id
)
SELECT b.title, a.full_name AS author,
       COALESCE(cc.available, 0) AS available,
       COALESCE(cc.on_loan, 0)   AS on_loan,
       COALESCE(cc.lost, 0)      AS lost
FROM book b
JOIN author a ON a.id = b.author_id
LEFT JOIN copy_counts cc ON cc.book_id = b.id
ORDER BY b.title;
```
**Why it's strong:** Uses a CTE with conditional aggregation to produce a full stock report in one readable query.

---

### Query 2 — Overdue Loans Report (CTE)
```sql
WITH overdue AS (
    SELECT l.id, r.full_name AS reader, b.title AS book,
           l.due_date,
           CURRENT_DATE - l.due_date AS days_overdue
    FROM loan l
    JOIN reader    r  ON r.id  = l.reader_id
    JOIN book_copy bc ON bc.id = l.book_copy_id
    JOIN book      b  ON b.id  = bc.book_id
    WHERE l.status = 'active' AND l.due_date < CURRENT_DATE
)
SELECT * FROM overdue ORDER BY days_overdue DESC;
```
**Why it's strong:** Joins 4 tables, filters on two conditions, calculates days overdue dynamically.

---

## 4. Indexes Before/After (1 min)

| Index | Query | Improvement |
|-------|-------|-------------|
| `idx_loan_status` on `loan(status)` | `WHERE status = 'active'` | Seq Scan → Index Scan |
| `idx_loan_due_date` on `loan(due_date)` | `WHERE due_date < CURRENT_DATE` | Seq Scan → Index Scan |

```sql
CREATE INDEX idx_loan_status   ON loan(status);
CREATE INDEX idx_loan_due_date ON loan(due_date);
```

> See `docs/11_indexes_report.md` and screenshots for full EXPLAIN ANALYZE output.

---

## 5. Transactions (1 min)

### Scenario A — Successful book return (COMMIT)
```sql
BEGIN;
  UPDATE loan SET status='returned', returned_at=now() WHERE id=4;
  UPDATE book_copy SET status='available' WHERE id=...;
COMMIT;
```
Both updates commit together — "all or nothing" principle.

### Scenario B — Invalid status triggers ROLLBACK
```sql
BEGIN;
  UPDATE loan SET due_date = due_date + INTERVAL '7 days' WHERE id=5;
  UPDATE book_copy SET status='damaged' WHERE id=7;  -- CHECK violation → ERROR
ROLLBACK;
```
The first valid UPDATE is also rolled back — the database stays consistent.

---

## 6. Roles & Access Control (1 min)

| Role | Permissions | Test |
|------|-------------|------|
| `app_readonly` | SELECT only | INSERT → **permission denied** ✓ |
| `app_writer` | SELECT, INSERT, UPDATE, DELETE | All operations succeed ✓ |

```sql
CREATE ROLE app_readonly LOGIN PASSWORD 'readonly123';
CREATE ROLE app_writer   LOGIN PASSWORD 'writer123';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
```

---

## Project File Structure

```
library_project/
├── docs/
│   ├── 01_description.md
│   ├── 02_er_diagram.md        ← draw.io XML included
│   ├── 03_logical_model.md
│   ├── 04_normalization.md
│   ├── 11_indexes_report.md
│   ├── 13_concurrency_report.md
│   └── 15_defense_report.md    ← this file
├── sql/
│   ├── 05_schema.sql
│   ├── 06_seed.sql
│   ├── 07_select.sql
│   ├── 08_joins.sql
│   ├── 09_groupby.sql
│   ├── 10_cte.sql
│   ├── 12_transactions.sql
│   └── 14_security.sql
└── screenshots/
    └── (constraint errors, EXPLAIN ANALYZE, role test)
```

---


