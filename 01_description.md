# Practice 1 — Domain Analysis: Library Information System

## Roles (2–4)

| Role | Description |
|------|-------------|
| **Reader** | Borrows books, views availability, returns books |
| **Librarian** | Manages books, authors, loans, and readers |
| **Administrator** | Manages user accounts, roles, and system settings |

---

## Entities (5–8)

| Entity | Description |
|--------|-------------|
| `reader` | A registered library member who can borrow books |
| `author` | A person who wrote one or more books |
| `book` | A book available in the library collection |
| `book_copy` | A physical copy of a book (a book may have multiple copies) |
| `loan` | A borrowing event: which reader took which copy and when |
| `genre` | A literary category assigned to books (e.g. Fiction, Science) |

---

## Operations (5–10)

1. Register a new reader
2. Add a new book (and its author/genre)
3. Add physical copies of a book
4. Issue a book copy to a reader (create loan)
5. Return a book copy (close loan)
6. Search for available book copies
7. View a reader's loan history
8. List overdue loans
9. Update book information
10. Deactivate a reader account

---

## Business Rules (≥8)

1. A reader's **email must be unique** in the system.
2. A **loan cannot be created** if no available copy exists for the book.
3. A copy can only be **on loan to one reader at a time** (no overlapping active loans).
4. The **due date** of a loan must be after the issue date.
5. A **book must have at least one author**.
6. The book's **publication year** must be between 1450 and the current year.
7. A **copy status** can only be: `available`, `on_loan`, or `lost`.
8. A **loan status** can only be: `active` or `returned`.
9. A reader's **date of birth** must make them at least 7 years old.
10. An **author's full name** cannot be empty or null.

---

## Reporting Questions (≥5)

1. Which books are currently available for borrowing?
2. Which readers have overdue loans (past due date, not yet returned)?
3. What is the total number of loans per book (most popular books)?
4. Which reader has borrowed the most books?
5. How many books are in each genre?
6. Which books have no available copies right now?
