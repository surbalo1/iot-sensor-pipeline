-- Runs once, when the database volume is first created.
CREATE TABLE IF NOT EXISTS readings (
  id SERIAL PRIMARY KEY,
  temperature DOUBLE PRECISION NOT NULL,
  timestamp TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS readings_timestamp_idx ON readings (timestamp DESC);
