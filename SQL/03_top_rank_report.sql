
/*
    Case Study 03: Top-ranked Highschool Report

    Scenario:
    A report query retrieves high-ranking report cards
    for a specific study field, year, and package.

    Original report-card table size: approximately 3.47 million rows.
    Records meeting CountryRank < 9 for the examined study field:
    approximately 1,863.

    Optimization:
    A filtered covering index for top-ranked records.
    
    IMPORTANT:
    Names and selected columns are anonymized.
    Adapt the query to the actual report projection and joins.
*/

-- Supporting filtered covering index:
CREATE NONCLUSTERED INDEX
    IX_ReportCards_TopRanks
ON dbo.ReportCards
(
    StudyFieldId,
    ExamId
)
INCLUDE
(
    CountryRank,
    FirstName,
    LastName,
    ProvinceName,
    AgencyId,
    AgencyName,
    ExamExecutionDate
)
WHERE CountryRank < 9;


/*
    Additional optimization: exam-date lookup

    The original lookup joined the ranks table to Exams
    using the execution-date column. The revised pattern
    starts from the filtered Exams rows and checks for
    matching rank records using EXISTS.

    Keep DISTINCT if duplicate PersianExecutionDate values
    must be eliminated.
*/

INSERT INTO @ExamDates (PersianExecutionDate)
SELECT DISTINCT
    E.PersianExecutionDate
FROM dbo.Exams AS E
WHERE
    E.ExecutionDate > @Date
    AND E.YearId = @YearId
    AND EXISTS
    (
        SELECT 1
        FROM dbo.Ranks AS R
        WHERE R.ExamId = E.Id
    );


-- Supporting index for the EXISTS lookup:
CREATE NONCLUSTERED INDEX
    IX_Ranks_ExamId
ON dbo.Ranks
(
    ExamId
);


/*
    Main report query pattern:
    This is illustrative; adapt joins and projections
    to the actual reporting requirements.
*/

SELECT
    RC.StudyFieldId,
    RC.ExamId,
    RC.CountryRank,
    RC.FirstName,
    RC.LastName,
    RC.ProvinceName,
    RC.AgencyId,
    RC.AgencyName,
    RC.ExamExecutionDate
FROM dbo.ReportCards AS RC
INNER JOIN dbo.Exams AS E
    ON E.Id = RC.ExamId
WHERE
    RC.StudyFieldId = @StudyFieldId
    AND RC.CountryRank < 9
    AND E.YearId = @YearId
    AND E.PackageId = @PackageId
    AND NOT EXISTS
    (
        SELECT 1
        FROM @ExamDates AS D
        WHERE D.PersianExecutionDate = RC.ExamExecutionDate
    )
ORDER BY
    RC.ExamExecutionDate DESC,
    RC.CountryRank;


/*
    Main report query captured results:

    Before:
      ReportCards logical reads: 185,843
      Ranks logical reads:            275
      Exams logical reads:            202
      Total logical reads:         186,320
      CPU time:                       530 ms
      Elapsed time:                    97 ms

    After:
      ReportCards logical reads:       30
      Ranks logical reads:            254
      Exams logical reads:             50
      Total logical reads:            334
      CPU time:                         0 ms (rounded)
      Elapsed time:                    10 ms

    Total logical reads decreased by approximately 99.82%.

    Date lookup stage:
      Original elapsed time: approximately 599 ms
      Rewritten query + supporting index: approximately 3 ms

    The date lookup improvement reflects both the query rewrite
    and the supporting index; it must not be attributed to the
    index alone.
*/
