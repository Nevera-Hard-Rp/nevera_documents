-- Document status history. The card row itself is not rewritten.
-- Runs once. The migration table records version 11.

ALTER TABLE `nevera_documents_documents`
    MODIFY `status` ENUM('active','lost','stolen','replaced','revoked','revoked_job') NOT NULL DEFAULT 'active';

CREATE TABLE IF NOT EXISTS nevera_documents_document_history (
    id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
    document_id   INT UNSIGNED NOT NULL,
    serial        VARCHAR(16)  NULL,
    old_status    VARCHAR(16)  NULL,
    new_status    VARCHAR(16)  NOT NULL,
    reason        VARCHAR(160) NOT NULL,
    actor_cid     VARCHAR(64)  NULL,
    actor_license VARCHAR(80)  NULL,
    actor_name    VARCHAR(80)  NULL,
    source        ENUM('player','issuer','admin','system') NOT NULL,
    created_at    DATETIME     NOT NULL,
    PRIMARY KEY (id),
    KEY idx_document (document_id),
    KEY idx_serial (serial),
    KEY idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 11);
