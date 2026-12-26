from config import RAW_DIR, get_connection

CSV_FILE = RAW_DIR / "flights_2026_10.csv"

with get_connection() as conn:
    with conn.cursor() as cursor:
        cursor.execute("TRUNCATE raw.flights;")
        with cursor.copy("COPY raw.flights FROM STDIN WITH (FORMAT CSV, HEADER TRUE);") as copy:
            with open(CSV_FILE, 'rb') as csv_file:
                copy.write(csv_file.read())