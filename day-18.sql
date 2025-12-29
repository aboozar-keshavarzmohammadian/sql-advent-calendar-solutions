-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

SELECT subject, quiz_date, score
FROM (SELECT subject, quiz_date, score,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date ASC) AS rn_ASC,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date DESC) AS rn_DESC
FROM daily_quiz_scores)
WHERE rn_ASC = 1 OR rn_DESC = 1
