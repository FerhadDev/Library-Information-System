-- ============================================================
-- Practice 6: Seed Data — Library Database
-- Run AFTER 05_schema.sql
-- ============================================================

-- ------------------------------------------------------------
-- Genres (10 rows)
-- ------------------------------------------------------------
INSERT INTO genre (name) VALUES
    ('Fiction'),
    ('Science Fiction'),
    ('Mystery'),
    ('History'),
    ('Biography'),
    ('Self-Help'),
    ('Fantasy'),
    ('Horror'),
    ('Romance'),
    ('Science');

-- ------------------------------------------------------------
-- Authors (10 rows)
-- ------------------------------------------------------------
INSERT INTO author (full_name, birth_year) VALUES
    ('George Orwell',        1903),
    ('J.K. Rowling',         1965),
    ('Agatha Christie',      1890),
    ('Stephen King',         1947),
    ('Isaac Asimov',         1920),
    ('J.R.R. Tolkien',       1892),
    ('Yuval Noah Harari',    1976),
    ('Ernest Hemingway',     1899),
    ('Toni Morrison',        1931),
    ('Franz Kafka',          1883);

-- ------------------------------------------------------------
-- Books (15 rows)
-- ------------------------------------------------------------
INSERT INTO book (title, author_id, genre_id, pub_year, isbn) VALUES
    ('1984',                          1, 1, 1949, '978-0451524935'),
    ('Animal Farm',                   1, 1, 1945, '978-0451526342'),
    ('Harry Potter and the Sorcerer''s Stone', 2, 7, 1997, '978-0439708180'),
    ('Harry Potter and the Chamber of Secrets', 2, 7, 1998, '978-0439064873'),
    ('Murder on the Orient Express',  3, 3, 1934, '978-0007119318'),
    ('The ABC Murders',               3, 3, 1936, '978-0007299010'),
    ('The Shining',                   4, 8, 1977, '978-0307743657'),
    ('It',                            4, 8, 1986, '978-1501156700'),
    ('Foundation',                    5, 2, 1951, '978-0553293357'),
    ('I, Robot',                      5, 2, 1950, '978-0553294385'),
    ('The Lord of the Rings',         6, 7, 1954, '978-0544003415'),
    ('Sapiens',                       7, 4, 2011, '978-0062316097'),
    ('The Old Man and the Sea',       8, 1, 1952, '978-0684801223'),
    ('Beloved',                       9, 1, 1987, '978-1400033416'),
    ('The Metamorphosis',            10, 1, 1915, '978-0553213690');

-- ------------------------------------------------------------
-- Book Copies (30 rows — 2 copies per book)
-- ------------------------------------------------------------
INSERT INTO book_copy (book_id, status) VALUES
    (1,'available'),(1,'available'),
    (2,'available'),(2,'on_loan'),
    (3,'available'),(3,'available'),
    (4,'on_loan'),(4,'available'),
    (5,'available'),(5,'available'),
    (6,'available'),(6,'lost'),
    (7,'available'),(7,'on_loan'),
    (8,'available'),(8,'available'),
    (9,'available'),(9,'available'),
    (10,'on_loan'),(10,'available'),
    (11,'available'),(11,'available'),
    (12,'available'),(12,'on_loan'),
    (13,'available'),(13,'available'),
    (14,'available'),(14,'available'),
    (15,'available'),(15,'available');

-- ------------------------------------------------------------
-- Readers (15 rows)
-- ------------------------------------------------------------
INSERT INTO reader (full_name, email, date_of_birth) VALUES
    ('Alice Johnson',   'alice@mail.com',   '1995-03-12'),
    ('Bob Williams',    'bob@mail.com',     '1988-07-25'),
    ('Carol Smith',     'carol@mail.com',   '2000-11-05'),
    ('David Brown',     'david@mail.com',   '1975-01-30'),
    ('Eva Davis',       'eva@mail.com',     '1992-06-18'),
    ('Frank Miller',    'frank@mail.com',   '1985-09-22'),
    ('Grace Wilson',    'grace@mail.com',   '1998-04-14'),
    ('Henry Moore',     'henry@mail.com',   '1970-12-08'),
    ('Isla Taylor',     'isla@mail.com',    '2001-08-19'),
    ('Jack Anderson',   'jack@mail.com',    '1993-02-27'),
    ('Karen Thomas',    'karen@mail.com',   '1980-05-03'),
    ('Leo Jackson',     'leo@mail.com',     '1999-10-16'),
    ('Mia White',       'mia@mail.com',     '1996-07-07'),
    ('Noah Harris',     'noah@mail.com',    '1987-03-21'),
    ('Olivia Martin',   'olivia@mail.com',  '2002-01-11');

-- ------------------------------------------------------------
-- Loans (20 rows)
-- ------------------------------------------------------------
INSERT INTO loan (reader_id, book_copy_id, issued_at, due_date, returned_at, status) VALUES
    (1,  4,  '2025-01-10', '2025-01-24', '2025-01-22', 'returned'),
    (2,  7,  '2025-01-15', '2025-01-29', '2025-01-28', 'returned'),
    (3,  10, '2025-02-01', '2025-02-15', '2025-02-14', 'returned'),
    (4,  14, '2025-02-10', '2025-02-24', NULL,          'active'),
    (5,  19, '2025-02-20', '2025-03-06', NULL,          'active'),
    (6,  24, '2025-03-01', '2025-03-15', '2025-03-13', 'returned'),
    (7,  2,  '2025-03-05', '2025-03-19', NULL,          'active'),
    (8,  6,  '2025-03-10', '2025-03-24', '2025-03-22', 'returned'),
    (9,  12, '2025-03-15', '2025-03-29', NULL,          'active'),
    (10, 16, '2025-03-20', '2025-04-03', '2025-04-01', 'returned'),
    (11, 20, '2025-04-01', '2025-04-15', NULL,          'active'),
    (12, 26, '2025-04-05', '2025-04-19', '2025-04-18', 'returned'),
    (13, 30, '2025-04-10', '2025-04-24', NULL,          'active'),
    (14, 4,  '2025-04-15', '2025-04-29', '2025-04-27', 'returned'),
    (15, 8,  '2025-04-20', '2025-05-04', NULL,          'active'),
    (1,  10, '2025-05-01', '2025-05-15', NULL,          'active'),
    (2,  18, '2025-05-05', '2025-05-19', NULL,          'active'),
    (3,  22, '2025-05-08', '2025-05-22', NULL,          'active'),
    (4,  28, '2025-05-09', '2025-05-23', NULL,          'active'),
    (5,  6,  '2025-05-10', '2025-05-24', NULL,          'active');

-- ------------------------------------------------------------
-- Verify counts
-- ------------------------------------------------------------
SELECT 'genre'     AS tbl, COUNT(*) FROM genre
UNION ALL SELECT 'author',    COUNT(*) FROM author
UNION ALL SELECT 'book',      COUNT(*) FROM book
UNION ALL SELECT 'book_copy', COUNT(*) FROM book_copy
UNION ALL SELECT 'reader',    COUNT(*) FROM reader
UNION ALL SELECT 'loan',      COUNT(*) FROM loan;

-- ------------------------------------------------------------
-- INTENTIONAL CONSTRAINT ERRORS — run these separately to see errors
-- ------------------------------------------------------------

-- ERROR 1: Duplicate email (UNIQUE violation)
-- INSERT INTO reader (full_name, email, date_of_birth)
-- VALUES ('Fake Alice', 'alice@mail.com', '1990-01-01');
-- Expected error: duplicate key value violates unique constraint "reader_email_key"

-- ERROR 2: Invalid copy status (CHECK violation)
-- INSERT INTO book_copy (book_id, status) VALUES (1, 'damaged');
-- Expected error: new row violates check constraint "book_copy_status_check"

-- ERROR 3: Due date before issue date (CHECK violation)
-- INSERT INTO loan (reader_id, book_copy_id, issued_at, due_date)
-- VALUES (1, 1, now(), CURRENT_DATE - INTERVAL '1 day');
-- Expected error: new row violates check constraint "loan_due_date_check"
