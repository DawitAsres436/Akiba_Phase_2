
-- ==========================================
-- KNOWLEDGE BASE DATABASE
-- Database Schema
-- ==========================================

-- 1. USERS TABLE
CREATE TABLE users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_users PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email)
);


-- 2. CATEGORIES TABLE
CREATE TABLE categories (
    category_id BIGINT GENERATED ALWAYS AS IDENTITY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uq_categories_name UNIQUE (category_name)
);


-- 3. DOCUMENTS TABLE
CREATE TABLE documents (
    document_id BIGINT GENERATED ALWAYS AS IDENTITY,
    user_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_documents PRIMARY KEY (document_id),

    CONSTRAINT fk_documents_users
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_documents_categories
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id),

    CONSTRAINT chk_documents_title
        CHECK (LENGTH(TRIM(title)) > 0)
);


-- 4. TAGS TABLE
CREATE TABLE tags (
    tag_id BIGINT GENERATED ALWAYS AS IDENTITY,
    tag_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_tags PRIMARY KEY (tag_id),
    CONSTRAINT uq_tags_name UNIQUE (tag_name)
);


-- 5. DOCUMENT_TAGS TABLE
CREATE TABLE document_tags (
    document_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,

    CONSTRAINT pk_document_tags
        PRIMARY KEY (document_id, tag_id),

    CONSTRAINT fk_document_tags_documents
        FOREIGN KEY (document_id)
        REFERENCES documents(document_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_document_tags_tags
        FOREIGN KEY (tag_id)
        REFERENCES tags(tag_id)
        ON DELETE CASCADE
);
