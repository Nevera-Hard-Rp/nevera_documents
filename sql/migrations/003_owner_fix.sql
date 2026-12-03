-- old rows where owner was the server src number — PRT-005
UPDATE nevera_documents SET owner = NULL WHERE owner REGEXP '^[0-9]+$';

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 3);
