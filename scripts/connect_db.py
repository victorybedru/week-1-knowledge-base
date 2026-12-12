
import os
import psycopg2
from dotenv import load_dotenv

load_dotenv()

connection = None

try:
    connection = psycopg2.connect(
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT"),
        database=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD")
    )

    print("Database connected successfully!")

    cursor = connection.cursor()

    cursor.execute("""
        SELECT
            d.title,
            u.full_name,
            c.name
        FROM documents d
        JOIN users u ON d.user_id = u.id
        JOIN categories c ON d.category_id = c.id;
    """)

    results = cursor.fetchall()

    for row in results:
        print(row)

    cursor.close()

except psycopg2.Error as error:
    print("Database error:", error)

except Exception as error:
    print("Unexpected error:", error)

finally:
    if connection:
        connection.close()
        print("Database connection closed.")
