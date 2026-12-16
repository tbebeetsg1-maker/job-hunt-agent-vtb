-- Migration 08 (Dec 16, 2026): allow Glassdoor as a job source
BEGIN;
ALTER TABLE jobs DROP CONSTRAINT jobs_source_check;
ALTER TABLE jobs ADD CONSTRAINT jobs_source_check
  CHECK (source IN ('LinkedIn','Dice','Indeed','Monster','Handshake','LandOffer','Glassdoor'));
COMMIT;
