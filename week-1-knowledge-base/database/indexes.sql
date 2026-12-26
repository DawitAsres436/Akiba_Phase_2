
-- ==========================================
-- KNOWLEDGE BASE DATABASE
-- Database Indexes
-- ==========================================

-- Index documents by user_id
CREATE INDEX idx_documents_user_id
ON documents(user_id);
