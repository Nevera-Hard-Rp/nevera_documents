-- In-game card photos. The item only stores db:<doc_id>. The image itself stays here.
CREATE TABLE IF NOT EXISTS nevera_documents_photos (
    doc_id     INT UNSIGNED NOT NULL,
    data       MEDIUMTEXT   NOT NULL,
    created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (doc_id),
    CONSTRAINT fk_photo_doc FOREIGN KEY (doc_id) REFERENCES nevera_documents_documents (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 7);
