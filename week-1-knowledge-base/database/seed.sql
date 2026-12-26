
-- ==========================================
-- KNOWLEDGE BASE DATABASE
-- Sample Data
-- ==========================================

-- 1. INSERT 5 USERS
INSERT INTO users (full_name, email, password_hash)
VALUES
('Abebe Kebede', 'abebe@example.com', 'hash_001'),
('Mekdes Alemu', 'mekdes@example.com', 'hash_002'),
('Dawit Asres', 'dawit@example.com', 'hash_003'),
('Sara Tesfaye', 'sara@example.com', 'hash_004'),
('Yonas Bekele', 'yonas@example.com', 'hash_005');


-- 2. INSERT 5 CATEGORIES
INSERT INTO categories (category_name, description)
VALUES
('Programming', 'Programming tutorials and guides'),
('Database', 'Database design and management'),
('Networking', 'Computer networking documentation'),
('Security', 'Information security guides'),
('Software', 'Software installation and troubleshooting');


-- 3. INSERT 10 TAGS
INSERT INTO tags (tag_name)
VALUES
('Python'),
('SQL'),
('PostgreSQL'),
('Cybersecurity'),
('Linux'),
('Networking'),
('Beginner'),
('Tutorial'),
('Troubleshooting'),
('Backend');


-- 4. INSERT 20 DOCUMENTS
INSERT INTO documents (user_id, category_id, title, content)
VALUES
(1, 1, 'Python Basics', 'Introduction to Python programming.'),
(1, 1, 'Python Functions', 'Understanding functions in Python.'),
(1, 2, 'SQL Basics', 'Introduction to SQL commands.'),
(1, 2, 'Database Design', 'How to design relational databases.'),
(1, 3, 'Network Fundamentals', 'Basic networking concepts.'),

(2, 1, 'C# Introduction', 'Introduction to C# programming.'),
(2, 2, 'PostgreSQL Setup', 'Installing and configuring PostgreSQL.'),
(2, 3, 'IP Addressing', 'Understanding IP addresses.'),
(2, 4, 'Security Fundamentals', 'Basic information security concepts.'),

(3, 1, 'Backend Development', 'Introduction to backend development.'),
(3, 2, 'SQL Joins', 'Understanding SQL joins.'),
(3, 2, 'Database Normalization', 'Understanding database normalization.'),
(3, 4, 'Password Security', 'How password security works.'),
(3, 5, 'Linux Installation', 'Installing and configuring Linux.'),

(4, 1, 'Python Lists', 'Working with lists in Python.'),
(4, 3, 'Network Protocols', 'Introduction to network protocols.'),
(4, 4, 'Cybersecurity Basics', 'Introduction to cybersecurity.'),

(5, 2, 'SQL Aggregation', 'Using GROUP BY and aggregate functions.'),
(5, 5, 'Software Troubleshooting', 'Common software troubleshooting methods.'),
(5, 4, 'Linux Security', 'Basic Linux security practices.');


-- 5. CONNECT DOCUMENTS WITH TAGS
INSERT INTO document_tags (document_id, tag_id)
VALUES
(1, 1), (1, 7), (1, 8),
(2, 1), (2, 8),
(3, 2), (3, 7),
(4, 2), (4, 3),
(5, 6), (5, 8),
(6, 7), (6, 8),
(7, 3), (7, 5),
(8, 6),
(9, 4),
(10, 10), (10, 7),
(11, 2), (11, 8),
(12, 2),
(13, 4),
(14, 5), (14, 9),
(15, 1), (15, 7),
(16, 6),
(17, 4),
(18, 2),
(19, 9),
(20, 4), (20, 5);
