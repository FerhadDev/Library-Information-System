-- ============================================================
-- Practice 8: JOIN Queries — Library Database
-- ============================================================

-- J1: INNER JOIN — Books with their author names
SELECT b.id, b.title, b.pub_year, a.full_name AS author
FROM book b
JOIN author a ON a.id = b.author_id
ORDER BY b.title;

-- J2: INNER JOIN — Books with their genre names
SELECT b.id, b.title, g.name AS genre
FROM book b
JOIN genre g ON g.id = b.genre_id
ORDER BY g.name, b.title;

-- J3: INNER JOIN — Active loans with reader names and copy IDs
SELECT l.id AS loan_id, r.full_name AS reader, l.book_copy_id, l.due_date
FROM loan l
JOIN reader r ON r.id = l.reader_id
WHERE l.status = 'active'
ORDER BY l.due_date;

-- J4: INNER JOIN — Book copies with their book title (all copies)
SELECT bc.id AS copy_id, b.title, bc.status
FROM book_copy bc
JOIN book b ON b.id = bc.book_id
ORDER BY b.title, bc.id;

-- J5: LEFT JOIN — Books that have NO copies in the library
-- (books with no entry in book_copy at all)
SELECT b.id, b.title
FROM book b
LEFT JOIN book_copy bc ON bc.book_id = b.id
WHERE bc.id IS NULL;

-- J6: LEFT JOIN — Readers who have never borrowed a book
SELECT r.id, r.full_name, r.email
FROM reader r
LEFT JOIN loan l ON l.reader_id = r.id
WHERE l.id IS NULL;

-- J7: 3-TABLE JOIN — Active loans: reader name, book title, due date
SELECT r.full_name AS reader,
       b.title     AS book,
       l.due_date
FROM loan l
JOIN reader   r  ON r.id  = l.reader_id
JOIN book_copy bc ON bc.id = l.book_copy_id
JOIN book      b  ON b.id  = bc.book_id
WHERE l.status = 'active'
ORDER BY l.due_date;

-- J8: 3-TABLE JOIN — Full loan history: reader, book, author, dates
SELECT r.full_name AS reader,
       b.title     AS book,
       a.full_name AS author,
       l.issued_at::date AS issued,
       l.due_date,
       l.status
FROM loan l
JOIN reader    r  ON r.id  = l.reader_id
JOIN book_copy bc ON bc.id = l.book_copy_id
JOIN book      b  ON b.id  = bc.book_id
JOIN author    a  ON a.id  = b.author_id
ORDER BY l.issued_at DESC;
