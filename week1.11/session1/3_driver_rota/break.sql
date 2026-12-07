UPDATE driver_rota
SET mgr_phone = '011 289 271'
WHERE driver_name = 'Priya Shah'
AND shift_date = '%01';

CREATE TABLE driver_rota (
    driver_id      INTEGER NOT NULL,
    driver_name    TEXT,
    driver_phone   TEXT,
    PRIMARY KEY (driver_id)
);

CREATE TABLE shifts (
    shift_date     TEXT NOT NULL,
    driver_id      INTEGER NOT NULL,
    zone           TEXT,
    zone_manager   TEXT,
    mgr_phone      TEXT,
    zones_covered  TEXT,
    PRIMARY KEY (shift_date),
    FOREIGN KEY (driver_id)
);

CREATE TABLE vehicles (
    driver_id      INTEGER NOT NULL,
    vehicle_reg    TEXT,
    vehicle_type   TEXT,
    PRIMARY KEY (vehicle_reg),
    FOREIGN KEY (driver_id)
)