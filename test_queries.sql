USE bjj_gym;

-- 1) Members currently at Blue belt
SELECT member_id, first_name, last_name
FROM members
WHERE belt_level = 'Blue'
ORDER BY last_name, first_name;

-- 2) All time Revenue by payment method
SELECT
    payment_method,
    ROUND(SUM(amount), 2) AS total_revenue
FROM payments
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 3) Revenue by payment method for May
SELECT                                                                                                                                                                                                  
      payment_method,                                                                                                                                                                                     
      ROUND(SUM(amount), 2) AS projected_may_revenue                                                                                                                                                      
  FROM payments p                                                                                                                                                                                         
  JOIN members m ON m.member_id = p.member_id                                                                                                                                                             
  WHERE p.recurring_payment = TRUE                                                                                                                                                                        
    AND m.sign_up_date < '2025-06-01'                                                                                                                                                                     
  GROUP BY payment_method                                                                                                                                                                                 
  ORDER BY projected_may_revenue DESC;
  
-- 4) Members with non-recurring payments
SELECT
    m.member_id,
    m.first_name,
    m.last_name,
    p.amount,
    p.payment_date
FROM members m
JOIN payments p ON p.member_id = m.member_id
WHERE p.recurring_payment = FALSE
ORDER BY p.payment_date DESC;

-- 5) Classes taught per trainer per week
SELECT
    t.trainer_id,
    CONCAT(t.first_name, ' ', t.last_name) AS trainer_name,
    COUNT(c.class_id) AS classes_assigned
FROM trainers t
LEFT JOIN classes c ON c.trainer_id = t.trainer_id
GROUP BY t.trainer_id, trainer_name
ORDER BY classes_assigned DESC, trainer_name;

-- 6) Attendance by class type for the month of May
SELECT
    c.class_type,
    COUNT(a.attendance_id) AS attendance_count
FROM attendance a
JOIN classes c ON c.class_id = a.class_id
GROUP BY c.class_type
ORDER BY attendance_count DESC;

-- 7) Most active members by attendance count for May
SELECT
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    COUNT(a.attendance_id) AS sessions_attended
FROM members m
LEFT JOIN attendance a ON a.member_id = m.member_id
GROUP BY m.member_id, member_name
ORDER BY sessions_attended DESC, member_name
LIMIT 10;

-- 8) Average member age
SELECT
    ROUND(AVG(TIMESTAMPDIFF(YEAR, birth_date, CURDATE())), 1) AS average_member_age
FROM members;

-- 9) Membership tenure 
SELECT
    CASE
        WHEN sign_up_date < '2018-01-01' THEN 'Veteran'
        WHEN sign_up_date BETWEEN '2018-01-01' AND '2022-12-31' THEN 'Established'
        ELSE 'Newer'
    END AS tenure_group,
    COUNT(*) AS member_count
FROM members
GROUP BY tenure_group
ORDER BY member_count DESC;

-- 10) Average attendance per scheduled class
SELECT
    c.class_id,
    c.class_day,
    c.class_time,
    c.class_type,
    COUNT(a.attendance_id) AS total_attendance_rows,
    ROUND(COUNT(a.attendance_id) / NULLIF(COUNT(DISTINCT a.attendance_date), 0), 2) AS avg_attendance_per_session
FROM classes c
LEFT JOIN attendance a ON a.class_id = c.class_id
GROUP BY c.class_id, c.class_day, c.class_time, c.class_type
ORDER BY avg_attendance_per_session DESC;

-- 11) Each row = one class slot. Shows total students in May, how many times the certain class ran, and average students per class
SELECT
    c.class_id,
    c.class_type,
    COUNT(a.attendance_id) AS total_checkins,
    COUNT(DISTINCT a.attendance_date) AS sessions_logged,
    ROUND(COUNT(a.attendance_id) / NULLIF(COUNT(DISTINCT a.attendance_date), 0), 2) AS avg_checkins_per_session
FROM classes c
LEFT JOIN attendance a ON a.class_id = c.class_id
GROUP BY c.class_id, c.class_type
ORDER BY avg_checkins_per_session DESC;

-- 12) Belt breakdown + age ranges per belt level
SELECT
    belt_level,
    COUNT(*) AS member_count,
    MIN(TIMESTAMPDIFF(YEAR, birth_date, CURDATE())) AS min_age,
    MAX(TIMESTAMPDIFF(YEAR, birth_date, CURDATE())) AS max_age
FROM members
GROUP BY belt_level
ORDER BY FIELD(belt_level, 'White', 'Gray', 'Yellow', 'Orange', 'Green', 'Blue', 'Purple', 'Brown', 'Black');
