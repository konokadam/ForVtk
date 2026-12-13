import csv
import math
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


def run_case(exe, work, steps, summary, expected):
    pvd = work / "series.pvd"
    entries = [f'    <DataSet timestep="{time}" part="0" file="step{index}.vtu"/>'
               for time, index in steps]
    pvd.write_text('<VTKFile type="Collection">\n  <Collection>\n' + '\n'.join(entries)
                   + '\n  </Collection>\n</VTKFile>\n', encoding="ascii")
    subprocess.run([exe, pvd, work / "history.csv", summary], check=True)
    with summary.open(newline="") as stream:
        row, = csv.DictReader(stream)
    for key, target in zip(("valid_samples", "minimum", "maximum", "valid_duration", "time_mean"), expected):
        actual = row[key].strip()
        if target is None:
            if actual:
                raise ValueError(f"Expected empty {key}: {row}")
        elif not math.isclose(float(actual), target, rel_tol=1e-10, abs_tol=1e-10):
            raise ValueError(f"Wrong {key}: {row}")


if __name__ == "__main__":
    exe, fixtures, output = sys.argv[1:]
    with tempfile.TemporaryDirectory() as directory:
        work = Path(directory)
        for index in range(3):
            shutil.copyfile(Path(fixtures) / f"step{index}.vtu", work / f"step{index}.vtu")
        run_case(exe, work, [(0, 2)], work / "empty.csv", (0, None, None, 0, None))
        run_case(exe, work, [(0, 0), (1, 2), (2, 1)], work / "isolated.csv", (2, 2.5, 3.5, 0, None))
        # Valid intervals [0,.5], [3,4], [4,6] contribute 1.5 + 3 + 5.
        run_case(exe, work, [(0, 0), (.5, 1), (2, 2), (3, 1), (4, 0), (6, 0)],
                 Path(output), (5, 2.5, 3.5, 3.5, 9.5/3.5))
    print("TIME02_PASS cases=3 valid_duration=3.5 mean=2.714286")
