-- SQLite. Synthetic whole dollars. Each row is one incoming claim allocation.
-- bank_total and prior_post are constant for each incoming batch.
WITH lines(batch, claim, bank_total, advice, proposed, prior_post) AS (
 VALUES (8042,8042,1240,480,540,0),(8042,8043,1240,360,300,0),
 (8042,8044,1240,400,400,0),(8051,8051,900,NULL,350,0),
 (8051,8052,900,NULL,550,0),(8063,8063,650,210,210,1),(8063,8064,650,440,440,1)
), checks AS (
 SELECT batch, SUM(proposed)-MAX(bank_total) AS bank_gap,
 COUNT(*)-COUNT(advice) AS unknown_lines, MAX(prior_post) AS repeated,
 SUM(CASE WHEN proposed<>advice THEN 1 ELSE 0 END) AS known_errors
 FROM lines GROUP BY batch
)
SELECT *, CASE WHEN repeated=1 THEN 'quarantine'
 WHEN unknown_lines>0 THEN 'request advice'
 WHEN bank_gap<>0 OR known_errors>0 THEN 'review split'
 ELSE 'biller sign-off' END AS route FROM checks ORDER BY batch;
