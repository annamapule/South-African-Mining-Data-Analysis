DROP TABLE IF EXISTS haul_logs;
DROP TABLE IF EXISTS equipment;

-- Folder 1: The Mine Fleet Equipment
CREATE TABLE equipment (
    asset_id TEXT PRIMARY KEY,
    asset_type TEXT, -- 'Haul Truck' or 'Shovel'
    model TEXT
);

-- Folder 2: Production Event Logs (Timestamped)
CREATE TABLE haul_logs (
    log_id INT PRIMARY KEY,
    truck_id TEXT,
    shovel_id TEXT,
    load_start_time TIMESTAMP,
    load_end_time TIMESTAMP,
    dump_time TIMESTAMP,
    tons_carried REAL,
    delay_reason TEXT -- 'None', 'Queue at Crusher', 'Mechanical Failure'
);

INSERT OR IGNORE INTO equipment VALUES ('TR01', 'Haul Truck', 'CAT 789');
INSERT OR IGNORE INTO equipment VALUES ('TR02', 'Haul Truck', 'CAT 789');
INSERT OR IGNORE INTO equipment VALUES ('SH01', 'Shovel', 'PC8000');

-- Loading real mining shift cycles
INSERT OR IGNORE INTO haul_logs VALUES (1, 'TR01', 'SH01', '2026-05-26 06:00:00', '2026-05-26 06:05:00', '2026-05-26 06:20:00', 190.5, 'None');
INSERT OR IGNORE INTO haul_logs VALUES (2, 'TR02', 'SH01', '2026-05-26 06:04:00', '2026-05-26 06:10:00', '2026-05-26 06:35:00', 185.2, 'Queue at Crusher');
INSERT OR IGNORE INTO haul_logs VALUES (3, 'TR01', 'SH01', '2026-05-26 06:25:00', '2026-05-26 06:30:00', '2026-05-26 06:48:00', 192.0, 'None');
INSERT OR IGNORE INTO haul_logs VALUES (4, 'TR02', 'SH01', '2026-05-26 06:40:00', '2026-05-26 07:15:00', '2026-05-26 07:35:00', 140.0, 'Mechanical Failure');

SELECT 
    truck_id,
    COUNT(log_id) AS total_trips,
    SUM(tons_carried) AS total_tons_moved,
    -- Calculate average loading time in minutes
    AVG((strftime('%s', load_end_time) - strftime('%s', load_start_time)) / 60.0) AS avg_load_time_minutes,
    -- Find delays
    SUM(CASE WHEN delay_reason != 'None' THEN 1 ELSE 0 END) AS total_delayed_trips
FROM haul_logs
GROUP BY truck_id;


DROP TABLE IF EXISTS haul_logs;
DROP TABLE IF EXISTS equipment;

CREATE TABLE equipment (
    asset_id TEXT PRIMARY KEY,
    asset_type TEXT,
    model TEXT
);

CREATE TABLE haul_logs (
    log_id INT PRIMARY KEY,
    truck_id TEXT,
    shovel_id TEXT,
    load_start_time TIMESTAMP,
    load_end_time TIMESTAMP,
    dump_time TIMESTAMP,
    tons_carried REAL,
    delay_reason TEXT
);

INSERT OR IGNORE INTO equipment VALUES ('TR01', 'Haul Truck', 'CAT 789');
INSERT OR IGNORE INTO equipment VALUES ('TR02', 'Haul Truck', 'CAT 789');
INSERT OR IGNORE INTO equipment VALUES ('SH01', 'Shovel', 'PC8000');

INSERT OR IGNORE INTO haul_logs VALUES (1, 'TR01', 'SH01', '2026-05-26 06:00:00', '2026-05-26 06:05:00', '2026-05-26 06:20:00', 190.5, 'None');
INSERT OR IGNORE INTO haul_logs VALUES (2, 'TR02', 'SH01', '2026-05-26 06:04:00', '2026-05-26 06:10:00', '2026-05-26 06:35:00', 185.2, 'Queue at Crusher');
INSERT OR IGNORE INTO haul_logs VALUES (3, 'TR01', 'SH01', '2026-05-26 06:25:00', '2026-05-26 06:30:00', '2026-05-26 06:48:00', 192.0, 'None');
INSERT OR IGNORE INTO haul_logs VALUES (4, 'TR02', 'SH01', '2026-05-26 06:40:00', '2026-05-26 07:15:00', '2026-05-26 07:35:00', 140.0, 'Mechanical Failure');

SELECT 
    truck_id,
    COUNT(log_id) AS total_trips,
    SUM(tons_carried) AS total_tons_moved,
    AVG((strftime('%s', load_end_time) - strftime('%s', load_start_time)) / 60.0) AS avg_load_time_minutes,
    SUM(CASE WHEN delay_reason != 'None' THEN 1 ELSE 0 END) AS total_delayed_trips
FROM haul_logs
GROUP BY truck_id;




