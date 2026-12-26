
import os
import psycopg2
from dotenv import load_dotenv

# Load database settings from .env
load_dotenv()

# Read database settings
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")


def connect_to_database():
    connection = None

    try:
        # Connect to PostgreSQL
        connection = psycopg2.connect(
            dbname=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD,
            host=DB_HOST,
            port=DB_PORT
        )

        print("Database connection successful!")

        # Create a cursor to execute SQL
        cursor = connection.cursor()

        # Execute a test query
        cursor.execute("""
            SELECT document_id, title
            FROM documents
            ORDER BY document_id;
        """)

        # Get query results
        documents = cursor.fetchall()

        print("\nDocuments in the Knowledge Base:")

        for document in documents:
            print(f"ID: {document[0]} | Title: {document[1]}")

        cursor.close()

    except psycopg2.Error as error:
        print("Database connection or query failed:", error)

    finally:
        if connection is not None:
            connection.close()
            print("\nDatabase connection closed.")


# Run the function
if __name__ == "__main__":
    connect_to_database()
