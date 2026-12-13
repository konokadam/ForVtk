import math
import subprocess
import sys

run = subprocess.run(sys.argv[1:], check=True, capture_output=True, text=True)
values = {}
for line in run.stdout.splitlines():
    label, sep, value = line.partition("=")
    if sep:
        values[label.strip()] = float(value)

expected = {"Area": 2, "Area-weighted pressure": 5, "Flux (+Z)": 4, "Flux (-Z)": -4}
for label, target in expected.items():
    if not math.isclose(values[label], target, abs_tol=1e-6):
        raise ValueError(f"{label}: expected {target}, got {values[label]}")
print("INTEGRAL02_PASS area=2 weighted_pressure=5 forward_flux=4 reverse_flux=-4")
