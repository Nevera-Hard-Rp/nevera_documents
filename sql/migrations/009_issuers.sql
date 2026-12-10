-- Boss-appointed employees who may issue that job's cards. A row stays after they leave the job.
CREATE TABLE IF NOT EXISTS nevera_documents_issuers (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    job VARCHAR(50) NOT NULL,
    citizenid VARCHAR(64) NOT NULL,
    license VARCHAR(80) NOT NULL,
    name VARCHAR(80) NOT NULL,
    appointed_by VARCHAR(64) NOT NULL,
    appointed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uniq_job_citizen (job, citizenid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 9);
