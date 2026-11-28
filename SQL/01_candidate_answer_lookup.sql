
/*
    Case Study 01: Candidate Answer Lookup

    Scenario:
    A large answer-sheet table is filtered by candidate code.
    Only active records are required.

    Original table size: approximately 9.1 million rows.

    Optimization:
    A filtered nonclustered index supports the candidate lookup
    and the ExamId ordering.

    IMPORTANT:
    Object and column names are anonymized.
    Review the actual schema before applying.
*/

-- Representative query pattern:
SELECT
    A.CandidateExamId,
    A.CandidateCode,
    A.ExamId
FROM dbo.AnswerSheets AS A
INNER JOIN dbo.Exams AS E
    ON E.Id = A.ExamId
WHERE
    A.CandidateCode = @CandidateCode
    AND E.YearId = @YearId
    AND A.IsDeleted = 0
ORDER BY
    A.ExamId;


-- Supporting filtered index:
CREATE NONCLUSTERED INDEX
    IX_AnswerSheets_Candidate_Exam_Active
ON dbo.AnswerSheets
(
    CandidateCode,
    ExamId
)
WHERE IsDeleted = 0;


/*
    Captured results:

    Before:
      AnswerSheets logical reads: 1,001,929
      Exams logical reads:              312
      Total logical reads:        1,002,241
      CPU time:                     3,530 ms
      Elapsed time:                   473 ms

    After:
      AnswerSheets logical reads:        608
      Exams logical reads:               312
      Total logical reads:               920
      CPU time:                           0 ms (rounded)
      Elapsed time:                      43 ms

    The AnswerSheets logical reads decreased by approximately 99.94%.
*/
