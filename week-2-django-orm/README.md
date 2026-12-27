# Week 2: Django Core & Models / ORM

## 1. Project Overview

This project is a Knowledge Base / Support Docs API developed using Django and PostgreSQL.

The project demonstrates Django project setup, database configuration, model creation, migrations, Django Admin, sample data generation, ORM queries, query optimization, and database query inspection.

## 2. Technologies Used

- Python 3.14
- Django 6.1.4
- PostgreSQL
- psycopg
- python-dotenv
- Django Debug Toolbar

## 3. Project Structure

```text
week-2-django-orm/
├── config/
│   ├── settings.py
│   ├── urls.py
│   ├── asgi.py
│   └── wsgi.py
├── documents/
│   ├── management/
│   │   └── commands/
│   │       └── seed_data.py
│   ├── migrations/
│   │   └── 0001_initial.py
│   ├── practice/
│   │   ├── orm_practice.py
│   │   └── query_optimization.py
│   ├── admin.py
│   ├── models.py
│   ├── views.py
│   └── tests.py
├── docs/
│   └── screenshots/
├── static/
├── templates/
├── .env
├── .gitignore
├── manage.py
└── requirements.txt
```

## 4. Database Configuration

The project uses PostgreSQL.

Database name: `knowledge_base_week2_db`

The database connection is configured using environment variables stored in a `.env` file.

Example:

```env
DB_NAME=knowledge_base_week2_db
DB_USER=kb_user
DB_PASSWORD=your_database_password
DB_HOST=localhost
DB_PORT=5432
```

The `.env` file is excluded from Git to protect database credentials.

## 5. Models and Relationships

Three main models were created:

**Category**
- name
- description
- created_at

**Tag**
- name

**Document**
- title
- slug
- body
- author
- category
- tags
- is_published
- views
- created_at
- updated_at

Relationships:

- One author can have multiple documents.
- One category can contain multiple documents.
- One document can have multiple tags.
- One tag can belong to multiple documents.

The author relationship uses Django's `AUTH_USER_MODEL`.

## 6. Database Migrations

The following commands were used:

```bash
python manage.py makemigrations
python manage.py sqlmigrate documents 0001
python manage.py migrate
python manage.py showmigrations
```

The migrations created the required PostgreSQL tables for the application.

## 7. Django Admin

The Category, Tag, and Document models were registered in Django Admin.

The Document admin configuration includes:

- List display
- Search fields
- List filters
- Ordering
- Automatically populated slug field

A superuser was created to access the Django Admin dashboard.

## 8. Sample Data Generation

A custom Django management command was created:

```bash
python manage.py seed_data
```

The command generated:

- 5 categories
- 10 tags
- 5 authors
- 1,000 documents

Documents were assigned different authors, categories, tags, publication statuses, and view counts.

## 9. ORM Practice

The ORM practice file is:

`documents/practice/orm_practice.py`

The exercises cover:

- Retrieving all documents
- Filtering published and unpublished documents
- Searching titles using `icontains`
- Retrieving the latest 10 documents
- Filtering documents by views
- Filtering by category
- Finding documents with zero views
- Counting published documents
- Using `Q` objects for complex searches
- Using `F` expressions to update views
- Using aggregate functions
- Using annotate and Count for category statistics

Run the exercises using:

```bash
python manage.py shell < documents/practice/orm_practice.py
```

Note: The F expression increases the view count of every document by one each time the script runs.

## 10. Query Optimization

The query optimization exercises are in:

`documents/practice/query_optimization.py`

The experiment compares:

- Queries without optimization
- `select_related()`
- `prefetch_related()`
- Combined query optimization

The experiment uses 100 documents.

Observed query counts:

- Without optimization: 201 queries
- With `select_related()`: 1 query
- With `prefetch_related()`: 2 queries
- Combined optimization: 2 queries

`select_related()` retrieves ForeignKey-related objects using SQL JOINs.

`prefetch_related()` retrieves ManyToMany-related objects using separate queries and joins the results in Python.

These techniques help reduce unnecessary database queries and address the N+1 query problem.

Run the experiment using:

```bash
python manage.py shell < documents/practice/query_optimization.py
```

## 11. Django Debug Toolbar

Django Debug Toolbar was installed and configured to inspect database queries and request information.

The SQL panel was used to inspect queries executed when accessing the Django Admin dashboard.

The inspection showed:

- 3 SQL queries
- Total execution time: 7.08 ms

The toolbar helps developers inspect SQL queries, execution time, templates, static files, and other request information.

Screenshots are stored in:

`docs/screenshots/`

## 12. How to Run the Project

### Step 1: Clone the repository

```bash
git clone https://github.com/DawitAsres436/Akiba_Phase_2.git
cd Akiba_Phase_2/week-2-django-orm
```

### Step 2: Create and activate a virtual environment

```bash
python -m venv .venv
source .venv/bin/activate
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure environment variables

Create a `.env` file and provide your PostgreSQL database credentials.

Create the PostgreSQL database before running migrations.

### Step 5: Apply migrations

```bash
python manage.py migrate
```

### Step 6: Generate sample data

```bash
python manage.py seed_data
```

### Step 7: Create a superuser

```bash
python manage.py createsuperuser
```

### Step 8: Start the development server

```bash
python manage.py runserver
```

Open the application:

http://127.0.0.1:8000/admin/

## 13. Conclusion

This project demonstrates the use of Django models, PostgreSQL, database migrations, Django Admin, ORM operations, and query optimization.

It also demonstrates how Django Debug Toolbar can be used to inspect SQL queries and understand database activity.
