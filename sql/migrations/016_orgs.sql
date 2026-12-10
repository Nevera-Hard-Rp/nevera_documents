CREATE TABLE IF NOT EXISTS `nevera_documents_orgs` (
  `org_type` VARCHAR(8) NOT NULL,
  `org_id` VARCHAR(40) NOT NULL,
  `label` VARCHAR(64) NOT NULL DEFAULT '',
  `color` VARCHAR(7) NOT NULL DEFAULT '#9AA0A6',
  `updated_by` VARCHAR(64) NOT NULL DEFAULT '',
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`org_type`, `org_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `nevera_documents_org_members` (
  `org_type` VARCHAR(8) NOT NULL,
  `org_id` VARCHAR(40) NOT NULL,
  `citizenid` VARCHAR(64) NOT NULL,
  `function` VARCHAR(32) NOT NULL DEFAULT '',
  `added_by` VARCHAR(64) NOT NULL DEFAULT '',
  `added_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`org_type`, `org_id`, `citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
