import random, sys
import psycopg

# usage: python generate.py <db> <matches> <players_per_match> <pele_count>
db, n_matches, per_match, n_pele = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])

YEAR_MIN, YEAR_MAX = 1990, 2025   # agree on these with the team
ROUNDS = ["32nd", "16th", "quarter_final", "SemiFinal", "Final"]
CHUNK = 50_000                    # matches per COPY batch

random.seed(42)
#choosing pele players
total_players = n_matches * per_match
pele_idx = set(random.sample(range(total_players), n_pele))  # exact count


#connection: no password in string.  (libpq) reads the PGPASSWORD environment variable we set in PowerShell so pass never ends up in repo
conn = psycopg.connect(f"host=localhost dbname={db} user=postgres")  # password from PGPASSWORD

def flush(m_rows, p_rows):
    with conn.cursor() as cur:
        with cur.copy("COPY cup_matches FROM STDIN") as cp:
            cp.write("".join(m_rows))
        with cur.copy("COPY played_in FROM STDIN") as cp:
            cp.write("".join(p_rows))
    conn.commit()

#main loop
m_rows, p_rows = [], []
for mid in range(1, n_matches + 1):
    year = random.randint(YEAR_MIN, YEAR_MAX)
    m_rows.append(f"{mid}\t{random.choice(ROUNDS)}\t{year}\t"
                  f"{random.randint(1, 100000)}\t{random.uniform(0, 10):.1f}\n")
    for i in range(per_match):
        g = (mid - 1) * per_match + i #player's global number
        #Including the match id and counter makes every (mid, name) pair unique, so the pk can't fail.
        #The player's year reuses the match's year variable, which keeps the two tables consistent.
        prefix = "pele" if g in pele_idx else "player"
        p_rows.append(f"{mid}\t{prefix}_{mid}_{i}\t{year}\t{random.randint(1, 11)}\n")
    if mid % CHUNK == 0:
        flush(m_rows, p_rows)
        m_rows, p_rows = [], []
        print(f"{mid:,} matches loaded", flush=True)

if m_rows:
    flush(m_rows, p_rows)
conn.close()
print("done")