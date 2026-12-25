# Rejects rows with missing or non-binary values before simulation
import csv
import sys

fields = ["reset", "enable", "input_a", "input_b", "expected_output"]

with open(sys.argv[1], newline="") as f:
    rows = list(csv.DictReader(line for line in f if not line.startswith("#")))

bad = 0
for row in rows:
    for name in fields:
        value = (row[name] or "").strip()
        if value not in ("0", "1"):
            reason = "missing" if value == "" else "not 0 or 1"
            print(f"{row['case_id']}: REJECTED, {name} is {reason} ({value!r})")
            bad += 1

if not rows:
    print("REJECTED, no data rows")
    bad += 1
if bad == 0:
    print(f"OK, {len(rows)} rows accepted")
sys.exit(1 if bad else 0)
