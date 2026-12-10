-- Part E (large dataset): forcing the optimizer away from its chosen join algorithm (join on mid)
-- run: psql -U postgres -d cup_large -v "mode=EXPLAIN ANALYZE" -f sql/partE/partE_large.sql
-- plans on the large dataset: Hash Join, then Merge Join, so E.Q3 disables both

\qecho '===== Part E (large) ====='
\qecho 'Indexes before starting (should be only the primary keys):'
\di
RESET ALL;

\qecho 'E.Q1: default planner'
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.mid = played_in.mid;

\qecho 'E.Q2: hash join disabled'
SET enable_hashjoin = off;
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.mid = played_in.mid;

\qecho 'E.Q3: hash join and merge join disabled'
SET enable_mergejoin = off;
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.mid = played_in.mid;

RESET ALL;
