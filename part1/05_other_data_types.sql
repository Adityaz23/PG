DROP TABLE IF EXISTS basics.app_events;
CREATE TABLE basics.app_events(
  -- UUID -> Unique identifier
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_name TEXT NOT NULL,
  -- JSONB -> When you need to have flexible metadata format for your column we should take this type.
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.app_events (event_name,metadata)
VALUES
(
  'sign-up',
  '{"browser":"chrome"}'
),
(
  'sign-in',
  '{"browser":"brave"}'
),
(
  'signed-in',
  '{"user":"aditya"}'
);
-- SELECT * FROM basics.app_events;
SELECT event_name,metadata ->> 'browser' AS browser FROM basics.app_events WHERE metadata ? 'browser';
SELECT metadata -> 'browser' AS browser FROM basics.app;
