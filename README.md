# Knowledge Base / Support Docs API

## Project Overview

This project is a Knowledge Base system designed to organize and manage support documentation. It uses PostgreSQL as its relational database and Python to connect to and retrieve data from the database.

## Technologies Used

- PostgreSQL
- Python
- psycopg2-binary
- python-dotenv
- SQL

## Project Structure

```text
week-1-knowledge-base/
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
├── scripts/
│   └── connect_db.py
├── docs/
│   ├── erd.png
│   └── .env.example
├── .gitignore
├── README.md
└── requirements.txt
```

## Database Design

The database contains five tables:

- **users:** Stores user information, including names, email addresses, and password hashes.
- **categories:** Stores document categories.
- **tags:** Stores tags used to classify documents.
- **documents:** Stores document titles, content, authors, categories, and publication status.
- **document_tags:** A junction table connecting documents and tags.

### Relationships

- One user can create many documents.
- One category can contain many documents.
- One document can have many tags.
- One tag can belong to many documents.

The `document_tags` table implements the many-to-many relationship between documents and tags.

### ERD

![Entity Relationship Diagram](docs/erd.png)

## Database Setup

### 1. Create the database

Create a PostgreSQL database named `knowledge_base`.

### 2. Create a virtual environment

```bash
python -m venv venv
```

Activate it on Windows:

```powershell
.\venv\Scripts\Activate.ps1
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure environment variables

Create a `.env` file in the project root:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=knowledge_base
DB_USER=postgres
DB_PASSWORD=your_password
```

Replace `your_password` with your PostgreSQL password.

### 5. Create and populate the tables

Execute the SQL files in PostgreSQL Query Tool in this order:

1. `database/schema.sql`
2. `database/seed.sql`
3. `database/queries.sql`
4. `database/indexes.sql`

## Analytical Queries

The `queries.sql` file contains five analytical queries:

1. Retrieve documents with their authors and categories using JOIN.
2. Count documents in each category using GROUP BY.
3. Find tags used by more than one document using HAVING.
4. Find users who created more than two documents.
5. Count documents by publication status.

## Python Database Connection

The `scripts/connect_db.py` script:

- Loads database credentials from `.env`.
- Connects to PostgreSQL using psycopg2.
- Executes a query joining documents, users, and categories.
- Retrieves and prints the results.
- Handles database errors.
- Closes the database connection.

Run the script using:

```bash
python scripts/connect_db.py
```

## Index Performance Analysis

I created an index named `idx_documents_status` on the `status` column of the `documents` table.

I used `EXPLAIN` before and after creating the index to compare the query execution plans.

Both execution plans showed a Sequential Scan (`Seq Scan`). This is because the database contains only 20 documents, and most of them have the status `published`.

PostgreSQL determined that scanning the small table was more efficient than using the index. With a larger dataset and a more selective query, the index may become more useful.

## Security

- Database credentials are stored in `.env`.
- The `.env` file is excluded from version control.
- `.env.example` provides a template without real credentials.
- Passwords are represented using password-hash fields rather than plain-text password fields.

## Author

**Name:** Victory Bedru

**Project:** Week 1 - Knowledge Base / Support Docs API
