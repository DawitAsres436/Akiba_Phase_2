
# Knowledge Base / Support Docs API

## Project Overview

This project is a Knowledge Base database developed using PostgreSQL and Python.

It stores users, documents, categories, and tags. It demonstrates relational database design, raw SQL queries, indexing, and Python database connectivity.

## Technologies Used

- Python
- PostgreSQL
- SQL
- psycopg2
- python-dotenv
- Git and GitHub

## Project Structure

```text
week-1-knowledge-base/
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
├── docs/
│   ├── knowledge_base_erd.drawio
│   └── knowledge_base_erd.pdf
├── scripts/
│   └── connect_db.py
├── .env
├── .env.example
├── requirements.txt
└── README.md
```

## Database Design

The database contains five tables:

1. **users:** Stores user information.
2. **categories:** Stores document categories.
3. **documents:** Stores knowledge base documents.
4. **tags:** Stores document tags.
5. **document_tags:** Connects documents and tags through a many-to-many relationship.

### Relationships

- One user can create many documents.
- One category can contain many documents.
- One document can have many tags.
- One tag can belong to many documents.

The database uses primary keys, foreign keys, unique constraints, NOT NULL constraints, and CHECK constraints.

The design separates users, categories, documents, and tags into related tables to reduce unnecessary duplication and support normalization.

The Entity Relationship Diagram (ERD) is available in the `docs` folder.

## Database Setup

### 1. Create the PostgreSQL database

```sql
CREATE DATABASE knowledge_base_db;
```

### 2. Configure environment variables

Create a `.env` file using `.env.example` as a guide.

```env
DB_NAME=knowledge_base_db
DB_USER=kb_user
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432
```

Never upload your actual `.env` file or database password to GitHub.

### 3. Install Python dependencies

```bash
pip install -r requirements.txt
```

### 4. Create database tables

```bash
psql -h localhost -U kb_user -d knowledge_base_db -f database/schema.sql
```

### 5. Insert sample data

```bash
psql -h localhost -U kb_user -d knowledge_base_db -f database/seed.sql
```

### 6. Run analytical queries

```bash
psql -h localhost -U kb_user -d knowledge_base_db -f database/queries.sql
```

### 7. Create database indexes

```bash
psql -h localhost -U kb_user -d knowledge_base_db -f database/indexes.sql
```

## Analytical Queries

The project includes five analytical queries:

1. Count documents created by each user.
2. Count documents in each category.
3. Find the most popular tags.
4. Find users who created more than three documents using GROUP BY and HAVING.
5. Display documents with their categories and tags using JOIN operations.

## Indexing and Performance Analysis

An index was created on the `user_id` column of the `documents` table.

```sql
CREATE INDEX idx_documents_user_id
ON documents(user_id);
```

The query was tested before and after creating the index using EXPLAIN ANALYZE.

Before the index, execution time was 0.130 ms. After creating the index, the observed execution time was 0.073 ms.

PostgreSQL used a Sequential Scan in both tests because the documents table contains only 20 records. For a small table, a sequential scan can be more efficient than using an index. The observed timing difference does not establish that the index caused the improvement.

## Python Database Connection

The Python script is located at:

```text
scripts/connect_db.py
```

It uses psycopg2 to connect to PostgreSQL and python-dotenv to read database settings from `.env`.

Run the script:

```bash
python scripts/connect_db.py
```

The script connects to the database, retrieves document records, displays their IDs and titles, handles database errors, and closes the connection.

## Sample Data

The database contains:

- 5 users
- 5 categories
- 10 tags
- 20 documents
- 33 document-tag relationships

## Author

Phase 2 Week 1 Database Project.
