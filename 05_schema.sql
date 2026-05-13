-- ============================================================
-- Practice 5: DDL Schema — Library Database
-- Database: projectdb_student
-- ============================================================

-- Run in order; drop first if re-running
DROP TABLE IF EXISTS loan       CASCADE;
DROP TABLE IF EXISTS book_copy  CASCADE;
DROP TABLE IF EXISTS book       CASCADE;
DROP TABLE IF EXISTS author     CASCADE;
DROP TABLE IF EXISTS genre      CASCADE;
DROP TABLE IF EXISTS reader     CASCADE;

-- ------------------------------------------------------------
-- genre: literary categories
-- ------------------------------------------------------------
CREATE TABLE genre (
    id         BIGSERIAL    PRIMARY KEY,
    name       TEXT         NOT NULL UNIQUE,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- author: book authors
-- ------------------------------------------------------------
CREATE TABLE author (
    id         BIGSERIAL    PRIMARY KEY,
    full_name  TEXT         NOT NULL,
    birth_year INT          CHECK (birth_year > 1000 AND birth_year <= 2024),
    created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- book: title catalogue
-- ------------------------------------------------------------
CREATE TABLE book (
    id         BIGSERIAL    PRIMARY KEY,
    title      TEXT         NOT NULL,
    author_id  BIGINT       NOT NULL REFERENCES author(id),
    genre_id   BIGINT       REFERENCES genre(id),
    pub_year   INT          CHECK (pub_year BETWEEN 1450 AND 2100),
    isbn       TEXT         UNIQUE,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- book_copy: physical copies of each book
-- ------------------------------------------------------------
CREATE TABLE book_copy (
    id         BIGSERIAL    PRIMARY KEY,
    book_id    BIGINT       NOT NULL REFERENCES book(id),
    status     TEXT         NOT NULL DEFAULT 'available'
                            CHECK (status IN ('available', 'on_loan', 'lost')),
    created_at TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- reader: registered library members
-- ------------------------------------------------------------
CREATE TABLE reader (
    id            BIGSERIAL    PRIMARY KEY,
    full_name     TEXT         NOT NULL,
    email         TEXT         NOT NULL UNIQUE,
    date_of_birth DATE         NOT NULL CHECK (date_of_birth < CURRENT_DATE - INTERVAL '7 years'),
    is_active     BOOLEAN      NOT NULL DEFAULT true,
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- loan: borrowing events
-- ------------------------------------------------------------
CREATE TABLE loan (
    id            BIGSERIAL    PRIMARY KEY,
    reader_id     BIGINT       NOT NULL REFERENCES reader(id),
    book_copy_id  BIGINT       NOT NULL REFERENCES book_copy(id),
    issued_at     TIMESTAMPTZ  NOT NULL DEFAULT now(),
    due_date      DATE         NOT NULL CHECK (due_date > issued_at::date),
    returned_at   TIMESTAMPTZ,
    status        TEXT         NOT NULL DEFAULT 'active'
                               CHECK (status IN ('active', 'returned')),
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);
