-- ============================================================
-- Practice 7: SELECT Basics — Library Database
-- ============================================================

-- Q1: All books published after 1950, newest first
SELECT id, title, pub_year
FROM book
WHERE pub_year > 1950
ORDER BY pub_year DESC;

-- Q2: All active readers (is_active = true), sorted by name
SELECT id, full_name, email
FROM reader
WHERE is_active = true
ORDER BY full_name ASC;

-- Q3: Books whose title contains 'harry' (case-insensitive)
SELECT id, title, pub_year
FROM book
WHERE title ILIKE '%harry%';

-- Q4: Top 5 most recently added books
SELECT id, title, created_at
FROM book
ORDER BY created_at DESC
LIMIT 5;

-- Q5: All book copies with status 'on_loan'
SELECT id, book_id, status
FROM book_copy
WHERE status = 'on_loan'
ORDER BY book_id;

-- Q6: Books published between 1940 and 1960
SELECT id, title, pub_year
FROM book
WHERE pub_year BETWEEN 1940 AND 1960
ORDER BY pub_year;

-- Q7: Readers registered after 2000 (born after 2000-01-01)
SELECT id, full_name, date_of_birth
FROM reader
WHERE date_of_birth > '2000-01-01'
ORDER BY date_of_birth;

-- Q8: Loans that are currently active (not yet returned)
SELECT id, reader_id, book_copy_id, issued_at, due_date
FROM loan
WHERE status = 'active'
ORDER BY due_date ASC;

-- Q9: Authors whose name contains 'king' (case-insensitive)
SELECT id, full_name, birth_year
FROM author
WHERE full_name ILIKE '%king%';

-- Q10: Loans issued between 2025-03-01 and 2025-03-31
SELECT id, reader_id, book_copy_id, issued_at, due_date, status
FROM loan
WHERE issued_at BETWEEN '2025-03-01' AND '2025-03-31'
ORDER BY issued_at;
