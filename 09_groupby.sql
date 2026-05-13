-- ============================================================
-- Practice 9: GROUP BY & Metrics — Library Database
-- ============================================================

-- G1: Number of books per genre (sorted by count descending)
SELECT g.name AS genre, COUNT(b.id) AS book_count
FROM genre g
LEFT JOIN book b ON b.genre_id = g.id
GROUP BY g.name
ORDER BY book_count DESC;

-- G2: Number of loans per reader (top borrowers)
SELECT r.full_name, COUNT(l.id) AS total_loans
FROM reader r
LEFT JOIN loan l ON l.reader_id = r.id
GROUP BY r.full_name
ORDER BY total_loans DESC;

-- G3: Books with more than 1 copy (HAVING filter)
SELECT b.title, COUNT(bc.id) AS copy_count
FROM book b
JOIN book_copy bc ON bc.book_id = b.id
GROUP BY b.title
HAVING COUNT(bc.id) > 1
ORDER BY copy_count DESC;

-- G4: Total active loans per reader (only readers with >=2 active loans)
SELECT r.full_name, COUNT(l.id) AS active_loans
FROM reader r
JOIN loan l ON l.reader_id = r.id
WHERE l.status = 'active'
GROUP BY r.full_name
HAVING COUNT(l.id) >= 2
ORDER BY active_loans DESC;

-- G5: Loans per month (volume over time)
SELECT DATE_TRUNC('month', issued_at)::date AS month,
       COUNT(*) AS loans_issued
FROM loan
GROUP BY month
ORDER BY month;

-- G6: Top 5 most borrowed books (all time)
SELECT b.title, COUNT(l.id) AS times_borrowed
FROM book b
JOIN book_copy bc ON bc.book_id = b.id
JOIN loan      l  ON l.book_copy_id = bc.id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 5;
