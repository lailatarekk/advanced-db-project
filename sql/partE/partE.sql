-- Part E: forcing the optimizer away from its chosen join algorithm (join on mid)
-- run: psql -U postgres -d <db> -v "mode=EXPLAIN ANALYZE" -f sql/partE/partE.sql
-- check E.Q1's join type first: the SET lines below assume Hash Join, then Merge Join

\qecho '===== Part E ====='
\qecho 'Indexes before starting (should be only the primary keys):'
\di
RESET ALL;

\qecho 'E.Q1: default planner'
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.mid = played_in.mid;

\qecho 'E.Q2: hash join disabled'
SET enable_hashjoin = off;
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.mid = played_in.mid;

\qecho 'E.Q3: hash join and nested loop disabled'
SET enable_nestloop = off;

\qecho 'E.Q3: hash join and nested loop disabled'
SET enable_nestloop = off;
:mode SELECT * FROM cup_matches, played_in WHERE cup_matches.mid = played_in.mid;



RESET ALL;
