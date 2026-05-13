-- ============================================================
-- Practice 10: Subqueries & CTEs — Library Database
-- ============================================================

-- SQ1: Subquery — Books that have at least one copy currently on loan
SELECT id, title
FROM book
WHERE id IN (
    SELECT bc.book_id
    FROM book_copy bc
    JOIN loan l ON l.book_copy_id = bc.id
    WHERE l.status = 'active'
);

-- SQ2: Subquery — Readers who have borrowed more books than average
SELECT full_name, email
FROM reader
WHERE id IN (
    SELECT reader_id
    FROM loan
    GROUP BY reader_id
    HAVING COUNT(*) > (SELECT AVG(cnt) FROM (SELECT COUNT(*) AS cnt FROM loan GROUP BY reader_id) s)
);

-- CTE1: Daily loan activity report
WITH daily_loans AS (
    SELECT DATE_TRUNC('day', issued_at)::date AS day,
           COUNT(*) AS loans_issued
    FROM loan
    GROUP BY day
)
SELECT day, loans_issued
FROM daily_loans
ORDER BY day;

-- CTE2: Overdue loans report (past due_date, still active)
WITH overdue AS (
    SELECT l.id        AS loan_id,
           r.full_name AS reader,
           b.title     AS book,
           l.due_date,
           CURRENT_DATE - l.due_date AS days_overdue
    FROM loan l
    JOIN reader    r  ON r.id  = l.reader_id
    JOIN book_copy bc ON bc.id = l.book_copy_id
    JOIN book      b  ON b.id  = bc.book_id
    WHERE l.status = 'active'
      AND l.due_date < CURRENT_DATE
)
SELECT loan_id, reader, book, due_date, days_overdue
FROM overdue
ORDER BY days_overdue DESC;

-- CTE3: Full availability report — book titles with available copy count
-- (reporting query: tabular result showing library stock status)
WITH copy_counts AS (
    SELECT book_id,
           COUNT(*) FILTER (WHERE status = 'available') AS available,
           COUNT(*) FILTER (WHERE status = 'on_loan')   AS on_loan,
           COUNT(*) FILTER (WHERE status = 'lost')      AS lost,
           COUNT(*)                                      AS total
    FROM book_copy
    GROUP BY book_id
),
book_authors AS (
    SELECT b.id, b.title, a.full_name AS author
    FROM book b
    JOIN author a ON a.id = b.author_id
)
SELECT ba.title,
       ba.author,
       COALESCE(cc.available, 0) AS available,
       COALESCE(cc.on_loan,   0) AS on_loan,
       COALESCE(cc.lost,      0) AS lost,
       COALESCE(cc.total,     0) AS total_copies
FROM book_authors ba
LEFT JOIN copy_counts cc ON cc.book_id = ba.id
ORDER BY ba.title;
