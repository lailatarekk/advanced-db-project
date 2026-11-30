\echo '--- A.Q1/Q2: plan and cost without index'
EXPLAIN SELECT * FROM played_in WHERE position=1;
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM played_in WHERE position=1;

\echo '--- A.Q3/Q4: plan and cost with index'
CREATE INDEX idx_played_in_position ON played_in(position);
ANALYZE played_in;
EXPLAIN SELECT * FROM played_in WHERE position=1;
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM played_in WHERE position=1;

\echo '--- cleanup'
DROP INDEX idx_played_in_position;