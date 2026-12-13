import csv
import math
from pathlib import Path
import subprocess
import sys
import tempfile


def verify(rows):
    if len(rows) != 11:
        raise ValueError("Expected 11 sample positions")
    for i, row in enumerate(rows):
        x = (i - 1) / 4
        actual = [float(row[key]) for key in ("x", "y", "z", "distance")]
        expected = (x, x / 4, x / 4, (x + .25) * math.sqrt(1.125))
        if not all(math.isclose(a, b, abs_tol=1e-7) for a, b in zip(actual, expected)):
            raise ValueError(f"Incorrect sample position or distance at row {i}")
        if 0 <= x <= 2:
            if row["valid"] != "1" or not math.isclose(float(row["temperature"]), 2.25*x, abs_tol=1e-7):
                raise ValueError(f"Incorrect interpolated temperature at row {i}")
        elif row["valid"] != "0" or row["temperature"].strip():
            raise ValueError(f"Incorrect exterior sample at row {i}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "profile.csv"
        subprocess.run([sys.argv[1], sys.argv[2], path], check=True)
        with path.open(newline="") as stream:
            verify(list(csv.DictReader(stream)))
    print("PROBE_PROFILE_PASS samples=11 valid=9 outside=2")
