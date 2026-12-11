-- Starter schema. Adjust column names after inspecting your real Garmin CSV exports (Phase 0).
CREATE TABLE IF NOT EXISTS raw_files (
    file_id        SERIAL PRIMARY KEY,
    file_name      TEXT NOT NULL,
    file_hash      TEXT NOT NULL UNIQUE,   -- prevents loading the same export twice
    s3_key         TEXT,
    status         TEXT NOT NULL,          -- loaded | quarantined
    reason         TEXT,
    loaded_at      TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS dim_club (
    club_id    SERIAL PRIMARY KEY,
    club_name  TEXT UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS dim_session (
    session_id    SERIAL PRIMARY KEY,
    session_date  DATE,
    file_id       INT REFERENCES raw_files(file_id)
);

CREATE TABLE IF NOT EXISTS fact_shot (
    shot_id       SERIAL PRIMARY KEY,
    session_id    INT REFERENCES dim_session(session_id),
    club_id       INT REFERENCES dim_club(club_id),
    shot_number   INT,
    club_speed    NUMERIC,
    ball_speed    NUMERIC,
    smash_factor  NUMERIC,
    launch_angle  NUMERIC,
    spin_rate     NUMERIC,
    carry_distance NUMERIC,
    total_distance NUMERIC,
    offline_distance NUMERIC
);
