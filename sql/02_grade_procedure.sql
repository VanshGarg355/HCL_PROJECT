CREATE OR REPLACE PROCEDURE calculate_student_grade (
    p_student_id IN VARCHAR2,
    p_average OUT NUMBER,
    p_grade OUT VARCHAR2
) AS
BEGIN
    SELECT ROUND((subject_1 + subject_2 + subject_3) / 3, 2)
      INTO p_average
      FROM marks
     WHERE student_id = p_student_id;
    p_grade := CASE
        WHEN p_average >= 80 THEN 'A+'
        WHEN p_average >= 70 THEN 'A'
        WHEN p_average >= 60 THEN 'B'
        WHEN p_average >= 50 THEN 'C'
        WHEN p_average >= 40 THEN 'D'
        ELSE 'F'
    END;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_average := NULL;
        p_grade := 'NO DATA';
END;
/
-- Example execution (run in SQL Developer with DBMS Output enabled):
DECLARE
    v_average NUMBER;
    v_grade VARCHAR2(2);
BEGIN
    calculate_student_grade('STU001', v_average, v_grade);
    DBMS_OUTPUT.PUT_LINE('Average: ' || NVL(TO_CHAR(v_average), 'N/A'));
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
END;
/
