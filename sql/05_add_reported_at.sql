-- Migration 05 (Dec 1, 2026): daily report queue
-- reported_at is stamped when a job appears in a daily report email,
-- so each job is shown exactly once and leftovers roll to the next day.
ALTER TABLE jobs
  ADD COLUMN IF NOT EXISTS reported_at TIMESTAMPTZ;

-- Speeds up "jobs not reported yet, best score first"
CREATE INDEX IF NOT EXISTS idx_jobs_unreported
  ON jobs (match_score DESC)
  WHERE reported_at IS NULL;
