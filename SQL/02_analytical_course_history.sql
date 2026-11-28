
/*
    Case Study 02: Analytical Course History

    Scenario:
    Retrieve a candidate's analytical course records up to
    a specified exam execution date.

    Original table size: approximately 39.6 million rows.

    Optimization:
    Composite index on CandidateCode and ExamExecutionDate,
    with ExamId included to support the query.
    
    IMPORTANT:
    In the original environment, ExamExecutionDate was
    nvarchar(20). String-based date comparisons are safe only
    when the stored format is consistently sortable.
    Prefer a native date/datetime type when feasible.
*/

-- Representative query pattern:
SELECT
    AC.CandidateCode,
    AC.ExamExecutionDate,
    AC.ExamId
FROM dbo.AnalyticalCourses AS AC
WHERE
    AC.CandidateCode = @CandidateCode
    AND AC.ExamExecutionDate <= @ExamDate;


-- Supporting covering index:
CREATE NONCLUSTERED INDEX
    IX_AnalyticalCourses_Candidate_Date
ON dbo.AnalyticalCourses
(
    CandidateCode,
    ExamExecutionDate
)
INCLUDE
(
    ExamId
);


/*
    Captured results:

    Before:
      AnalyticalCourses logical reads: 134,238
      Exams logical reads:               1,500
      Total logical reads:              135,738
      CPU time:                          1,470 ms
      Elapsed time:                        212 ms

    After:
      AnalyticalCourses logical reads:   2,837
      Exams logical reads:                  42
      Total logical reads:                2,879
      CPU time:                             15 ms
      Elapsed time:                         20 ms

    Total logical reads decreased by approximately 97.88%.
*/
