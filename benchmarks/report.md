# Benchmark Report — Window Functions vs CTEs

This report summarizes the measurements collected for the five paired analytic queries, concurrent `pgbench` runs, the materialized-view refresh time, and the recursive-referrals check. Full raw EXPLAIN JSON artifacts are in `benchmarks/explain_baseline/` and `benchmarks/explain_indexed/`. The aggregated numbers are in `results/benchmarks.json`.

**Key Results:**
- **Query 1:** WF = 12081.94 ms, CTE = 12214.767 ms (baseline). Indexed run recorded separately. See `results/benchmarks.json`.
- **Query 2:** WF = 23348.579 ms, CTE = 42389.738 ms.
- **Query 3:** WF = 30345.9742 ms, CTE = 28342.0071 ms.
- **Query 4:** WF = 16733.2049 ms, CTE = 17094.4168 ms.
- **Query 5:** WF = 169682.6391 ms, CTE = 23510.93 ms.

**pgbench (10 clients, 60s):**
- Query 1 WF: TPS = 1.725264, avg latency = 5796.213 ms
- Query 1 CTE: TPS = 1.997276, avg latency = 5006.819 ms
- Query 2 WF: TPS = 1.410545, avg latency = 7089.460 ms
- Query 2 CTE: TPS = 1.072779, avg latency = 9321.584 ms

**Materialized view refresh:**
- Inserted 10,000 synthetic rows and ran `REFRESH MATERIALIZED VIEW daily_revenue_stats`.
- Measured refresh wall time: **20501.93 ms**. (Script: `sql/benchmark_materialized_view_refresh.sql`)

**Recursive referrals:**
- Results saved to `benchmarks/recursive_referrals.csv` (top 100 users' deepest referral chain length).

**Artifacts:**
- EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON): `benchmarks/explain_baseline/` and `benchmarks/explain_indexed/` (one file per query variant).
- pgbench raw outputs and summaries are recorded in `results/benchmarks.json`.
- Aggregated summary: `results/benchmarks.json`.

If you want, I can now:
- Add a short `README.md` section describing how to reproduce the runs locally.
- Commit and tag the workspace for submission.

Tell me which of the two (create README / commit + tag) you'd like next, or I can do both.

