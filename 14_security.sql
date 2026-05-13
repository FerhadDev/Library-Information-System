-- ============================================================
-- Practice 14: Roles & Security — Library Database
-- ============================================================
-- Run as superuser (postgres) in projectdb_student
-- ============================================================

-- ------------------------------------------------------------
-- Step 1: Create roles
-- ------------------------------------------------------------
CREATE ROLE app_readonly LOGIN PASSWORD 'readonly123';
CREATE ROLE app_writer   LOGIN PASSWORD 'writer123';

-- ------------------------------------------------------------
-- Step 2: Grant connection to the database
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE projectdb_student TO app_readonly;
GRANT CONNECT ON DATABASE projectdb_student TO app_writer;

-- ------------------------------------------------------------
-- Step 3: Grant schema usage
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;

-- ------------------------------------------------------------
-- Step 4: Grant table-level privileges
-- ------------------------------------------------------------

-- app_readonly: SELECT only
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

-- app_writer: full DML
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;

-- Also grant usage on sequences so app_writer can INSERT (BIGSERIAL uses sequences)
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

-- ------------------------------------------------------------
-- Step 5: Verification queries (run as postgres / superuser)
-- ------------------------------------------------------------

-- See all roles and their attributes
SELECT rolname, rolcanlogin, rolsuper
FROM pg_roles
WHERE rolname IN ('app_readonly', 'app_writer');

-- See table-level privileges
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('app_readonly', 'app_writer')
ORDER BY grantee, table_name, privilege_type;

-- ------------------------------------------------------------
-- Step 6: Test app_readonly — should FAIL with permission denied
-- ------------------------------------------------------------
-- Connect as app_readonly in a new Query Tool session:
--   Host: localhost, Port: 5432
--   Database: projectdb_student
--   Username: app_readonly, Password: readonly123
--
-- Then run this INSERT — it MUST fail:

-- INSERT INTO reader (full_name, email, date_of_birth)
-- VALUES ('Test Readonly', 'test@readonly.com', '1990-01-01');
-- Expected error: ERROR: permission denied for table reader

-- ------------------------------------------------------------
-- Step 7: Test app_writer — should SUCCEED
-- ------------------------------------------------------------
-- Connect as app_writer:
--   Username: app_writer, Password: writer123
--
-- Then run:

-- INSERT INTO genre (name) VALUES ('Test Genre');
-- SELECT * FROM genre WHERE name = 'Test Genre';
-- DELETE FROM genre WHERE name = 'Test Genre';
-- Expected: all three operations succeed

-- ------------------------------------------------------------
-- Cleanup (optional — only if you want to remove test roles)
-- ------------------------------------------------------------
-- REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly;
-- REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_writer;
-- REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM app_writer;
-- REVOKE CONNECT ON DATABASE projectdb_student FROM app_readonly;
-- REVOKE CONNECT ON DATABASE projectdb_student FROM app_writer;
-- DROP ROLE app_readonly;
-- DROP ROLE app_writer;
