\echo '=== C.Q1 / C.Q2: before index ==='
EXPLAIN SELECT * FROM cup_matches WHERE rating*3 > 20;
EXPLAIN ANALYZE SELECT * FROM cup_matches WHERE rating*3 > 20;

\echo '=== C.Q3 / C.Q4: after index ==='
CREATE INDEX idx_cup_matches_rating ON cup_matches(rating);
ANALYZE cup_matches;
EXPLAIN SELECT * FROM cup_matches WHERE rating*3 > 20;
EXPLAIN ANALYZE SELECT * FROM cup_matches WHERE rating*3 > 20;

DROP INDEX idx_cup_matches_rating;