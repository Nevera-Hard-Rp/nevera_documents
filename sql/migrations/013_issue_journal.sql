-- Crash journal for an official card. Written before the first side effect.
-- Runs once. The migration table records version 13.

CREATE TABLE IF NOT EXISTS nevera_documents_issue_journal (
    id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
    token          VARCHAR(40)  NOT NULL,
    state          ENUM('open','done','rolled_back','needs_admin') NOT NULL DEFAULT 'open',
    issuer_cid     VARCHAR(64)  NOT NULL,
    holder_cid     VARCHAR(64)  NOT NULL,
    template       VARCHAR(64)  NOT NULL,
    printer_id     INT          NULL,
    account        VARCHAR(16)  NOT NULL,
    amount         INT          NOT NULL DEFAULT 0,
    paper          TINYINT      NOT NULL DEFAULT 0,
    toner          INT          NOT NULL DEFAULT 0,
    doc_id         INT          NULL,
    item_given     TINYINT      NOT NULL DEFAULT 0,
    refund_pending TINYINT      NOT NULL DEFAULT 0,
    error          VARCHAR(160) NULL,
    created_at     DATETIME     NOT NULL,
    updated_at     DATETIME     NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_token (token),
    KEY idx_state (state),
    KEY idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 13);
