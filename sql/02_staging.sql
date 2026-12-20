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
