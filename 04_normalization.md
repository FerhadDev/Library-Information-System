# Practice 4 — Normalization to 3NF

## Problem 1: Author name stored inside book

### BEFORE (violation of 3NF)
```
book(id, title, author_name, author_birth_year, pub_year)
```

**Problem:** `author_name` and `author_birth_year` depend on the author, not on the book.
Every time the author writes a new book, their birth year and name are duplicated.
If the author's name needs to be corrected, you must update every row.

### AFTER (normalized)
```
author(id, full_name, birth_year)
book(id, title, author_id → author.id, pub_year)
```

**Why it's better:** Author attributes are stored once in `author`. Books reference the author via `author_id` (FK). No duplication, no update anomaly.

---

## Problem 2: Genre name stored inside book

### BEFORE (violation of 3NF)
```
book(id, title, author_id, genre_name, genre_description, pub_year)
```

**Problem:** `genre_name` and `genre_description` describe the genre, not the book.
Many books share the same genre — data is duplicated across rows.
Renaming a genre requires updating every book with that genre.

### AFTER (normalized)
```
genre(id, name)
book(id, title, author_id, genre_id → genre.id, pub_year)
```

**Why it's better:** Genre data lives once in the `genre` table. Books reference it via `genre_id`. Renaming "Science Fiction" → "Sci-Fi" is a single UPDATE on `genre`.

---

## Problem 3: Reader address stored as a single text field (1NF violation)

### BEFORE (1NF violation)
```
reader(id, full_name, email, address)
-- address = "123 Main St, New York, NY 10001"
```

**Problem:** `address` is a composite field containing city, state, and zip in one string.
You cannot filter by city or state using simple WHERE; requires LIKE hacks.

### AFTER (normalized)
```
reader(id, full_name, email, city, state, zip_code)
```

**Why it's better:** Each atomic piece of information is in its own column.
Queries like `WHERE city = 'New York'` work cleanly without string parsing.

---

## Summary of Changes Applied to Logical Model

| Original Field | Moved To | Reason |
|----------------|----------|--------|
| `book.author_name` | `author.full_name` | Transitive dependency on author |
| `book.author_birth_year` | `author.birth_year` | Transitive dependency on author |
| `book.genre_name` | `genre.name` | Transitive dependency on genre |
| `reader.address` | Separate city/state/zip fields | Atomic values (1NF) |
