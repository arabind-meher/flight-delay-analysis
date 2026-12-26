import csv
from pathlib import Path

from config import ROOT, RAW_DIR

CSV_FILE = RAW_DIR / "flights_2026_10.csv"

with open(CSV_FILE) as csv_file:
    reader = csv.reader(csv_file)
    header = next(reader)

columns = [name.lower() if name != '' else 'trailing_empty' for name in header]
body = ",\n".join([f"    {name} text" for name in columns])

sql = f"""DROP TABLE IF EXISTS raw.flights;
CREATE TABLE raw.flights (
{body}
);"""

(ROOT / "sql" / "01_raw.sql").write_text(sql)
print(f"Wrote {len(columns)} columns to sql/01_raw.sql")