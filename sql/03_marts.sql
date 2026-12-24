 CREATE OR REPLACE TABLE marts.dim_date AS
              SELECT DISTINCT
                  CAST(strftime(chart_date, '%Y%m%d') AS INTEGER) AS date_id,
                  chart_date AS date,
                  EXTRACT(YEAR FROM chart_date) AS year,
                  EXTRACT(MONTH FROM chart_date) AS month,
                  strftime(chart_date, '%A') AS weekday
              FROM staging.stg_chart_entries;
SELECT * FROM marts.dim_date ORDER BY date;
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
  SELECT date_id, date, year, month, weekday,  COUNT(*) AS copies
                            FROM marts.dim_date
                            GROUP BY date_id, date, year, month
                            HAVING COUNT(*) > 1;
                                           ^
 SELECT date_id, date, year, month, weekday,  COUNT(*) AS copies
                            FROM marts.dim_date
                            GROUP BY date_id, date, year, month, weekday
                            HAVING COUNT(*) > 1;
┌─────────┬──────┬───────┬───────┬─────────┬────────┐
│ date_id │ date │ year  │ month │ weekday │ copies │
│  int32  │ date │ int64 │ int64 │ varchar │ int64  │
└─────────┴──────┴───────┴───────┴─────────┴────────┘                 

SELECT artist_id, artist_name
              FROM staging.stg_chart_entries
              QUALIFY ROW_NUMBER() OVER (
                  PARTITION BY artist_id
                  ORDER BY LENGTH(artist_name)
              ) = 1;
┌────────────┬──────────────────────────┐
│ artist_id  │       artist_name        │
│  varchar   │         varchar          │
├────────────┼──────────────────────────┤
│ 12246      │ Taylor Swift             │
│ 221524625  │ Wham!                    │
│ 183        │ TLC                      │
│ 315929     │ Pretenders               │
│ 1228100    │ JENNIE                   │
│ 3105       │ Barry Manilow            │
│ 979458609  │ Olivia Rodrigo           │
│ 73705833   │ J. Cole                  │
│ 1125       │ Elvis Presley            │
│ 1021850    │ JD McPherson             │
│ 68         │ Kelly Clarkson           │
│ 2548       │ Trans-Siberian Orchestra │
│ 78466      │ Alvin And The Chipmunks  │
│ 520        │ *NSYNC                   │
│ 981171     │ Seth MacFarlane          │
│ 116        │ Christina Aguilera       │
│ 6303698    │ Lainey Wilson            │
│ 384236     │ Ed Sheeran               │
│ 16326351   │ The Ronettes             │
│ 99320      │ Brenda Lee               │
│  ·         │     ·                    │
│  ·         │     ·                    │
│  ·         │     ·                    │
│ 5171       │ Charles Brown            │
│ 6004814    │ Kelsea Ballerini         │
│ 5860       │ Doris Day                │
│ 805948     │ RAYE                     │
│ 91853      │ Mariah Carey             │
│ 548421     │ Wham!                    │
│ 282264074  │ Whiskey Myers            │
│ 1237012992 │ Don Toliver              │
│ 10625      │ The Andrews Sisters      │
│ 4377       │ Low                      │
│ 2          │ The Clash                │
│ 210        │ Eagles                   │
│ 191863     │ Gayla Peevey             │
│ 2340       │ Darlene Love             │
│ 5112746    │ Dan + Shay               │
│ 319210521  │ KC Bruner                │
│ 5219       │ Eartha Kitt              │
│ 491366     │ Gene Autry               │
│ 690319057  │ Dan + Shay               │
│ 104063     │ Jackson 5                │
└────────────┴──────────────────────────┘
  184 rows (40 shown)         2 columns
 SELECT artist_id, artist_name
              FROM staging.stg_chart_entries
              QUALIFY ROW_NUMBER() OVER (
                  PARTITION BY artist_id
                  ORDER BY LENGTH(artist_name)
              ) = 1;
┌────────────┬─────────────────────────┐
│ artist_id  │       artist_name       │
│  varchar   │         varchar         │
├────────────┼─────────────────────────┤
│ 14867123   │ Ella Langley            │
│ 160        │ Shakira                 │
│ 209730607  │ Max McNown              │
│ 174        │ Whitney Houston         │
│ 7188840    │ Morgan Wallen           │
│ 261498901  │ Hudson Westbrook        │
│ 115331762  │ Cameron Whitcomb        │
│ 80912      │ Harry Connick Jr.       │
│ 316265     │ Kelly Clarkson          │
│ 412778295  │ Ariana Grande           │
│ 343170     │ Chuck Berry             │
│ 419944559  │ Mac Miller              │
│ 1745678083 │ SIENNA SPIRO            │
│ 54657      │ Elton John              │
│ 13639      │ Leona Lewis             │
│ 12948083   │ Ava Max                 │
│ 7890702    │ Marshmello              │
│ 129324502  │ Zach Top                │
│ 563        │ Jessica Simpson         │
│ 4088       │ Tony Bennett            │
│  ·         │      ·                  │
│  ·         │      ·                  │
│  ·         │      ·                  │
│ 3280       │ Ella Fitzgerald         │
│ 468748     │ The Beaches             │
│ 5171       │ Charles Brown           │
│ 6004814    │ Kelsea Ballerini        │
│ 5860       │ Doris Day               │
│ 805948     │ RAYE                    │
│ 91853      │ Mariah Carey            │
│ 548421     │ Wham!                   │
│ 282264074  │ Whiskey Myers           │
│ 1237012992 │ Don Toliver             │
│ 7471       │ Vince Guaraldi Trio     │
│ 6301       │ Brenda Lee              │
│ 306607671  │ ADÉLA                   │
│ 13817211   │ Tate McRae              │
│ 6180       │ Perry Como              │
│ 4794268    │ Liam Payne              │
│ 16401      │ Gene Autry              │
│ 7306       │ Count Basie             │
│ 198431322  │ Jhené Aiko              │
│ 183313439  │ Ed Sheeran & Elton John │
└────────────┴─────────────────────────┘
  184 rows (40 shown)        2 columns
SELECT artist_id, artist_name
              FROM staging.stg_chart_entries
              QUALIFY ROW_NUMBER() OVER (
                  PARTITION BY artist_id
                  ORDER BY LENGTH(artist_name)
              ) = 1;
┌────────────┬─────────────────────────┐
│ artist_id  │       artist_name       │
│  varchar   │         varchar         │
├────────────┼─────────────────────────┤
│ 1562681    │ Ariana Grande           │
│ 1892       │ Roy Orbison             │
│ 226        │ John Lennon             │
│ 52884092   │ Morgan Wade             │
│ 511732     │ John Morgan             │
│ 2337       │ Louis Armstrong         │
│ 320569549  │ Justin Bieber           │
│ 1487253329 │ Olivia Dean             │
│ 562555     │ The Beach Boys          │
│ 134790     │ Tame Impala             │
│ 4613       │ Donny Hathaway          │
│ 805        │ John Williams           │
│ 1126       │ Dean Martin             │
│ 2179       │ The Beach Boys          │
│ 2334       │ The Ronettes            │
│ 370177892  │ Temper City             │
│ 145068682  │ LISA                    │
│ 1125       │ Elvis Presley           │
│ 1021850    │ JD McPherson            │
│ 68         │ Kelly Clarkson          │
│ ·          │     ·                   │
│ ·          │     ·                   │
│ ·          │     ·                   │
│ 6180       │ Perry Como              │
│ 4794268    │ Liam Payne              │
│ 16401      │ Gene Autry              │
│ 7306       │ Count Basie             │
│ 198431322  │ Jhené Aiko              │
│ 183313439  │ Ed Sheeran & Elton John │
│ 14867123   │ Ella Langley            │
│ 160        │ Shakira                 │
│ 209730607  │ Max McNown              │
│ 174        │ Whitney Houston         │
│ 7188840    │ Morgan Wallen           │
│ 261498901  │ Hudson Westbrook        │
│ 115331762  │ Cameron Whitcomb        │
│ 80912      │ Harry Connick Jr.       │
│ 316265     │ Kelly Clarkson          │
│ 412778295  │ Ariana Grande           │
│ 343170     │ Chuck Berry             │
│ 419944559  │ Mac Miller              │
│ 1745678083 │ SIENNA SPIRO            │
│ 54657      │ Elton John              │
└────────────┴─────────────────────────┘
  184 rows (40 shown)        2 columns
 SELECT artist_id, artist_name
              FROM staging.stg_chart_entries
              WHERE artist_id = '316265'QUALIFY ROW_NUMBER() OVER (
                  PARTITION BY artist_id
                  ORDER BY LENGTH(artist_name)
              ) = 1;
┌───────────┬────────────────┐
│ artist_id │  artist_name   │
│  varchar  │    varchar     │
├───────────┼────────────────┤
│ 316265    │ Kelly Clarkson │
└───────────┴────────────────┘
 CREATE OR REPLACE TABLE marts.dim_artist AS
              SELECT
              artist_id,
              artist_name
              FROM staging.stg_chart_entries
              QUALIFY ROW_NUMBER() OVER (
              PARTITION BY artist_id
              ORDER BY LENGTH(artist_name)
              ) = 1;
SELECT artist_id FROM marts.dim_artist GROUP BY artist_id HAVING COUNT(*) >1;
┌───────────┐
│ artist_id │
│  varchar  │
└───────────┘
   0 rows  
SELECT * FROM marts.dim_artist;
┌────────────┬──────────────────────────────────────────────────────────────┐
│ artist_id  │                         artist_name                          │
│  varchar   │                           varchar                            │
├────────────┼──────────────────────────────────────────────────────────────┤
│ 2945       │ Otis Redding                                                 │
│ 3156       │ Cher                                                         │
│ 892        │ Coldplay                                                     │
│ 521        │ Luther Vandross                                              │
│ 3102       │ Carpenters                                                   │
│ 198        │ Céline Dion                                                  │
│ 605800394  │ SZA                                                          │
│ 249044     │ José Feliciano                                               │
│ 1053549    │ Eagles                                                       │
│ 64387566   │ Katy Perry                                                   │
│ 46726      │ Stevie Wonder                                                │
│ 12246      │ Taylor Swift                                                 │
│ 221524625  │ Wham!                                                        │
│ 183        │ TLC                                                          │
│ 315929     │ Pretenders                                                   │
│ 1228100    │ JENNIE                                                       │
│ 3105       │ Barry Manilow                                                │
│ 979458609  │ Olivia Rodrigo                                               │
│ 73705833   │ J. Cole                                                      │
│ 181157207  │ STELLA LEFTY                                                 │
│     ·      │      ·                                                       │
│     ·      │      ·                                                       │
│     ·      │      ·                                                       │
│ 1237012992 │ Don Toliver                                                  │
│ 4762       │ Bruce Springsteen                                            │
│ 617        │ Frank Sinatra                                                │
│ 1154       │ Marvin Gaye                                                  │
│ 1276656483 │ Lil Baby                                                     │
│ 145072812  │ Justice, Tame Impala, SZA & King Gizzard & The Lizard Wizard │
│ 1446365464 │ Tate McRae                                                   │
│ 266028     │ Dean Martin                                                  │
│ 114342891  │ Jonas Brothers                                               │
│ 2321181    │ Eartha Kitt                                                  │
│ 461709     │ Doris Day                                                    │
│ 6483093    │ The Killers                                                  │
│ 134790     │ Tame Impala                                                  │
│ 4613       │ Donny Hathaway                                               │
│ 805        │ John Williams                                                │
│ 1126       │ Dean Martin                                                  │
│ 2179       │ The Beach Boys                                               │
│ 2334       │ The Ronettes                                                 │
│ 370177892  │ Temper City                                                  │
│ 145068682  │ LISA                                                         │
└────────────┴──────────────────────────────────────────────────────────────┘
  184 rows (40 shown)       use .last to show entire result       2 columns
SELECT COUNT (DISTINCT track_id) from STAGING.STG_chart_entries;
              
┌──────────────────────────┐
│ count(DISTINCT track_id) │
│          int64           │
├──────────────────────────┤
│                      309 │
└──────────────────────────┘
SELECT DISTINCT track_name, track_id, release_date, chart_date  FROM STAGING.STG_chart_entries WHERE track_id = '6842594052';
              
┌─────────────────────────────────────┬────────────┬──────────────┬────────────┐
│             track_name              │  track_id  │ release_date │ chart_date │
│               varchar               │  varchar   │     date     │    date    │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-17 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-19 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-14 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-09 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-18 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. FKA twigs & Tame Impal │ 6842594052 │ 2026-12-04   │ 2026-12-06 │
│ a)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-16 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. FKA twigs & Tame Impal │ 6842594052 │ 2026-12-04   │ 2026-12-05 │
│ a)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-07 │
│ s)                                  │            │              │            │
└─────────────────────────────────────┴────────────┴──────────────┴────────────┘
SELECT DISTINCT track_name, track_id, release_date, chart_date  FROM STAGING.STG_chart_entries WHERE track_id = '6842594052' ORDER BY chart_date;
              
┌─────────────────────────────────────┬────────────┬──────────────┬────────────┐
│             track_name              │  track_id  │ release_date │ chart_date │
│               varchar               │  varchar   │     date     │    date    │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. FKA twigs & Tame Impal │ 6842594052 │ 2026-12-04   │ 2026-12-05 │
│ a)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. FKA twigs & Tame Impal │ 6842594052 │ 2026-12-04   │ 2026-12-06 │
│ a)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-07 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-09 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-14 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-16 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-17 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-18 │
│ s)                                  │            │              │            │
├─────────────────────────────────────┼────────────┼──────────────┼────────────┤
│ VOGUE (feat. Tame Impala & FKA twig │ 6842594052 │ 2026-12-03   │ 2026-12-19 │
│ s)                                  │            │              │            │
└─────────────────────────────────────┴────────────┴──────────────┴────────────┘
SELECT DISTINCT  FROM STAGING.STG_chart_entries WHERE track_id = '6842594052' ORDER BY chart_date;            
                         ^
SELECT DISTINCT *  FROM STAGING.STG_chart_entries WHERE track_id = '6842594052' ORDER BY chart_date;
              
┌────────────┬─────────┬──────────┬───┬─────────────┬──────────────┐
│ chart_date │ source  │ position │ … │ artist_name │ release_date │
│    date    │ varchar │  int64   │ … │   varchar   │     date     │
├────────────┼─────────┼──────────┼───┼─────────────┼──────────────┤
│ 2026-12-05 │ apple   │        1 │ … │ Don Toliver │ 2026-12-04   │
│ 2026-12-06 │ apple   │        2 │ … │ Don Toliver │ 2026-12-04   │
│ 2026-12-07 │ apple   │        2 │ … │ Don Toliver │ 2026-12-03   │
│ 2026-12-09 │ apple   │        2 │ … │ Don Toliver │ 2026-12-03   │
│ 2026-12-14 │ apple   │       10 │ … │ Don Toliver │ 2026-12-03   │
│ 2026-12-16 │ apple   │        8 │ … │ Don Toliver │ 2026-12-03   │
│ 2026-12-17 │ apple   │       12 │ … │ Don Toliver │ 2026-12-03   │
│ 2026-12-18 │ apple   │       15 │ … │ Don Toliver │ 2026-12-03   │
│ 2026-12-19 │ apple   │       14 │ … │ Don Toliver │ 2026-12-03   │
└────────────┴─────────┴──────────┴───┴─────────────┴──────────────┘
  9 rows                                       8 columns (5 shown)
music_build D SELECT track_id, track_name, release_date
              FROM staging.stg_chart_entries
              QUALIFY ROW_NUMBER() OVER ( PARTITION BY track_id
              ORDER BY chart_date DESC) = 1 ;
┌────────────┬──────────────────────────────────────────────────┬──────────────┐
│  track_id  │                    track_name                    │ release_date │
│  varchar   │                     varchar                      │     date     │
├────────────┼──────────────────────────────────────────────────┼──────────────┤
│ 3726350952 │ Sleepless in a Hotel Room                        │ NULL         │
│ 3406102021 │ South Of Sanity                                  │ NULL         │
│ 3978161521 │ I Can't Love You Anymore                         │ NULL         │
│ 4049283551 │ Phone, Keys, Wallet                              │ NULL         │
│ 4391168471 │ Someone to Hold (from the Netflix Film "Steps")  │ NULL         │
│ 2432831    │ Distant Lover                                    │ NULL         │
│ 3812467942 │ Get To Drinkin'                                  │ NULL         │
│ 3899622791 │ Rethink Some Things                              │ NULL         │
│ 3540344801 │ GO!                                              │ NULL         │
│ 3371384741 │ Painted You Pretty                               │ NULL         │
│ 2658723742 │ TEXAS HOLD 'EM                                   │ NULL         │
│ 4239727282 │ You’re Making Me Nervous                         │ NULL         │
│ 2461123655 │ Hell N Back (feat. Summer Walker)                │ NULL         │
│ 4046115811 │ Take Me Back (Leave Me There)                    │ NULL         │
│ 4389086081 │ You for Me (Smoky Mountain Demo)                 │ NULL         │
│ 4292571182 │ Last Thing You Need (from GTAVI: The Album)      │ NULL         │
│ 3097656451 │ Do They Know It's Christmas? (2024 Ultimate Mix) │ NULL         │
│ 69962765   │ Rock the Casbah (Remastered)                     │ NULL         │
│ 4203392972 │ Jaded                                            │ NULL         │
│ 2564193212 │ Winter Wonderland                                │ NULL         │
│     ·      │         ·                                        │  ·           │
│     ·      │         ·                                        │  ·           │
│     ·      │         ·                                        │  ·           │
│ 1468618077 │ Money In The Grave (feat. Rick Ross)             │ 2019-06-15   │
│ 1617171238 │ Vette Motors                                     │ 2021-08-05   │
│ 1418213269 │ God's Plan                                       │ 2018-01-19   │
│ 1813021660 │ Broken Window Serenade                           │ 2011-04-26   │
│ 1440856020 │ Little Saint Nick                                │ 1964-11-09   │
│ 6842594051 │ CENTERSTAGE                                      │ 2026-12-03   │
│ 1749926250 │ Someday At Christmas                             │ 1967-11-27   │
│ 6822944296 │ Lies (feat. Lana Del Rey)                        │ 2026-10-15   │
│ 1796270267 │ 30 For 30 (with Kendrick Lamar)                  │ 2025-02-08   │
│ 6792884088 │ Nicole Kidman                                    │ 2026-09-04   │
│ 1534816500 │ Low Down                                         │ 2020-05-01   │
│ 6795697687 │ Stop The Wedding!                                │ 2026-08-07   │
│ 6848496871 │ Pledge Allegiance                                │ 2026-12-18   │
│ 1818424212 │ Last Night                                       │ 2023-02-02   │
│ 1239976610 │ Broken Clocks                                    │ 2017-06-02   │
│ 1802104400 │ Don't We                                         │ 2025-05-16   │
│ 1817609509 │ Man I Need                                       │ 2025-09-26   │
│ 6810716062 │ So Good (feat. Kendrick Lamar)                   │ 2026-09-11   │
│ 1569712108 │ How It Feels                                     │ 2021-06-04   │
│ 6842594062 │ Are You In Love?                                 │ 2026-12-03   │
└────────────┴──────────────────────────────────────────────────┴──────────────┘
  309 rows (40 shown)        use .last to show entire result         3 columns
music_build D SELECT track_id, track_name, release_date
              FROM staging.stg_chart_entries WHERE track_id ='6842594052'
              QUALIFY ROW_NUMBER() OVER ( PARTITION BY track_id
              ORDER BY chart_date DESC) = 1 ;
┌────────────┬───────────────────────────────────────┬──────────────┐
│  track_id  │              track_name               │ release_date │
│  varchar   │                varchar                │     date     │
├────────────┼───────────────────────────────────────┼──────────────┤
│ 6842594052 │ VOGUE (feat. Tame Impala & FKA twigs) │ 2026-12-03   │
└────────────┴───────────────────────────────────────┴──────────────┘
music_build D CREATE OR REPLACE TABLE marts.dim_track AS SELECT track_id, track_name, release_date
              FROM staging.stg_chart_entries
              QUALIFY ROW_NUMBER() OVER ( PARTITION BY track_id
              ORDER BY chart_date DESC) = 1 ;
music_build D SELECT track_id FROM marts.dim_track GROUP BY track_id HAVING COUNT(*) >1;
              
┌──────────┐
│ track_id │
│ varchar  │
└──────────┘
   0 rows 
music_build D SELECT COUNT (*) FROM marts.dim_track;
┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│          309 │
└──────────────┘
