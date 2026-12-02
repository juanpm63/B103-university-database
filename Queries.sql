-- Active students ordered by last name
SELECT student_id, first_name, last_name, email, status
FROM students
WHERE status = 'Active'
ORDER BY last_name, first_name;

-- Enrollments joined
SELECT
    s.first_name,
    s.last_name,
    c.course_code,
    c.title AS course_title,
    d.department_name,
    i.full_name AS instructor_name,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN departments d ON c.department_id = d.department_id
JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY s.last_name, c.course_code;

-- Total enrollments and graded count per course
SELECT
    c.course_code,
    c.title,
    COUNT(e.student_id) AS total_enrolled,
    COUNT(e.grade) AS graded_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.title
ORDER BY c.course_code;