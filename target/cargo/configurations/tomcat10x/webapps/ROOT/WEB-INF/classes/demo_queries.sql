-- ============================================================
-- Student Marks Management System - Professor Demo Queries
-- ============================================================
-- Open MySQL Workbench → Connect as root (no password)
-- File → Run SQL Script → Select this file
-- Or copy-paste sections one at a time
-- ============================================================

USE student_marks;

-- ============================================================
-- SECTION 1: DATABASE OVERVIEW
-- ============================================================

-- 1.1 Show all tables
SHOW TABLES;

-- 1.2 Database statistics
SELECT
    TABLE_NAME AS `Table`,
    ENGINE AS `Engine`,
    TABLE_ROWS AS `Rows`,
    ROUND(DATA_LENGTH / 1024, 2) AS `Data (KB)`,
    ROUND(INDEX_LENGTH / 1024, 2) AS `Index (KB)`
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'student_marks'
ORDER BY TABLE_NAME;

-- 1.3 Server variables
SELECT VERSION() AS `MySQL Version`;
SHOW VARIABLES LIKE 'character_set_database';
SHOW VARIABLES LIKE 'default_storage_engine';
SHOW VARIABLES LIKE 'innodb_file_per_table';

-- ============================================================
-- SECTION 2: SCHEMA STRUCTURE (DDL)
-- ============================================================

-- 2.1 Show CREATE TABLE statements
SHOW CREATE TABLE users\G
SHOW CREATE TABLE students\G
SHOW CREATE TABLE teachers\G
SHOW CREATE TABLE courses\G
SHOW CREATE TABLE subjects\G
SHOW CREATE TABLE marks\G
SHOW CREATE TABLE feedback\G

-- ============================================================
-- SECTION 3: FOREIGN KEY RELATIONSHIPS
-- ============================================================

-- 3.1 All foreign key constraints
SELECT
    CONSTRAINT_NAME AS `Constraint`,
    TABLE_NAME AS `From Table`,
    COLUMN_NAME AS `From Column`,
    REFERENCED_TABLE_NAME AS `To Table`,
    REFERENCED_COLUMN_NAME AS `To Column`
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'student_marks'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;

-- 3.2 ON DELETE behavior explanation
SELECT
    CONCAT(tc.TABLE_NAME, '.', kcu.COLUMN_NAME) AS `Foreign Key`,
    CONCAT(rc.REFERENCED_TABLE_NAME, '.', rc.REFERENCED_COLUMN_NAME) AS `References`,
    rc.DELETE_RULE AS `ON DELETE`,
    rc.UPDATE_RULE AS `ON UPDATE`
FROM information_schema.REFERENTIAL_CONSTRAINTS rc
JOIN information_schema.TABLE_CONSTRAINTS tc
    ON rc.CONSTRAINT_NAME = tc.CONSTRAINT_NAME
    AND rc.CONSTRAINT_SCHEMA = tc.CONSTRAINT_SCHEMA
JOIN information_schema.KEY_COLUMN_USAGE kcu
    ON rc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
    AND rc.CONSTRAINT_SCHEMA = kcu.CONSTRAINT_SCHEMA
    AND kcu.ORDINAL_POSITION = (
        SELECT MIN(kcu2.ORDINAL_POSITION)
        FROM information_schema.KEY_COLUMN_USAGE kcu2
        WHERE kcu2.CONSTRAINT_NAME = rc.CONSTRAINT_NAME
        AND kcu2.CONSTRAINT_SCHEMA = rc.CONSTRAINT_SCHEMA
    )
WHERE rc.CONSTRAINT_SCHEMA = 'student_marks'
ORDER BY tc.TABLE_NAME;

-- ============================================================
-- SECTION 4: ALL INDEXES
-- ============================================================

SELECT
    TABLE_NAME AS `Table`,
    INDEX_NAME AS `Index`,
    COLUMN_NAME AS `Column`,
    CASE WHEN NON_UNIQUE = 0 THEN 'UNIQUE' ELSE 'NON-UNIQUE' END AS `Type`,
    INDEX_TYPE AS `Algorithm`
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'student_marks'
ORDER BY TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;

-- ============================================================
-- SECTION 5: VIEW ALL DATA
-- ============================================================

-- 5.1 All users
SELECT * FROM users;

-- 5.2 All students
SELECT * FROM students;

-- 5.3 All teachers
SELECT * FROM teachers;

-- 5.4 All courses
SELECT * FROM courses;

-- 5.5 All subjects
SELECT * FROM subjects;

-- 5.6 All marks (first 20)
SELECT * FROM marks LIMIT 20;

-- 5.7 All feedback
SELECT * FROM feedback;

-- ============================================================
-- SECTION 6: JOINED QUERIES (Most Impressive)
-- ============================================================

-- 6.1 Students with their login credentials
SELECT
    s.student_id,
    s.enrollment_no,
    s.name,
    s.email,
    s.phone,
    u.username,
    u.role
FROM students s
JOIN users u ON s.user_id = u.user_id
ORDER BY s.student_id;

-- 6.2 Teachers with their departments
SELECT
    t.teacher_id,
    t.name,
    t.department,
    u.username
FROM teachers t
JOIN users u ON t.user_id = u.user_id
ORDER BY t.teacher_id;

-- 6.3 Courses with assigned teachers
SELECT
    c.course_name,
    c.description,
    t.name AS teacher_name,
    t.department
FROM courses c
JOIN teachers t ON c.teacher_id = t.teacher_id
ORDER BY c.course_name;

-- 6.4 Subjects grouped by course
SELECT
    c.course_name,
    sub.subject_name,
    sub.credits
FROM subjects sub
JOIN courses c ON sub.course_id = c.course_id
ORDER BY c.course_name, sub.subject_name;

-- 6.5 Complete marks report with student names, subjects, and courses
SELECT
    s.name AS student_name,
    sub.subject_name,
    c.course_name,
    m.exam_type,
    m.marks_obtained,
    m.max_marks,
    m.exam_date
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id
JOIN courses c ON sub.course_id = c.course_id
ORDER BY s.name, sub.subject_name, m.exam_type
LIMIT 30;

-- ============================================================
-- SECTION 7: AGGREGATE / ANALYTICAL QUERIES
-- ============================================================

-- 7.1 Average marks per student
SELECT
    s.name AS student_name,
    COUNT(m.mark_id) AS total_exams,
    ROUND(AVG(m.marks_obtained), 2) AS average_marks,
    MIN(m.marks_obtained) AS lowest_score,
    MAX(m.marks_obtained) AS highest_score
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_id, s.name
ORDER BY average_marks DESC;

-- 7.2 Average marks per subject
SELECT
    sub.subject_name,
    c.course_name,
    COUNT(m.mark_id) AS total_exams,
    ROUND(AVG(m.marks_obtained), 2) AS average_marks
FROM marks m
JOIN subjects sub ON m.subject_id = sub.subject_id
JOIN courses c ON sub.course_id = c.course_id
GROUP BY sub.subject_id, sub.subject_name, c.course_name
ORDER BY average_marks DESC;

-- 7.3 Pass/Fail count per student (passing = 40)
SELECT
    s.name AS student_name,
    SUM(CASE WHEN m.marks_obtained >= 40 THEN 1 ELSE 0 END) AS passed,
    SUM(CASE WHEN m.marks_obtained < 40 THEN 1 ELSE 0 END) AS failed,
    CONCAT(ROUND(SUM(CASE WHEN m.marks_obtained >= 40 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1), '%') AS pass_rate
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_id, s.name;

-- 7.4 Grade distribution (A/B/C/D/F)
SELECT
    s.name AS student_name,
    SUM(CASE WHEN m.marks_obtained >= 90 THEN 1 ELSE 0 END) AS `A (90+)`,
    SUM(CASE WHEN m.marks_obtained >= 75 AND m.marks_obtained < 90 THEN 1 ELSE 0 END) AS `B (75-89)`,
    SUM(CASE WHEN m.marks_obtained >= 60 AND m.marks_obtained < 75 THEN 1 ELSE 0 END) AS `C (60-74)`,
    SUM(CASE WHEN m.marks_obtained >= 40 AND m.marks_obtained < 60 THEN 1 ELSE 0 END) AS `D (40-59)`,
    SUM(CASE WHEN m.marks_obtained < 40 THEN 1 ELSE 0 END) AS `F (<40)`
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_id, s.name;

-- 7.5 Top 5 highest scores
SELECT
    s.name AS student_name,
    sub.subject_name,
    m.marks_obtained,
    m.exam_type
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id
ORDER BY m.marks_obtained DESC
LIMIT 5;

-- 7.6 Exam type performance comparison
SELECT
    m.exam_type,
    COUNT(*) AS total_marks,
    ROUND(AVG(m.marks_obtained), 2) AS avg_marks,
    MIN(m.marks_obtained) AS min_marks,
    MAX(m.marks_obtained) AS max_marks
FROM marks m
GROUP BY m.exam_type
ORDER BY avg_marks DESC;

-- ============================================================
-- SECTION 8: FEEDBACK ANALYSIS
-- ============================================================

-- 8.1 All feedback with sender/receiver names
SELECT
    f.feedback_id,
    CONCAT(fu.name, ' (', fu.role, ')') AS `From`,
    CONCAT(tu.name, ' (', tu.role, ')') AS `To`,
    f.feedback_type AS `Type`,
    f.subject,
    f.rating,
    f.category,
    f.feedback_date
FROM feedback f
JOIN users fu ON f.from_user_id = fu.user_id
JOIN users tu ON f.to_user_id = tu.user_id
ORDER BY f.rating DESC;

-- 8.2 Average rating given by each user
SELECT
    u.name,
    u.role,
    COUNT(f.feedback_id) AS feedbacks_given,
    ROUND(AVG(f.rating), 2) AS avg_rating_given
FROM feedback f
JOIN users u ON f.from_user_id = u.user_id
GROUP BY u.user_id, u.name, u.role;

-- 8.3 Average rating received by each user
SELECT
    u.name,
    u.role,
    COUNT(f.feedback_id) AS feedbacks_received,
    ROUND(AVG(f.rating), 2) AS avg_rating_received
FROM feedback f
JOIN users u ON f.to_user_id = u.user_id
GROUP BY u.user_id, u.name, u.role;

-- 8.4 Feedback by category
SELECT
    category,
    COUNT(*) AS count,
    ROUND(AVG(rating), 2) AS avg_rating
FROM feedback
GROUP BY category
ORDER BY count DESC;

-- ============================================================
-- SECTION 9: CASCADE DELETE DEMO
-- ============================================================

-- 9.1 Show marks count before delete
SELECT COUNT(*) AS marks_before_delete
FROM marks
WHERE student_id = 3;

-- 9.2 Delete student 3 (James Brown) — CASCADE removes marks
-- DELETE FROM students WHERE student_id = 3;

-- 9.3 Show marks count after delete (would be 0)
-- SELECT COUNT(*) AS marks_after_delete
-- FROM marks
-- WHERE student_id = 3;

-- 9.4 Restore student (run after demo)
-- INSERT INTO users (username, password, role, name)
-- VALUES ('student3', '$2a$12$Ftm0u2FWO9nFZxQz.jgvleeo6zaOY/ftYV6e69i7S/y5u6h3s6r7C', 'STUDENT', 'James Brown');

-- INSERT INTO students (user_id, enrollment_no, name, email, phone, enrollment_date)
-- VALUES (LAST_INSERT_ID(), 'EN2024003', 'James Brown', 'james@email.com', '1234567892', '2024-01-16');

-- ============================================================
-- SECTION 10: EER DIAGRAM (MySQL Workbench GUI)
-- ============================================================
-- These steps must be done manually in MySQL Workbench:
--
-- 1. Menu: Database → Reverse Engineer...
-- 2. Connection: Select "Student Marks DB" → Next
-- 3. Password: (blank) → Next
-- 4. Schema: Select "student_marks" → Next
-- 5. Retrieve objects → Next → Execute → Finish
-- 6. EER Diagram opens with all 7 tables and relationships
-- 7. Drag tables to arrange layout
-- 8. Export: Right-click → Export as PNG/SVG/PDF
-- ============================================================
