-- New installs apply these columns from server/sv_migrate.lua (information_schema).
-- This file is not executed. An existing database already has version 2 recorded.

ALTER TABLE nevera_documents ADD COLUMN total_prints INT NOT NULL DEFAULT 0;
ALTER TABLE nevera_dokumenti ADD COLUMN char_name VARCHAR(100) NOT NULL DEFAULT '';
ALTER TABLE nevera_dokumenti ADD COLUMN print_mode ENUM('bw','color') NOT NULL DEFAULT 'bw';

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 2);
