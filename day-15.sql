-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

select curr.log_date, curr.mischief_score, COALESCE( curr.mischief_score - prev.mischief_score, 0) as score_change
from grinch_mischief_log curr left join grinch_mischief_log prev
on curr.log_date = prev.log_date + INTERVAL '1 day'
order by curr.log_date;
