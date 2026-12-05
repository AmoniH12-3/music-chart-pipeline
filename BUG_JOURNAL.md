# Bug Journal

Problems I hit while building this pipeline, how I found them, and how I fixed them.

## 2026-12-02: My data source blocked me

**What broke:** My plan was to pull daily top tracks from the Last.fm API, but Last.fm blocked me when I signed up for an API key. No key meant no data, so the pipeline couldn't start.

**How I found it:** The sign-up was blocked before I could make a single API call.

**What I did:** I looked for free music data sources that don't need a key. I tested the Apple Music RSS feed and the Deezer chart API in my browser first, and both returned clean JSON. Then I rewrote `extract.py` to pull from both sources and save the raw JSON per source, per day. I also added error handling so if one source fails, the other still gets saved. (Deezer can return an error *inside* a normal "200 OK" response, so the script checks for that too.)

**What I learned:** Don't depend on a single data source. Check you can actually access the data before building around it, and design pipelines to fail gracefully. Losing the source ended up improving the project: combining two sources gives me a real "merge and clean" problem to solve.

## 2026-12-05: Apple Music feed failed randomly

**What broke:** Running extract.py, the Apple Music source failed on some runs and worked on others (2 of 3 runs failed). Deezer worked every time.

**How I found it:** The script printed [apple_music] FAILED: 502 Server Error: Bad Gateway, a server-side error from Apple, not my code. Because one failing source doesn't stop the other, Deezer's data was still saved, and failed runs never overwrote good files.

**What I did:** Added retries with exponential backoff: if a request fails, the script waits 2 seconds, then 4, and tries again (3 attempts total) before giving up.

**What I learned:** Real APIs are flaky. Pipelines need retries, and a failed run should never destroy good data. 5xx errors are the server's problem and worth retrying; 4xx errors usually mean I need to fix my request.