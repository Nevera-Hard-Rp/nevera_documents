-- Job officers revoke manager cards. History needs that source.
ALTER TABLE nevera_documents_document_history
    MODIFY `source` ENUM('player','issuer','admin','system','jobofficer') NOT NULL;
INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 18);
