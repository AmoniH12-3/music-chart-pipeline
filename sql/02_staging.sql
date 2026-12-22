CREATE TABLE IF NOT EXISTS staging.stg_apple AS
WITH songs AS (
  SELECT filename,
         UNNEST(feed.results) AS song,
         generate_subscripts(feed.results, 1) AS position
  FROM raw.apple_music_charts
)
SELECT
  CAST(regexp_extract(filename, '\d{4}-\d{2}-\d{2}') AS DATE) AS chart_date,
  'apple'          AS source,
  position,
  song.id          AS track_id,
  song.name        AS track_name,
  song.artistid    AS artist_id,
  song.artistName  AS artist_name,
  song.releasedate AS release_date
FROM songs;



CREATE OR REPLACE TABLE staging.stg_chart_entries AS
                        SELECT chart_date,
                         source,
                         position,
                         track_id,
                         track_name,
                         artist_id,
                         artist_name,
                         release_date
                         FROM staging.stg_deezer
              UNION ALL 
              SELECT chart_date,
                         source,
                         position,
                         track_id,
                         track_name,
                         artist_id,
                         artist_name,
                         release_date
              FROM staging.stg_apple;
music_build D SELECT source, COUNT(*) AS row_count
              FROM staging.stg_chart_entries
              GROUP BY source;
┌─────────┬───────────┐
│ source  │ row_count │
│ varchar │   int64   │
├─────────┼───────────┤
│ deezer  │      1200 │
│ apple   │      1200 │
└─────────┴───────────┘
music_build D SELECT COUNT(*) AS total_rows,
                     COUNT(DISTINCT (chart_date, source, position)) AS unique_spots
              FROM staging.stg_chart_entries;
┌────────────┬──────────────┐
│ total_rows │ unique_spots │
│   int64    │    int64     │
├────────────┼──────────────┤
│       2400 │         2400 │
└────────────┴──────────────┘
music_build D SELECT chart_date, source, position,  COUNT(*) AS copies
              FROM staging.stg_chart_entries
              GROUP BY chart_date, source, position
              HAVING COUNT(*) > 1;
┌────────────┬─────────┬──────────┬────────┐
│ chart_date │ source  │ position │ copies │
│    date    │ varchar │  int64   │ int64  │
└────────────┴─────────┴──────────┴────────┘
                   0 rows                 
music_build D SELECT chart_date, source, position,  COUNT(*) AS copies
              FROM staging.stg_chart_entries
              GROUP BY chart_date, source, position
              HAVING COUNT(*) > 1;
