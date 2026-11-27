-- Create staging table and import the CSV using SQL Developer > Import Data.
CREATE TABLE student_stage (student_id VARCHAR2(10), student_name VARCHAR2(100), department VARCHAR2(20), semester NUMBER(2), attendance_percentage NUMBER(5,2), subject_1_marks NUMBER(5,2), subject_2_marks NUMBER(5,2), subject_3_marks NUMBER(5,2));
-- After importing data/student_performance.csv into STUDENT_STAGE:
INSERT INTO students (student_id, student_name, department, semester) SELECT student_id, student_name, department, semester FROM student_stage;
INSERT INTO attendance (student_id, attendance_percentage) SELECT student_id, attendance_percentage FROM student_stage;
INSERT INTO marks (student_id, subject_1, subject_2, subject_3) SELECT student_id, subject_1_marks, subject_2_marks, subject_3_marks FROM student_stage;
COMMIT;
