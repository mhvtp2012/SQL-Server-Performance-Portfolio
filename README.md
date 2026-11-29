
# SQL Server Database Developer & Performance Tuning Specialist

SQL Server Database Developer | Performance Tuning Specialist

I specialize in SQL Server database development, query optimization, and performance tuning.

My practical experience includes optimizing queries on large-scale tables, designing efficient indexes, analyzing execution plans, and reducing database resource consumption.

This portfolio presents three anonymized real-world optimization cases, demonstrating measurable improvements in logical reads, CPU time, and query execution time.

A collection of anonymized SQL Server performance-tuning case studies based on practical database optimization work.

The portfolio demonstrates how execution-plan analysis, index design, filtered indexes, covering indexes, and query rewrites can significantly reduce logical reads and execution time on large SQL Server tables.

## Project Files & Reports

### SQL Scripts

| Case Study | SQL Script |
|---|---|
| Candidate Answer Lookup | [View SQL Script](SQL/01_candidate_answer_lookup.sql) |
| Analytical Course History | [View SQL Script](SQL/02_analytical_course_history.sql) |
| Top-ranked Highschool Report | [View SQL Script](SQL/03_top_rank_report.sql) |

### Performance Evidence

- [Before-and-After Performance Metrics](evidence/performance_metrics.csv)
- [Evidence and Measurement Notes](evidence/README.md)

### Portfolio Reports

- [English Portfolio Report (PDF)](reports/SQL_Server_Performance_Portfolio_EN.pdf)
- [Persian Portfolio Report (Word)](reports/SQL_Server_Performance_Portfolio_FA.docx)

## Case Studies

### 1. Candidate Answer Lookup

**Problem:** A query filtering candidate answer sheets by candidate code performed a large clustered index scan on a table containing approximately 9.1 million rows.

**Optimization:** Added a filtered nonclustered index on `CandidateCode` and `ExamId`, restricted to active records.

**Result:**
- CandidateAnswersheets logical reads: 1,001,929 → 608
- Total logical reads: 1,002,241 → 920
- Captured elapsed time: 473 ms → 43 ms
- CandidateAnswersheets logical reads reduced by approximately 99.94%.

### 2. Analytical Course History

**Problem:** A query against approximately 39.6 million analytical course records read a large portion of the table to retrieve a small result set.

**Optimization:** Added a composite nonclustered index using `CandidateCode` and `ExamExecutionDate`, including `ExamId`.

**Result:**
- AnalyticalCourses logical reads: 134,238 → 2,837
- Total logical reads: 135,738 → 2,879
- Captured CPU time: 1,470 ms → 15 ms
- Captured elapsed time: 212 ms → 20 ms

> Important: `ExamExecutionDate` was stored as `nvarchar(20)` in the original environment. String comparisons are chronologically reliable only when values use a consistent, fixed-width, sortable format. A native date type is preferable where schema migration is possible.

### 3. Top-ranked Highschool Report

**Problem:** A reporting query scanned a large report-card table even though fewer than 0.2% of its records met the top-rank condition.

**Optimization:** Added a filtered covering index for records where `CountryRank < 9`.

**Result:**
- HighschoolReportCards logical reads: 185,843 → 30
- Total logical reads: 186,320 → 334
- Captured elapsed time: 97 ms → 10 ms
- Total logical reads reduced by approximately 99.82%.

An additional lookup-stage optimization rewrote a date-selection query to use `EXISTS` against the exam identifier and added an index on `ExamId` in the ranks table. In the captured test, the stage's elapsed time decreased from approximately 599 ms to 3 ms. This result reflects the combined query rewrite and supporting index, not the index alone.

## Repository Structure

```text
.
├── README.md
├── SQL/
│   ├── 01_candidate_answer_lookup.sql
│   ├── 02_analytical_course_history.sql
│   └── 03_top_rank_report.sql
├── evidence/
│   ├── performance_metrics.csv
│   └── README.md
├── reports/
│   ├── SQL_Server_Performance_Portfolio_EN.pdf
│   └── SQL_Server_Performance_Portfolio_FA.docx
└── .gitignore
```

## Performance Improvement Overview

The following chart compares the reduction in total logical reads across three real-world SQL Server optimization projects.

```mermaid
xychart-beta
    title "Total Logical Reads Reduction (%)"
    x-axis ["Candidate Lookup", "Analytical History", "Top-rank Report"]
    y-axis "Reduction (%)" 0 --> 100
    bar [99.91, 97.88, 99.82]
```

### Before vs After

| Project | Before | After | Reduction |
|---|---:|---:|---:|
| Candidate Answer Lookup | 1,002,241 | 920 | 99.91% |
| Analytical Course History | 135,738 | 2,879 | 97.88% |
| Top-ranked Highschool Report | 186,320 | 334 | 99.82% |

All values represent captured total logical reads from the original test environment.

See [detailed performance metrics](evidence/performance_metrics.csv).

## Technical Skills Demonstrated

- SQL Server execution-plan analysis
- Logical reads and CPU-time analysis
- Clustered and nonclustered index design
- Filtered indexes
- Covering indexes and included columns
- Query predicate and join optimization
- `EXISTS`-based query rewrites
- Performance analysis on large tables

## Measurement Notes

The before-and-after values are captured measurements from the original test environment. Execution times are individual captured runs, not statistically controlled benchmarks. Actual results depend on SQL Server version, hardware, cache state, data distribution, concurrency, and execution-plan selection.

The scripts use anonymized object and column names. They are representative examples, not drop-in scripts for an unknown database. Review data types, existing indexes, constraints, and workload impact before applying them.

## Privacy

Production database names, server names, customer information, and identifying business details have been anonymized.
