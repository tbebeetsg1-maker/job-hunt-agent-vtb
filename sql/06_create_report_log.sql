-- Migration 06 (Dec 1, 2026): one row per day a daily report is sent
-- Used by the hourly schedule's "Already sent today?" check (one report per day)
-- and as an automatic run log.
CREATE TABLE IF NOT EXISTS report_log (
  report_date     DATE PRIMARY KEY,
  sent_at         TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  trigger_type    VARCHAR(10) NOT NULL CHECK (trigger_type IN ('schedule', 'manual')),
  emails_read     INTEGER NOT NULL DEFAULT 0,
  new_jobs_saved  INTEGER NOT NULL DEFAULT 0,
  jobs_shown      INTEGER NOT NULL DEFAULT 0
);
