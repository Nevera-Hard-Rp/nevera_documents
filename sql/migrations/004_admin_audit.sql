-- A shared admin-audit resource will own this table later.
CREATE TABLE IF NOT EXISTS nevera_admin_audit (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  actor_license VARCHAR(80) NOT NULL, actor_name VARCHAR(64),
  target_cid VARCHAR(16), action VARCHAR(48) NOT NULL,
  payload JSON, reason VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_target (target_cid, created_at), KEY idx_actor (actor_license, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO nevera_migrations (resource, version) VALUES ('nevera_documents', 4);
