
-- BEFORE creating the index
EXPLAIN
SELECT *
FROM documents
WHERE status = 'published';

-- Create an index on the status column
CREATE INDEX idx_documents_status
ON documents(status);

-- AFTER creating the index
EXPLAIN
SELECT *
FROM documents
WHERE status = 'published';
