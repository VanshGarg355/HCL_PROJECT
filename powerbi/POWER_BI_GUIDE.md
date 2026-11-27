# Power BI Guide

1. Open Power BI Desktop → Get Data → Text/CSV → select `reports/cleaned_student_performance.csv` (or connect to the Oracle database) → Load.
2. Cards: Total students (Count of student_id), Average marks (Average of average_marks), Average attendance (Average of attendance_percentage), Pass % and students below 75% attendance.
3. Bar chart: department vs Average of average_marks.
4. Donut/column chart: grade distribution (grade vs Count of student_id).
5. Table: student_id, student_name, department, attendance_percentage, average_marks, grade, result.
6. Slicers: department, attendance_status, semester.
7. Validate the card values against `reports/summary.txt`.
