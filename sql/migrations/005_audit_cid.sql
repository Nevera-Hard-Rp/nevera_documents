-- target_cid must fit a citizenid. VARCHAR(16) was too short. NULL stays allowed.
ALTER TABLE nevera_admin_audit MODIFY target_cid VARCHAR(64) NULL;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 5);
