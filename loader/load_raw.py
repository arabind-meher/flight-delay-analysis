import time
from functools import wraps

from config import RAW_DIR, get_connection


def timed(func):
    @wraps(func)
    def wrapper(*args, **kwargs):
        start = time.perf_counter()
        result = func(*args, **kwargs)
        seconds = time.perf_counter() - start
        print(f"{func.__name__} took {seconds:.1f} seconds")
        return result

    return wrapper


@timed
def load_file(cursor, csv_file):
    with (
        cursor.copy("COPY raw.flights FROM STDIN WITH (FORMAT CSV, HEADER TRUE);") as copy,
        open(csv_file, "rb") as file,
    ):
        copy.write(file.read())

    print(f"{csv_file.name:<22}{cursor.rowcount:>10,} rows")


if __name__ == "__main__":
    with get_connection() as conn, conn.cursor() as cursor:
        files_paths = sorted(RAW_DIR.glob("*.csv"))
        if len(files_paths) == 0:
            raise SystemExit("No CSV files found")

        cursor.execute("TRUNCATE raw.flights;")

        for csv_file in files_paths:
            load_file(cursor, csv_file)
