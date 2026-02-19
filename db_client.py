# 1. Import the necessary library
import mysql.connector
from mysql.connector import Error

# 2. Define your database connection details
# Replace with your actual database credentials
# UPDATE THIS IN YOUR PYTHON SCRIPT

db_config = {
    'host': 'localhost',
    'user': 'root',                # You confirmed you're using root
    'password': '9400626317', # <<-- PUT YOUR REAL PASSWORD HERE
    'database': 'LittleLemonDB'
}

def get_max_quantity():
    """
    Connects to the database and calls the GetMaxQuantity stored procedure.
    """
    try:
        # 3. Establish a connection to the database
        print("Connecting to the Little Lemon database...")
        conn = mysql.connector.connect(**db_config)
        print("Connection successful!")

        # 4. Create a cursor object to execute SQL commands
        cursor = conn.cursor()

        # 5. Call the stored procedure
        print("Calling GetMaxQuantity() stored procedure...")
        cursor.callproc('GetMaxQuantity')
        
        # 6. Fetch the result
        # cursor.stored_results() returns an iterator for all result sets
        results = next(cursor.stored_results())
        max_quantity = results.fetchone()[0] # Fetch the first row and first column

        print(f"Maximum quantity ordered in a single order is: {max_quantity}")

    except Error as e:
        # Handle any potential errors
        print(f"Error connecting to MySQL or executing procedure: {e}")

    finally:
        # 7. Close the cursor and connection
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()
            print("MySQL connection is closed.")

# Run the function
if __name__ == '__main__':
    get_max_quantity()
