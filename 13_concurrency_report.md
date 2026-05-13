# Practice 13 — Concurrent Access (2 Sessions)

## Objective

Observe what happens when two database sessions try to UPDATE the same row simultaneously — demonstrating PostgreSQL's row-level locking behavior.

---

## Setup

Open **two Query Tool windows** in pgAdmin (Tools → Query Tool, open twice).
Both connect to `projectdb_student`.

---

## Step-by-Step Instructions

### Session A — starts first, holds the lock

```sql
-- Session A
BEGIN;
UPDATE loan SET status = 'returned', returned_at = now() WHERE id = 15;
-- Do NOT commit yet — leave the transaction open
```

After this, Session A holds an **exclusive row lock** on `loan` row with `id = 15`.

---

### Session B — tries to update the same row

```sql
-- Session B (run immediately after Session A's BEGIN+UPDATE)
BEGIN;
UPDATE loan SET status = 'returned', returned_at = now() WHERE id = 15;
-- This query will HANG / WAIT — it cannot proceed until Session A releases the lock
```

You will see Session B's query is **pending** (spinning / no result returned).
This is the lock wait in action.

---

### Release the lock — commit Session A

```sql
-- Back in Session A
COMMIT;
```

Once Session A commits, the lock is released.
Session B's UPDATE will now execute immediately and complete.

---

### Finish Session B

```sql
-- Back in Session B
COMMIT;
```

---

## Observation

| Step | Session A | Session B |
|------|-----------|-----------|
| 1 | `BEGIN; UPDATE loan ... WHERE id=15` | — |
| 2 | (waiting for COMMIT) | `BEGIN; UPDATE loan ... WHERE id=15` → **waits** |
| 3 | `COMMIT` | Unblocked, UPDATE executes |
| 4 | — | `COMMIT` |

---

## Explanation (in my own words)

When Session A ran `UPDATE loan WHERE id = 15` inside a transaction, PostgreSQL placed an **exclusive lock** on that specific row. This lock prevents any other transaction from modifying the same row at the same time.

Session B attempted to update the same row, but because Session A had not yet committed, Session B's query went into a **waiting state**. It did not fail — it simply paused.

The moment Session A called `COMMIT`, PostgreSQL released the lock. Session B detected this, acquired its own lock, and ran its UPDATE. Then Session B also committed.

This behavior is called **pessimistic row locking** and it ensures that two concurrent changes to the same row do not overwrite each other, which is essential for a library system where two librarians could theoretically try to return the same book copy simultaneously.

---

## How to Check for Locks (optional)

```sql
-- Run in a third window while Session B is waiting
SELECT pid, wait_event_type, wait_event, state, query
FROM pg_stat_activity
WHERE state != 'idle';
```

You will see Session B in `wait_event_type = 'Lock'` state.
