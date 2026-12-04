-- Practical Oracle Developer
-- Article 001: Oracle Analytic Functions

CREATE TABLE demo_grade (
    student_id            NUMBER(8) NOT NULL,
    section_id            NUMBER(8) NOT NULL,
    grade_type_code       CHAR(2)   NOT NULL,
    grade_code_occurrence NUMBER(3) DEFAULT 1 NOT NULL,
    numeric_grade         NUMBER(3) NOT NULL,

    CONSTRAINT pk_demo_grade PRIMARY KEY (
        student_id,
        section_id,
        grade_type_code,
        grade_code_occurrence
    ),

    CONSTRAINT chk_demo_grade
        CHECK (numeric_grade BETWEEN 0 AND 100)
);
