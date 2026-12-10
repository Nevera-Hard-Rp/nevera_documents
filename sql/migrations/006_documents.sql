-- Official card register. One row per issued card. serial is filled from the insert id.
CREATE TABLE IF NOT EXISTS nevera_documents_documents (
    id                INT UNSIGNED NOT NULL AUTO_INCREMENT,
    serial            VARCHAR(16)  NULL,
    template          VARCHAR(64)  NOT NULL,
    holder_cid        VARCHAR(64)  NOT NULL,
    data              JSON         NOT NULL,
    photo             VARCHAR(255) NULL,
    issued_by_cid     VARCHAR(64)  NOT NULL,
    issued_by_license VARCHAR(80)  NULL,
    issued_by_name    VARCHAR(80)  NULL,
    printer_id        INT          NOT NULL,
    issued_at         DATETIME     NOT NULL,
    expires_at        DATETIME     NULL,
    status            ENUM('active','lost','replaced','revoked') NOT NULL DEFAULT 'active',
    PRIMARY KEY (id),
    UNIQUE KEY uq_serial (serial),
    KEY idx_holder (holder_cid),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 6);
