# High-Performance SQL Analytics Benchmarking — Window Functions vs CTEs

This workspace contains a PostgreSQL benchmarking suite comparing Window Functions (WF) and Common Table Expressions (CTEs). It includes schema, seeding, paired query implementations, EXPLAIN artifacts, pgbench runs, and a short report.

Quick contents
- `db/init/` — DB initialization SQL (schema, seed, materialized view)
- `queries/` — Paired query SQL files: `window_q1..5.sql` and `cte_q1..5.sql`, plus helper `recursive_referrals.sql` and `pgbench` scripts
- `sql/` — helper SQL including `sql/benchmark_materialized_view_refresh.sql`
- `scripts/capture_explain.ps1` — PowerShell helper to capture `EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON)` output
- `benchmarks/explain_baseline/` and `benchmarks/explain_indexed/` — raw EXPLAIN JSON artifacts
- `benchmarks/recursive_referrals.csv` — recursive referrals output
- `benchmarks/report.md` — human-readable summary and interpretation
- `results/benchmarks.json` — aggregated measured metrics (final)

Quick reproduction (Windows / PowerShell)

1) Start the benchmark Postgres container (uses host port 5433 to avoid conflicts):

```powershell
docker-compose up -d
```

2) Wait until healthcheck shows `healthy`, then run the capture helper for a query (example):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\capture_explain.ps1 -QueryFile .\queries\window_q1.sql -OutputFile .\benchmarks\explain_baseline\window_q1.json -HostName 'localhost' -Port 5433 -DatabaseName 'analytics' -DatabaseUser 'analytics' -DatabasePassword 'analytics'
```

3) Run `pgbench` inside the container (example: Q1, 10 clients for 60s):

```powershell
docker cp .\queries\pgbench_q1.sql sql-analytics-postgres:/tmp/pgbench_q1.sql
docker exec -e PGPASSWORD=analytics sql-analytics-postgres pgbench -h localhost -p 5432 -U analytics -d analytics -c 10 -T 60 -f /tmp/pgbench_q1.sql
```

4) Measure materialized view refresh (helper provided):

```powershell
Measure-Command { psql -h localhost -p 5433 -U analytics -d analytics -f .\sql\benchmark_materialized_view_refresh.sql -X -q }
```

Artifacts
- Aggregated summary: `results/benchmarks.json`
- Human-readable report: `benchmarks/report.md`
- Raw EXPLAINs: `benchmarks/explain_baseline/` and `benchmarks/explain_indexed/`

Packaging for submission

```powershell
Compress-Archive -Path .\* -DestinationPath ..\sql-analytics-benchmarks.zip -Force
```

If you want me to push this to a remote or prepare a PR, tell me the remote URL and preferred branch.
# High-Performance SQL Analytics Benchmarking in PostgreSQL

This workspace contains a PostgreSQL 15 benchmark suite that compares Window Functions against CTE-based equivalents across five analytical workloads.

## Layout

- `docker-compose.yml`: PostgreSQL 15 container with first-run seeding and healthcheck.
- `db/init/`: schema, seed data, and materialized view initialization scripts.
- `queries/`: paired window-function and CTE versions for queries 1-5, plus the recursive referral query.
- `sql/indexes.sql`: optional indexes used for the post-optimization benchmark run.
- `benchmarks/`: written benchmark report.
- `results/benchmarks.json`: summarized metrics for submission.

## First Run

```powershell
docker-compose up -d
```

The first startup creates and seeds the database automatically through the init scripts mounted into `/docker-entrypoint-initdb.d`.

## Manual Validation

Connect with `psql` on port `5433` and verify the schema:

```sql
\dt
\d users
\d orders
SELECT count(*) FROM users;
SELECT count(*) FROM orders;
```

Load the optional indexes when you are ready to compare plans:

```sql
\i sql/indexes.sql
```

## Notes

- The seeding data creates 200,000 users and 1,000,000 orders.
- Order assignment is biased with a power-law-style distribution using `random() ^ 3`.
- The materialized view `daily_revenue_stats` is created during initialization.
