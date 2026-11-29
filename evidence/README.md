
# Performance Evidence

This folder contains anonymized before-and-after SQL Server performance measurements.

## Metrics

- Logical reads
- CPU time
- Elapsed time
- Rows returned

## Important Notes

1. Measurements are captured results from the original test environment.
2. Execution times are individual runs, not statistically controlled benchmarks.
3. Cache state, concurrency, hardware, SQL Server version, and execution plans can affect results.
4. Zero CPU values represent rounded measurements, not necessarily zero CPU consumption.
5. The date lookup improvement in Case 3 includes both a query rewrite and a supporting index.
6. All object names and business identifiers have been anonymized.

The CSV is intended to document the observed optimization results, not to guarantee the same performance in another environment.
