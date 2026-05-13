# Practice 3 — Logical Model: Library Database

## Tables

---

### `genre`
Stores literary genres / categories.

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY |
| `name` | TEXT | NOT NULL, UNIQUE |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

---

### `author`
Stores information about book authors.

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY |
| `full_name` | TEXT | NOT NULL |
| `birth_year` | INT | CHECK (birth_year > 1000) |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

---

### `book`
Represents a book title in the collection.

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY |
| `title` | TEXT | NOT NULL |
| `author_id` | BIGINT | NOT NULL, FK → author(id) |
| `genre_id` | BIGINT | FK → genre(id) |
| `pub_year` | INT | CHECK (pub_year BETWEEN 1450 AND 2100) |
| `isbn` | TEXT | UNIQUE |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

---

### `book_copy`
Represents a physical copy of a book.

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY |
| `book_id` | BIGINT | NOT NULL, FK → book(id) |
| `status` | TEXT | NOT NULL, CHECK IN ('available','on_loan','lost'), DEFAULT 'available' |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

---

### `reader`
Registered library members.

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY |
| `full_name` | TEXT | NOT NULL |
| `email` | TEXT | NOT NULL, UNIQUE |
| `date_of_birth` | DATE | NOT NULL |
| `is_active` | BOOLEAN | NOT NULL, DEFAULT true |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

---

### `loan`
A borrowing event linking a reader to a book copy.

| Column | Type | Constraints |
|--------|------|-------------|
| `id` | BIGSERIAL | PRIMARY KEY |
| `reader_id` | BIGINT | NOT NULL, FK → reader(id) |
| `book_copy_id` | BIGINT | NOT NULL, FK → book_copy(id) |
| `issued_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |
| `due_date` | DATE | NOT NULL |
| `returned_at` | TIMESTAMPTZ | — |
| `status` | TEXT | NOT NULL, CHECK IN ('active','returned'), DEFAULT 'active' |
| `created_at` | TIMESTAMPTZ | NOT NULL, DEFAULT now() |

---

## Relationships Summary

```
author  1──N  book
genre   1──N  book
book    1──N  book_copy
reader  1──N  loan
book_copy 1──N  loan
```

> `loan` is the junction between `reader` and `book_copy`, implementing the M:N relationship between readers and books through physical copies.
