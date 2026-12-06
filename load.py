"""
load.py: step 2 of the music chart pipeline.

Reads every raw JSON file in data/raw/ and loads the songs into one
DuckDB database file (music.duckdb), so the charts pile up day after day.

Safe to run again and again: each day's rows are replaced, not duplicated.
"""

import json
from pathlib import Path

import duckdb

RAW_DIR = Path("data/raw")
DB_PATH = "music.duckdb"


# --- 1. Parsers: one small function per source ---------------------------
# Each source shapes its JSON differently. Each parser turns its source's
# shape into the SAME simple shape: a list of (position, title, artist).

def parse_deezer(payload: dict) -> list[tuple]:
    rows = []
    for song in payload["data"]:
        rows.append((song["position"], song["title"], song["artist"]["name"]))
    return rows


def parse_apple_music(payload: dict) -> list[tuple]:
    rows = []
    # Apple has no position field: the list is already in chart order,
    # so enumerate() counts 1, 2, 3... as we go.
    for position, song in enumerate(payload["feed"]["results"], start=1):
        rows.append((position, song["name"], song["artistName"]))
    return rows


PARSERS = {
    "deezer": parse_deezer,
    "apple_music": parse_apple_music,
}


# --- 2. The database -------------------------------------------------------

def create_table(con) -> None:
    con.execute("""
        CREATE TABLE IF NOT EXISTS chart_entries (
            chart_date  DATE,
            source      VARCHAR,
            position    INTEGER,
            title       VARCHAR,
            artist      VARCHAR
        )
    """)


def load_file(con, source: str, path: Path) -> int:
    chart_date = path.stem  # "2026-12-05.json" -> "2026-12-05"
    payload = json.loads(path.read_text(encoding="utf-8"))
    rows = PARSERS[source](payload)

    # Delete this day first, then insert, so re-running never duplicates.
    con.execute(
        "DELETE FROM chart_entries WHERE chart_date = ? AND source = ?",
        [chart_date, source],
    )
    con.executemany(
        "INSERT INTO chart_entries VALUES (?, ?, ?, ?, ?)",
        [(chart_date, source, *row) for row in rows],
    )
    return len(rows)


def main() -> None:
    con = duckdb.connect(DB_PATH)
    create_table(con)

    for source in PARSERS:
        for path in sorted((RAW_DIR / source).glob("*.json")):
            count = load_file(con, source, path)
            print(f"[{source}] {path.name}: loaded {count} songs")

    total = con.execute("SELECT COUNT(*) FROM chart_entries").fetchone()[0]
    print(f"Done. chart_entries now has {total} rows.")
    con.close()


if __name__ == "__main__":
    main()
