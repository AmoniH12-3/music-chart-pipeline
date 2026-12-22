 CREATE OR REPLACE TABLE marts.dim_date AS
              SELECT DISTINCT
                  CAST(strftime(chart_date, '%Y%m%d') AS INTEGER) AS date_id,
                  chart_date AS date,
                  EXTRACT(YEAR FROM chart_date) AS year,
                  EXTRACT(MONTH FROM chart_date) AS month,
                  strftime(chart_date, '%A') AS weekday
              FROM staging.stg_chart_entries;
music_build D SELECT * FROM marts.dim_date ORDER BY date;
┌──────────┬────────────┬───────┬───────┬───────────┐
│ date_id  │    date    │ year  │ month │  weekday  │
│  int32   │    date    │ int64 │ int64 │  varchar  │
├──────────┼────────────┼───────┼───────┼───────────┤
│ 20261202 │ 2026-12-02 │  2026 │    12 │ Wednesday │
│ 20261203 │ 2026-12-03 │  2026 │    12 │ Thursday  │
│ 20261204 │ 2026-12-04 │  2026 │    12 │ Friday    │
│ 20261205 │ 2026-12-05 │  2026 │    12 │ Saturday  │
│ 20261206 │ 2026-12-06 │  2026 │    12 │ Sunday    │
│ 20261207 │ 2026-12-07 │  2026 │    12 │ Monday    │
│ 20261209 │ 2026-12-09 │  2026 │    12 │ Wednesday │
│ 20261214 │ 2026-12-14 │  2026 │    12 │ Monday    │
│ 20261216 │ 2026-12-16 │  2026 │    12 │ Wednesday │
│ 20261217 │ 2026-12-17 │  2026 │    12 │ Thursday  │
│ 20261218 │ 2026-12-18 │  2026 │    12 │ Friday    │
│ 20261219 │ 2026-12-19 │  2026 │    12 │ Saturday  │
└──────────┴────────────┴───────┴───────┴───────────┘
 D SELECT date_id, date, year, month, weekday,  COUNT(*) AS copies
                            FROM marts.dim_date
                            GROUP BY date_id, date, year, month
                            HAVING COUNT(*) > 1;
                                           ^
music_build D SELECT date_id, date, year, month, weekday,  COUNT(*) AS copies
                            FROM marts.dim_date
                            GROUP BY date_id, date, year, month, weekday
                            HAVING COUNT(*) > 1;
┌─────────┬──────┬───────┬───────┬─────────┬────────┐
│ date_id │ date │ year  │ month │ weekday │ copies │
│  int32  │ date │ int64 │ int64 │ varchar │ int64  │
└─────────┴──────┴───────┴───────┴─────────┴────────┘                 
