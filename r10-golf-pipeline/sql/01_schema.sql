CREATE TABLE IF NOT EXISTS raw_files (
    file_id     SERIAL PRIMARY KEY,
    file_name   TEXT NOT NULL,
    file_hash   TEXT NOT NULL UNIQUE,
    s3_key      TEXT,
    status      TEXT NOT NULL,      -- loaded | quarantined
    reason      TEXT,
    loaded_at   TIMESTAMP DEFAULT now()
);

-- Everything as text, one row per CSV row. Column names are normalized.
CREATE TABLE IF NOT EXISTS stg_shots (
    file_id INT REFERENCES raw_files(file_id),
    row_number INT,
    date TEXT, player TEXT, club_name TEXT, brand_model TEXT, club_type TEXT,
    club_speed TEXT, attack_angle TEXT, club_path TEXT, club_face TEXT, face_to_path TEXT,
    ball_speed TEXT, smash_factor TEXT, launch_angle TEXT, launch_direction TEXT,
    backspin TEXT, sidespin TEXT, spin_rate TEXT, spin_rate_type TEXT, spin_axis TEXT,
    apex_height TEXT, carry_distance TEXT, carry_deviation_angle TEXT, carry_deviation_distance TEXT,
    total_distance TEXT, total_deviation_angle TEXT, total_deviation_distance TEXT,
    target_total_distance TEXT, target_carry_distance TEXT, note TEXT, tag TEXT,
    air_density TEXT, temperature TEXT, air_pressure TEXT, relative_humidity TEXT,
    back_stroke_length TEXT, forward_stroke_length TEXT,
    target_backswing_time TEXT, target_downswing_time TEXT, backswing_time TEXT, downswing_time TEXT,
    target_tempo TEXT, swing_tempo TEXT, backswing_length TEXT,
    hand_plane_back TEXT, hand_plane_down TEXT, wrist_rotation_top TEXT, wrist_rotation TEXT,
    max_hand_speed TEXT, max_hand_speed_at TEXT, hand_transition TEXT
);

CREATE TABLE IF NOT EXISTS dim_player  (player_id SERIAL PRIMARY KEY, player_name TEXT UNIQUE NOT NULL);
CREATE TABLE IF NOT EXISTS dim_club    (club_id SERIAL PRIMARY KEY, club_name TEXT UNIQUE NOT NULL, brand_model TEXT, club_type TEXT);
CREATE TABLE IF NOT EXISTS dim_session (
    session_id SERIAL PRIMARY KEY,
    file_id INT UNIQUE REFERENCES raw_files(file_id),
    session_date DATE
);

CREATE TABLE IF NOT EXISTS fact_shot (
    shot_id SERIAL PRIMARY KEY,
    session_id INT REFERENCES dim_session(session_id),
    player_id INT REFERENCES dim_player(player_id),
    club_id INT REFERENCES dim_club(club_id),
    shot_ts TIMESTAMP,
    shot_number INT,               -- derived: order within the session
    club_speed NUMERIC, attack_angle NUMERIC, club_path NUMERIC, club_face NUMERIC, face_to_path NUMERIC,
    ball_speed NUMERIC, smash_factor NUMERIC, launch_angle NUMERIC, launch_direction NUMERIC,
    backspin NUMERIC, sidespin NUMERIC, spin_rate NUMERIC, spin_rate_type TEXT, spin_axis NUMERIC,
    apex_height NUMERIC, carry_distance NUMERIC, carry_deviation_distance NUMERIC,
    total_distance NUMERIC, total_deviation_distance NUMERIC,
    temperature NUMERIC, air_density NUMERIC, air_pressure NUMERIC, relative_humidity NUMERIC,
    swing_tempo NUMERIC, backswing_time NUMERIC, downswing_time NUMERIC,
    UNIQUE (session_id, player_id, shot_ts)   -- guards against duplicate shots
);
