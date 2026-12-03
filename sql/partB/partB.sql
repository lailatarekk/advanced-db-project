\qecho '=== B.Q1 / B.Q2: before index ==='
EXPLAIN SELECT * FROM played_in WHERE name LIKE '%pele%';
EXPLAIN ANALYZE SELECT * FROM played_in WHERE name LIKE '%pele%';

\qecho '=== B.Q3 / B.Q4: after index ==='
CREATE INDEX idx_played_in_name ON played_in(name);
ANALYZE played_in;
EXPLAIN SELECT * FROM played_in WHERE name LIKE '%pele%';
EXPLAIN ANALYZE SELECT * FROM played_in WHERE name LIKE '%pele%';

DROP INDEX idx_played_in_name;