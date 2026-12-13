import csv
import math
from pathlib import Path
import subprocess
import sys

exe, collection, output = sys.argv[1:]
subprocess.run([exe, collection, output], check=True)
with Path(output).open(newline="") as stream:
    rows = list(csv.DictReader(stream))
if len(rows) != 3:
    raise ValueError("Expected three physical time steps")
for row, time, value in zip(rows, (0, 0.5, 2), (2.5, 3.5, None)):
    if float(row["time"]) != time:
        raise ValueError(f"Wrong time: {row}")
    if value is None:
        if row["valid"] != "0" or row["temperature"].strip():
            raise ValueError(f"Expected exterior probe: {row}")
    elif row["valid"] != "1" or not math.isclose(float(row["temperature"]), value, abs_tol=1e-7):
        raise ValueError(f"Incorrect sample: {row}")
print("TIME01_PASS steps=3 valid=2 outside=1")
