-- ==================================================
-- Practical Oracle Developer
-- Article 001: Beyond GROUP BY
-- ==================================================


-- EXAMPLE 1: GROUP BY

SELECT section_id,
       COUNT(*) AS number_of_grades,
       ROUND(AVG(numeric_grade), 2) AS average_grade,
       MIN(numeric_grade) AS min_grade,
       MAX(numeric_grade) AS max_grade
FROM demo_grade
WHERE grade_type_code = 'FI'
GROUP BY section_id
ORDER BY section_id;


-- EXAMPLE 2: Common GROUP BY mistake
-- Expected error: ORA-00979
-- Uncomment to reproduce the error.

/*
SELECT section_id,
       student_id,
       numeric_grade,
       AVG(numeric_grade)
FROM demo_grade
WHERE grade_type_code = 'FI'
GROUP BY section_id;
*/


-- EXAMPLE 3: PARTITION BY

SELECT section_id,
       student_id,
       numeric_grade,
       ROUND(AVG(numeric_grade) OVER (
           PARTITION BY section_id
       ), 2) AS average_grade
FROM demo_grade
WHERE grade_type_code = 'FI'
ORDER BY section_id, student_id;


-- EXAMPLE 4: Analytic aggregation

SELECT section_id,
       student_id,
       numeric_grade,
       COUNT(*) OVER (
           PARTITION BY section_id
       ) AS number_of_grades,
       ROUND(AVG(numeric_grade) OVER (
           PARTITION BY section_id
       ), 2) AS average_grade,
       MIN(numeric_grade) OVER (
           PARTITION BY section_id
       ) AS min_grade,
       MAX(numeric_grade) OVER (
           PARTITION BY section_id
       ) AS max_grade
FROM demo_grade
WHERE grade_type_code = 'FI'
ORDER BY section_id, student_id;


-- EXAMPLE 5: Ranking functions

SELECT section_id,
       student_id,
       numeric_grade,
       RANK() OVER (
           PARTITION BY section_id
           ORDER BY numeric_grade DESC
       ) AS student_rank,
       DENSE_RANK() OVER (
           PARTITION BY section_id
           ORDER BY numeric_grade DESC
       ) AS student_dense_rank,
       ROW_NUMBER() OVER (
           PARTITION BY section_id
           ORDER BY numeric_grade DESC,
                    student_id,
                    grade_code_occurrence
       ) AS student_row_number
FROM demo_grade
WHERE grade_type_code = 'FI'
ORDER BY section_id, student_row_number;


-- EXAMPLE 6: NTILE

SELECT section_id,
       student_id,
       numeric_grade,
       NTILE(4) OVER (
           PARTITION BY section_id
           ORDER BY numeric_grade DESC,
                    student_id,
                    grade_code_occurrence
       ) AS quartile
FROM demo_grade
WHERE grade_type_code = 'FI'
ORDER BY section_id, quartile,
         numeric_grade DESC, student_id;
