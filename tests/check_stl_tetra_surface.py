"""Compare the binary STL to the six oriented exterior faces of tetra_pair.vtu."""
from collections import Counter
from pathlib import Path
import struct
import subprocess
import sys
import tempfile

POINTS = [(0, 0, 0), (3, 0, 0), (0, 2, 0), (1, 1, 2), (1, 1, -1)]
FACES = [(0, 1, 3), (1, 2, 3), (2, 0, 3), (1, 0, 4), (2, 1, 4), (0, 2, 4)]


def oriented_key(face):
    """Allow any starting vertex while preserving the winding direction."""
    return min(face, face[1:] + face[:1], face[2:] + face[:2])


def check(data):
    if len(data) != 84 + 6 * 50 or struct.unpack_from("<I", data, 80)[0] != 6:
        raise ValueError("Expected six binary STL records")
    actual = Counter()
    for index in range(6):
        xyz = struct.unpack_from("<9f", data, 96 + 50 * index)
        face = tuple(POINTS.index(xyz[i:i+3]) for i in (0, 3, 6))
        actual[oriented_key(face)] += 1
    if actual != Counter(map(oriented_key, FACES)):
        raise ValueError(f"Unexpected oriented surface faces: {actual}")


def main(executable, mesh):
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "surface.stl"
        result = subprocess.run([executable, mesh, path], check=True, capture_output=True, text=True)
        if "boundary_faces=6 reopened_triangles=6" not in result.stdout:
            raise ValueError(result.stdout)
        check(path.read_bytes())
    print("STL04_PASS tetrahedra=2 exterior_triangles=6 shared_faces_exported=0")


if __name__ == "__main__":
    main(*sys.argv[1:])
