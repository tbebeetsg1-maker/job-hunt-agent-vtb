-- Migration 04 (Dec 1, 2026): add the job lane from AI scoring
-- Primary = AI automation roles, Safety = Data Analyst roles, None = other
ALTER TABLE jobs
  ADD COLUMN IF NOT EXISTS lane VARCHAR(10);

ALTER TABLE jobs
  DROP CONSTRAINT IF EXISTS chk_jobs_lane;

ALTER TABLE jobs
  ADD CONSTRAINT chk_jobs_lane CHECK (lane IN ('Primary', 'Safety', 'None'));
