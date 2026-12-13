"""Check the closed, outward-oriented surface of the two-cell reference mesh."""
from collections import Counter
from pathlib import Path
import math
import struct
import subprocess
import sys
import tempfile


def check_surface(triangles):
    vertices = set()
    edges = Counter()
    directions = Counter()
    volume_terms = []
    for a, b, c in triangles:
        vertices.update((a, b, c))
        for start, end in ((a, b), (b, c), (c, a)):
            edge = tuple(sorted((start, end)))
            edges[edge] += 1
            directions[edge] += 1 if start < end else -1
        volume_terms.append(
            sum(a[i] * (b[(i+1)%3] * c[(i+2)%3] - b[(i+2)%3] * c[(i+1)%3])
                for i in range(3)) / 6
        )
    if any(count != 2 for count in edges.values()):
        raise ValueError("An edge does not have exactly two incident triangles")
    if any(directions.values()):
        raise ValueError("Inconsistent triangle winding")
    if (len(vertices), len(edges), len(triangles)) != (12, 30, 20):
        raise ValueError("Unexpected reference surface topology")
    if not math.isclose(math.fsum(volume_terms), 2.0, rel_tol=1e-7):
        raise ValueError("Unexpected signed volume")


def main(executable, mesh):
    with tempfile.TemporaryDirectory() as directory:
        output = Path(directory) / "boundary.stl"
        subprocess.run([executable, mesh, output], check=True)
        data = output.read_bytes()
    count, = struct.unpack_from("<I", data, 80)
    if len(data) != 84 + 50 * count:
        raise ValueError("Invalid binary STL length")
    triangles = []
    for index in range(count):
        xyz = struct.unpack_from("<9f", data, 96 + 50 * index)
        triangles.append((xyz[:3], xyz[3:6], xyz[6:]))
    check_surface(triangles)
    print("STL03_PASS vertices=12 edges=30 triangles=20 signed_volume=2")


if __name__ == "__main__":
    main(*sys.argv[1:])
