-- Legacy resource name nevera_printeri. The Lua starter renames the tables
-- before this file runs, and only when the old table exists and the new one does not.
-- This statement keeps the old migration rows and copies them onto the new name.

INSERT IGNORE INTO nevera_migrations (resource, version)
SELECT 'nevera_documents', version FROM nevera_migrations WHERE resource = 'nevera_printeri';

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 12);
