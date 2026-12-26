
-- ==========================================
-- KNOWLEDGE BASE DATABASE
-- Analytical Queries
-- ==========================================

-- 1. Count documents created by each user
SELECT
    u.full_name,
    COUNT(d.document_id) AS total_documents
FROM users u
LEFT JOIN documents d
    ON u.user_id = d.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_documents DESC;


-- 2. Count documents in each category
SELECT
    c.category_name,
    COUNT(d.document_id) AS total_documents
FROM categories c
LEFT JOIN documents d
    ON c.category_id = d.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_documents DESC;


-- 3. Find the most popular tags
SELECT
    t.tag_name,
    COUNT(dt.document_id) AS total_documents
FROM tags t
LEFT JOIN document_tags dt
    ON t.tag_id = dt.tag_id
GROUP BY t.tag_id, t.tag_name
ORDER BY total_documents DESC;


-- 4. Find users who created more than 3 documents
SELECT
    u.full_name,
    COUNT(d.document_id) AS total_documents
FROM users u
JOIN documents d
    ON u.user_id = d.user_id
GROUP BY u.user_id, u.full_name
HAVING COUNT(d.document_id) > 3;


-- 5. Display documents with their categories and tags
SELECT
    d.title,
    c.category_name,
    t.tag_name
FROM documents d
JOIN categories c
    ON d.category_id = c.category_id
JOIN document_tags dt
    ON d.document_id = dt.document_id
JOIN tags t
    ON dt.tag_id = t.tag_id
ORDER BY d.title;
