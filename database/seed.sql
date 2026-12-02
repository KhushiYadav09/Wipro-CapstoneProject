-- CampusWorkshop Hub - sample data (MySQL 8)
-- Run schema.sql first. Safe to run more than once: it only inserts when the workshops table is empty.
-- (The Workshop Service adds the same five workshops by itself on first start, so this file is optional.)
--
-- The default admin account (admin@campus.com / admin123) is NOT inserted here, because passwords are stored
-- as BCrypt hashes. The Auth Service creates the admin automatically the first time it starts.

USE skillconnect_workshop;

INSERT INTO workshops (title, category, description, duration, trainer, fee, seats)
SELECT * FROM (
    SELECT 'Full Stack with React' AS title, 'Web Development' AS category,
           'Hands-on workshop on building a React frontend that talks to REST APIs.' AS description,
           '2 days' AS duration, 'Prof. Sharma' AS trainer, 299.00 AS fee, 40 AS seats
    UNION ALL
    SELECT 'Spring Boot Microservices Basics', 'Backend',
           'Build two small Spring Boot services and connect them with REST calls.',
           '3 days', 'Dr. Verma', 499.00, 30
    UNION ALL
    SELECT 'Resume and Interview Skills', 'Career',
           'Write a strong resume and practice technical and HR interview rounds.',
           '1 day', 'Ms. Iyer', 0.00, 60
    UNION ALL
    SELECT 'SQL for Beginners', 'Database',
           'Learn queries, joins and basic design with MySQL.',
           '1 day', 'Mr. Khan', 149.00, 50
    UNION ALL
    SELECT 'Intro to Machine Learning', 'AI',
           'A gentle introduction to ML concepts with small Python examples.',
           '2 days', 'Dr. Rao', 399.00, 25
) AS sample
WHERE NOT EXISTS (SELECT 1 FROM workshops);
