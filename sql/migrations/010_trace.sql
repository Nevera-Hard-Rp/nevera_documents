-- Hidden printer mark on prints and official cards. Runs once.
ALTER TABLE `nevera_dokumenti`
    ADD COLUMN `trace` JSON NULL;

ALTER TABLE `nevera_documents_documents`
    ADD COLUMN `trace` JSON NULL;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 10);
