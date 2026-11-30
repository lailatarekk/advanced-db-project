CREATE INDEX idx_played_in_position ON played_in(position);
ANALYZE played_in;

SET enable_seqscan = off;
EXPLAIN SELECT * FROM played_in WHERE position=1;

SET enable_bitmapscan = off;
EXPLAIN SELECT * FROM played_in WHERE position=1;

RESET enable_seqscan;
RESET enable_bitmapscan;
DROP INDEX idx_played_in_position;