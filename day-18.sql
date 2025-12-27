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

with t(subject, last_date, first_date) AS 
(
  select subject, max(quiz_date), min(quiz_date) 
  from daily_quiz_scores
  group by subject
)
select t.subject, d.score as first_score, d1.score as last_score
from t 
join daily_quiz_scores d
  on t.first_date = d.quiz_date and t.subject = d.subject
join daily_quiz_scores d1
  on t.last_date = d1.quiz_date and t.subject = d1.subject
order by t.subject;
