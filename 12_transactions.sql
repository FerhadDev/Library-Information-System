-- ============================================================
-- Practice 12: Transactions (COMMIT / ROLLBACK) — Library Database
-- ============================================================

-- ============================================================
-- SCENARIO A: Successful COMMIT — Return a book
-- Steps:
--   1. Mark the loan as returned
--   2. Update the book copy status back to 'available'
--   3. COMMIT both changes together
-- ============================================================

BEGIN;

-- Step 1: Close the loan
UPDATE loan
SET status      = 'returned',
    returned_at = now()
WHERE id = 4
  AND status = 'active';

-- Step 2: Free up the copy
UPDATE book_copy
SET status = 'available'
WHERE id = (SELECT book_copy_id FROM loan WHERE id = 4);

-- Verify before committing
SELECT l.id, l.status, l.returned_at, bc.status AS copy_status
FROM loan l
JOIN book_copy bc ON bc.id = l.book_copy_id
WHERE l.id = 4;

COMMIT;

-- Confirm changes were saved
SELECT l.id, l.status, l.returned_at, bc.status AS copy_status
FROM loan l
JOIN book_copy bc ON bc.id = l.book_copy_id
WHERE l.id = 4;


-- ============================================================
-- SCENARIO B: Failed transaction — ROLLBACK on invalid status
-- Steps:
--   1. Start a transaction
--   2. A valid UPDATE succeeds
--   3. An invalid UPDATE violates CHECK constraint → error
--   4. ROLLBACK ensures nothing is committed
-- ============================================================

BEGIN;

-- Step 1: Valid update (this succeeds)
UPDATE loan
SET due_date = due_date + INTERVAL '7 days'
WHERE id = 5;

-- Step 2: Invalid update — 'damaged' is not in CHECK list → ERROR
UPDATE book_copy
SET status = 'damaged'   -- violates CHECK (status IN ('available','on_loan','lost'))
WHERE id = 7;

-- Because the error above fires, we ROLLBACK everything
ROLLBACK;

-- Confirm loan id=5 was NOT changed (due_date unchanged)
SELECT id, due_date, status FROM loan WHERE id = 5;
