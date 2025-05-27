CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE SCHEMA IF NOT EXISTS groupscholar_engagement_timeline;

SET search_path TO groupscholar_engagement_timeline;

CREATE TABLE IF NOT EXISTS engagement_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  scholar_id text NOT NULL,
  event_type text NOT NULL,
  note text,
  source text,
  staff_owner text,
  occurred_at timestamptz NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS engagement_events_scholar_idx ON engagement_events (scholar_id);
CREATE INDEX IF NOT EXISTS engagement_events_occurred_idx ON engagement_events (occurred_at DESC);

DELETE FROM engagement_events WHERE source = 'seed';

INSERT INTO engagement_events (scholar_id, event_type, note, source, staff_owner, occurred_at)
VALUES
  ('scholar-1021', 'check_in', 'Discussed spring semester goals and GPA targets.', 'seed', 'alyssa', now() - interval '14 days'),
  ('scholar-1021', 'follow_up', 'Sent follow-up resources on time management.', 'seed', 'alyssa', now() - interval '12 days'),
  ('scholar-1042', 'mentoring_session', 'Reviewed scholarship shortlist and application timeline.', 'seed', 'devon', now() - interval '9 days'),
  ('scholar-1107', 'check_in', 'Confirmed internship interview schedule.', 'seed', 'sasha', now() - interval '7 days'),
  ('scholar-1193', 'outreach', 'Reached out to re-engage after missed check-in.', 'seed', 'micah', now() - interval '5 days'),
  ('scholar-1042', 'follow_up', 'Shared essay feedback and next revision targets.', 'seed', 'devon', now() - interval '3 days');
