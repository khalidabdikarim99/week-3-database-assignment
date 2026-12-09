-- Select the existing sales database
USE sales;

-- Question 1: Create the student table
CREATE TABLE IF NOT EXISTS student (
    id INT PRIMARY KEY,
    fullName VARCHAR(100),
    age INT
);

-- Question 2 and 3: Insert and update records within a transaction
START TRANSACTION;

-- Insert at least 3 student records
INSERT INTO student (id, fullName, age)
VALUES
    (1, 'Ali Hassan', 19),
    (2, 'Ahmed Mohamed', 21),
    (3, 'Fatima Abdi', 20);

-- Update the age of the student with ID 2
UPDATE student
SET age = 20
WHERE id = 2;

-- Save all changes permanently
COMMIT;

-- Question 4: Aggregate function (COUNT)
SELECT COUNT(*) AS total_students
FROM student;

-- Display all student records
SELECT * FROM student;
