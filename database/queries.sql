
-- Query 1: Display documents with their authors and categories
SELECT
    d.title,
    u.full_name AS author,
    c.name AS category,
    d.status
FROM documents d
JOIN users u ON d.user_id = u.id
JOIN categories c ON d.category_id = c.id;


-- Query 2: Count documents in each category
SELECT
    c.name AS category,
    COUNT(d.id) AS total_documents
FROM categories c
LEFT JOIN documents d ON c.id = d.category_id
GROUP BY c.name
ORDER BY total_documents DESC;


-- Query 3: Find tags used by more than one document
SELECT
    t.name AS tag,
    COUNT(dt.document_id) AS usage_count
FROM tags t
JOIN document_tags dt ON t.id = dt.tag_id
GROUP BY t.name
HAVING COUNT(dt.document_id) > 1
ORDER BY usage_count DESC;


-- Query 4: Find users who have created more than 2 documents
SELECT
    u.full_name AS author,
    COUNT(d.id) AS total_documents
FROM users u
JOIN documents d ON u.id = d.user_id
GROUP BY u.id, u.full_name
HAVING COUNT(d.id) > 2
ORDER BY total_documents DESC;


-- Query 5: Count documents by publication status
SELECT
    status,
    COUNT(*) AS total_documents
FROM documents
GROUP BY status
ORDER BY total_documents DESC;
