-- Part D: impact of indexes on joins (join on year)
-- run: psql -U postgres -d <db> -v "mode=EXPLAIN ANALYZE" -f sql/partD/partD.sql
-- large dataset: use -v "mode=EXPLAIN" (the join is too big to actually run)

\qecho '===== Part D ====='
\qecho 'Indexes before starting (should be only the primary keys):'
\di
RESET ALL;

\qecho 'D.Q1: no index on year'
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.year = played_in.year;

\qecho 'D.Q2: index on cup_matches.year'
CREATE INDEX idx_cm_year ON cup_matches(year);
ANALYZE cup_matches;
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.year = played_in.year;

\qecho 'D.Q4: indexes on cup_matches.year and played_in.year'
CREATE INDEX idx_pi_year ON played_in(year);
ANALYZE played_in;
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.year = played_in.year;

\qecho 'Cleanup: dropping Part D indexes before Part E'
DROP INDEX idx_cm_year;
DROP INDEX idx_pi_year;
