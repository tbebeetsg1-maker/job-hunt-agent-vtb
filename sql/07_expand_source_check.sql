-- Migration 07 (Dec 9, 2026): allow the new job boards as sources
-- Handshake and LandOffer alerts were added to the agent, so the jobs table
-- has to accept them (Save jobs to DB failed on jobs_source_check without this).
BEGIN;
ALTER TABLE jobs DROP CONSTRAINT jobs_source_check;
ALTER TABLE jobs ADD CONSTRAINT jobs_source_check
  CHECK (source IN ('LinkedIn','Dice','Indeed','Monster','Handshake','LandOffer'));
COMMIT;
