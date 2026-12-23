CREATE TABLE IF NOT EXISTS webhook_receipts (id TEXT PRIMARY KEY, provider TEXT NOT NULL, event_id TEXT NOT NULL, received_at TEXT NOT NULL DEFAULT (datetime('now')), processed_at TEXT, status TEXT NOT NULL DEFAULT 'received', attempts INTEGER NOT NULL DEFAULT 0, last_error TEXT, UNIQUE(provider,event_id));
CREATE TABLE IF NOT EXISTS idempotency_keys (key TEXT PRIMARY KEY, scope TEXT NOT NULL, response_code INTEGER, response_body TEXT, created_at TEXT NOT NULL DEFAULT (datetime('now')), expires_at TEXT NOT NULL);
CREATE INDEX IF NOT EXISTS idx_idempotency_expires ON idempotency_keys(expires_at);
CREATE TABLE IF NOT EXISTS job_runs (id TEXT PRIMARY KEY, job_type TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'queued', attempts INTEGER NOT NULL DEFAULT 0, scheduled_at TEXT NOT NULL DEFAULT (datetime('now')), started_at TEXT, finished_at TEXT, error TEXT);
CREATE INDEX IF NOT EXISTS idx_job_runs_status_schedule ON job_runs(status,scheduled_at);
CREATE TABLE IF NOT EXISTS edge_settings (key TEXT PRIMARY KEY, value TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT (datetime('now')));
