"""
extract.py - Step 1 of the music chart pipeline.

Pulls today's top songs from two free sources (no API key needed)
and saves the raw responses as JSON files in data/raw/<source>/<date>.json.
"""
import json
import time
from datetime import date
from pathlib import Path

import requests

# Where we get data from. Both are free and need no API key.
SOURCES = {
    "apple_music": "https://rss.applemarketingtools.com/api/v2/us/music/most-played/100/songs.json",
    "deezer": "https://api.deezer.com/chart/0/tracks?limit=100",
}

RAW_DIR = Path("data/raw")
# Identify ourselves politely to the APIs.
HEADERS = {"User-Agent": "music-chart-pipeline/0.1 (portfolio project)"}


def fetch_json(url: str, attempts: int = 3) -> dict:
    """Download a URL and return its JSON. Tries again (up to 3 times) if it fails."""
    for attempt in range(1, attempts + 1):
        try:
            response = requests.get(url, headers=HEADERS, timeout=30)
            response.raise_for_status()  # stop on 404, 500, etc.
            payload = response.json()
            # Deezer sometimes returns errors with a normal 200 status, inside the JSON.
            if isinstance(payload, dict) and "error" in payload:
                raise requests.RequestException(f"API returned an error: {payload['error']}")
            return payload
        except requests.RequestException as error:
            if attempt == attempts:
                raise  # out of tries: let main() report it
            wait = 2 ** attempt  # wait 2s, then 4s
            print(f"  attempt {attempt} failed ({error}); retrying in {wait}s...")
            time.sleep(wait)

def count_tracks(source: str, payload: dict) -> int:
    """How many songs came back? Each source shapes its JSON differently."""
    if source == "apple_music":
        return len(payload.get("feed", {}).get("results", []))
    return len(payload.get("data", []))


def save_raw(source: str, payload: dict, run_date: date) -> Path:
    """Save the untouched response, one file per source per day."""
    folder = RAW_DIR / source
    folder.mkdir(parents=True, exist_ok=True)
    path = folder / f"{run_date.isoformat()}.json"
    path.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    return path


def main() -> None:
    run_date = date.today()
    failures = []

    for source, url in SOURCES.items():
        try:
            payload = fetch_json(url)
        except requests.RequestException as error:
            print(f"[{source}] FAILED: {error}")
            failures.append(source)
            continue  # one broken source shouldn't stop the other

        path = save_raw(source, payload, run_date)
        print(f"[{source}] saved {count_tracks(source, payload)} tracks -> {path}")

    if failures:
        raise SystemExit(f"Some sources failed: {', '.join(failures)}")


if __name__ == "__main__":
    main()