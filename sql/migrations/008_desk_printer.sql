-- The police desk issues a card with no printer, so printer_id may be empty.
ALTER TABLE nevera_documents_documents MODIFY printer_id INT NULL;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 8);
