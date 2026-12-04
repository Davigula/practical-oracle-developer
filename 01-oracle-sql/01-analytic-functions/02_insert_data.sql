INSERT ALL
    -- Section 82
    INTO demo_grade VALUES (101, 82, 'FI', 1, 98)
    INTO demo_grade VALUES (102, 82, 'FI', 1, 98)
    INTO demo_grade VALUES (103, 82, 'FI', 1, 95)
    INTO demo_grade VALUES (104, 82, 'FI', 1, 90)
    INTO demo_grade VALUES (105, 82, 'FI', 1, 90)
    INTO demo_grade VALUES (106, 82, 'FI', 1, 75)
    INTO demo_grade VALUES (107, 82, 'FI', 1, 65)
    INTO demo_grade VALUES (108, 82, 'FI', 1, 45)

    -- Section 91
    INTO demo_grade VALUES (109, 91, 'FI', 1, 95)
    INTO demo_grade VALUES (110, 91, 'FI', 1, 85)
    INTO demo_grade VALUES (111, 91, 'FI', 1, 85)
    INTO demo_grade VALUES (112, 91, 'FI', 1, 80)
    INTO demo_grade VALUES (113, 91, 'FI', 1, 70)
    INTO demo_grade VALUES (114, 91, 'FI', 1, 65)
    INTO demo_grade VALUES (115, 91, 'FI', 1, 55)
    INTO demo_grade VALUES (116, 91, 'FI', 1, 40)

    -- Section 105
    INTO demo_grade VALUES (117, 105, 'FI', 1, 90)
    INTO demo_grade VALUES (118, 105, 'FI', 1, 85)
    INTO demo_grade VALUES (119, 105, 'FI', 1, 75)
    INTO demo_grade VALUES (120, 105, 'FI', 1, 75)
    INTO demo_grade VALUES (121, 105, 'FI', 1, 65)
    INTO demo_grade VALUES (122, 105, 'FI', 1, 60)
    INTO demo_grade VALUES (123, 105, 'FI', 1, 50)
    INTO demo_grade VALUES (124, 105, 'FI', 1, 35)
SELECT 1 FROM dual;

COMMIT;

SELECT COUNT(*) FROM demo_grade;
