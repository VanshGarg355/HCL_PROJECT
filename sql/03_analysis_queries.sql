-- 1. Overall KPIs
SELECT COUNT(*) AS total_students,
       ROUND(AVG((subject_1 + subject_2 + subject_3)/3),2) AS avg_marks
FROM marks;
-- 2. Department-wise average performance
SELECT s.department,
       COUNT(*) AS student_count,
       ROUND(AVG((m.subject_1 + m.subject_2 + m.subject_3)/3),2) AS avg_marks
FROM students s JOIN marks m ON m.student_id = s.student_id
GROUP BY s.department
ORDER BY avg_marks DESC;
-- 3. Students below 75% attendance
SELECT s.student_id, s.student_name, s.department, a.attendance_percentage
FROM students s JOIN attendance a ON a.student_id = s.student_id
WHERE a.attendance_percentage < 75
ORDER BY a.attendance_percentage;
-- 4. Pass percentage (average marks >= 40)
SELECT ROUND(100 * SUM(CASE WHEN avg_marks >= 40 THEN 1 ELSE 0 END) / COUNT(*),2)
       AS pass_percentage
FROM (
    SELECT student_id, (subject_1 + subject_2 + subject_3)/3 AS avg_marks
    FROM marks
);
-- 5. Top 10 students
SELECT *
FROM (
    SELECT s.student_id, s.student_name,
           ROUND((m.subject_1 + m.subject_2 + m.subject_3)/3,2) AS average_marks,
           DENSE_RANK() OVER (
             ORDER BY (m.subject_1 + m.subject_2 + m.subject_3)/3 DESC
           ) AS performance_rank
    FROM students s JOIN marks m ON m.student_id = s.student_id
)
WHERE performance_rank <= 10
ORDER BY performance_rank, student_id;
