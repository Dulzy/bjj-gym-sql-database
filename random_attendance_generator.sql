USE bjj_gym;

-- One-time attendance generator for May 2025.
-- Run this after Tables.sql and after running sample_data.sql.
-- If you rerun it, it will replace existing attendance rows.
TRUNCATE TABLE attendance;

-- Rules:
-- Morning classes (<12:00): 6-18 attendees
-- Afternoon classes (12:00-17:59): 10-35 attendees
-- Evening classes (>=18:00): 10-40 attendees
-- Kids classes (Kids Gi / Kids No Gi): 4-20 attendees
-- Open Mat / Open Mat Gi: 0-50 attendees
INSERT INTO attendance (member_id, class_id, attendance_date)
WITH RECURSIVE date_range AS (
    SELECT DATE('2025-05-01') AS attendance_date
    UNION ALL
    SELECT attendance_date + INTERVAL 1 DAY
    FROM date_range
    WHERE attendance_date < DATE('2025-05-31')
),
classes_by_date AS (
    SELECT
        c.class_id,
        c.class_time,
        c.class_type,
        d.attendance_date
    FROM date_range d
    JOIN classes c
      ON DAYNAME(d.attendance_date) = c.class_day
),
class_targets AS (
    SELECT
        class_id,
        attendance_date,
        class_time,
        class_type,
        CASE
            WHEN class_type IN ('Kids Gi', 'Kids No Gi') THEN FLOOR(RAND() * 17) + 4
            WHEN class_type IN ('Open Mat', 'Open Mat Gi') THEN FLOOR(RAND() * 51)
            WHEN class_time < '12:00:00' THEN FLOOR(RAND() * 13) + 6
            WHEN class_time < '18:00:00' THEN FLOOR(RAND() * 26) + 10
            ELSE FLOOR(RAND() * 31) + 10
        END AS target_size
    FROM classes_by_date
),
run_seed AS (
    SELECT FLOOR(RAND() * 1000000000) AS seed_val
),
candidate_pool AS (
    SELECT
        ct.class_id,
        ct.attendance_date,
        m.member_id,
        ct.target_size,
        CRC32(CONCAT(rs.seed_val, '-', ct.class_id, '-', ct.attendance_date, '-', m.member_id)) AS rand_key
    FROM class_targets ct
    CROSS JOIN run_seed rs
    CROSS JOIN members m
),
randomized AS (
    SELECT
        class_id,
        attendance_date,
        member_id,
        target_size,
        ROW_NUMBER() OVER (
            PARTITION BY class_id, attendance_date
            ORDER BY rand_key, member_id
        ) AS rn
    FROM candidate_pool
)
SELECT member_id, class_id, attendance_date
FROM randomized
WHERE rn <= target_size;
