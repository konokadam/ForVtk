"""Verify both STL encodings independently of the VTK reader."""
import math
from pathlib import Path
import struct
import subprocess
import sys
import tempfile


def ascii_faces(path):
    vertices = []
    for line in path.read_text(encoding="ascii").splitlines():
        fields = line.split()
        if fields[:1] == ["vertex"]:
            vertices.append(tuple(map(float, fields[1:])))
    if len(vertices) != 18:
        raise ValueError(f"{path}: expected six triangles")
    return [vertices[i:i + 3] for i in range(0, len(vertices), 3)]


def binary_faces(path):
    data = path.read_bytes()
    count, = struct.unpack_from("<I", data, 80)
    if count != 6 or len(data) != 84 + 50 * count:
        raise ValueError(f"{path}: unexpected binary STL size or facet count")
    faces = []
    for i in range(count):
        coords = struct.unpack_from("<9f", data, 84 + 50 * i + 12)
        faces.append([coords[j:j + 3] for j in (0, 3, 6)])
    return faces


def verify(expected, actual):
    remaining = list(expected)
    for face in actual:
        for index, ref in enumerate(remaining):
            # Cyclic permutations preserve winding. Reversing any face must fail.
            if any(all(math.dist(face[k], ref[(k + offset) % 3]) <= 1e-6
                       for k in range(3)) for offset in range(3)):
                remaining.pop(index)
                break
        else:
            raise ValueError(f"Unexpected triangle or reversed winding: {face}")
    if remaining:
        raise ValueError(f"Missing triangles: {remaining}")


def main():
    exe, fixture = (Path(arg).resolve() for arg in sys.argv[1:])
    expected = ascii_faces(fixture)
    with tempfile.TemporaryDirectory() as scratch:
        work = Path(scratch)
        source = fixture
        for prefix in ("from_ascii", "from_binary"):
            subprocess.run([exe, source, work / prefix, "--no-gui"], check=True)
            verify(expected, ascii_faces(work / f"{prefix}_ascii.stl"))
            source = work / f"{prefix}_binary.stl"
            verify(expected, binary_faces(source))
    print("STL_ROUNDTRIP_PASS inputs=2 outputs=4 faces=6")


if __name__ == "__main__":
    main()
