CREATE TABLE students (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE grades (
    id INT,
    student_id INT,
    grade INT
);

INSERT INTO students VALUES
(1,'Ali'), (2,'Vali'), (3,'Sami');

INSERT INTO grades VALUES
(1,1,80),(2,1,70),
(3,2,90),(4,2,85),
(5,3,60);

SELECT s.name, AVG(g.grade) AS avg_grade
FROM students s
INNER JOIN grades g ON s.id = g.student_id
GROUP BY s.name
HAVING AVG(g.grade) > 75;
