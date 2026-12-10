CREATE TABLE IF NOT EXISTS `nevera_documents` (
    `id`         INT(11)      NOT NULL AUTO_INCREMENT,
    `type`       ENUM('small','medium','large') NOT NULL DEFAULT 'small',
    `model`      VARCHAR(60)  NOT NULL,
    `coords`     LONGTEXT     NOT NULL,
    `heading`    FLOAT        NOT NULL DEFAULT 0.0,
    `job`        VARCHAR(50)  DEFAULT NULL,
    `public`     TINYINT(1)   NOT NULL DEFAULT 0,
    `locked`     TINYINT(1)   NOT NULL DEFAULT 0,
    `lock_code`  VARCHAR(10)  DEFAULT NULL,
    `paper`      INT(11)      NOT NULL DEFAULT 0,
    `toner`      FLOAT        NOT NULL DEFAULT 0,
    `toner_mode` ENUM('bw','color') NOT NULL DEFAULT 'bw',
    `owner`      VARCHAR(60)  DEFAULT NULL,
    `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `nevera_dokumenti` (
    `id`          INT(11)     NOT NULL AUTO_INCREMENT,
    `printer_id`  INT(11)     NOT NULL,
    `owner_id`    VARCHAR(60) NOT NULL,
    `owner_name`  VARCHAR(60) NOT NULL DEFAULT '',
    `doc_name`    VARCHAR(100) NOT NULL,
    `url`         TEXT        NOT NULL,
    `format`      ENUM('business_card','medium','a4') NOT NULL DEFAULT 'a4',
    `created_at`  TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_printer` (`printer_id`),
    KEY `idx_owner`   (`owner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS nevera_migrations (
    resource VARCHAR(64) NOT NULL,
    version INT NOT NULL,
    applied_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (resource, version)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 1);
