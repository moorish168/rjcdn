-- Speed up `/access-logs?client_ip=…` filters the same way status-class does:
-- leading `client_ip` matches the equality predicate; `ts DESC` covers ORDER BY.
-- Runs inside sqlx's migration transaction, so CONCURRENTLY is unavailable.
CREATE INDEX IF NOT EXISTS idx_access_logs_client_ip_ts
    ON access_logs (client_ip, ts DESC);
