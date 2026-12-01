"""Run every `-- Q<n>` SQL block in README.md against data/schema.sql (SQLite)
and compare with tests/expected.json.

Usage:
    python3 tests/run_tests.py            # check all answers
    python3 tests/run_tests.py --print    # print actual results as JSON
"""
import json
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BLOCK = re.compile(r"```sql\n-- (Q\d+)\n(.*?)```", re.S)


def load_queries():
    text = (ROOT / "README.md").read_text(encoding="utf-8")
    return {qid: sql for qid, sql in BLOCK.findall(text)}


def run(sql):
    con = sqlite3.connect(":memory:")
    con.executescript((ROOT / "data" / "schema.sql").read_text(encoding="utf-8"))
    rows = con.execute(sql).fetchall()
    con.close()
    return [list(r) for r in rows]


def main():
    queries = load_queries()
    actual = {qid: run(sql) for qid, sql in queries.items()}
    if "--print" in sys.argv:
        print(json.dumps(actual, indent=1))
        return 0
    expected = json.loads((ROOT / "tests" / "expected.json").read_text(encoding="utf-8"))
    failures = 0
    for qid in sorted(set(expected) | set(actual), key=lambda q: int(q[1:])):
        if qid not in actual:
            print(f"MISSING query {qid}")
            failures += 1
        elif qid not in expected:
            print(f"MISSING expected result for {qid}")
            failures += 1
        elif actual[qid] != expected[qid]:
            print(f"FAIL {qid}\n  expected {expected[qid]}\n  actual   {actual[qid]}")
            failures += 1
    print(f"{len(actual) - failures}/{len(actual)} queries passed (SQLite {sqlite3.sqlite_version})")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
