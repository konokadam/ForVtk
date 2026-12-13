"""Verify the ASCII encoding and records of the colored patch fixture."""
from pathlib import Path
import subprocess
import sys
import tempfile

from check_binary_ply import FACES, VERTICES


def check(path):
    with path.open(encoding="ascii") as stream:
        if stream.readline().strip() != "ply" or stream.readline().split() != ["format", "ascii", "1.0"]:
            raise ValueError("Expected ASCII PLY 1.0")
        declarations = []
        for line in stream:
            words = line.split()
            if words == ["end_header"]:
                break
            if words and words[0] not in ("comment", "obj_info"):
                declarations.append(words)
        else:
            raise ValueError("Incomplete header")

        expected = [["element", "vertex", "4"]]
        expected += [["property", "float", name] for name in ("x", "y", "z")]
        expected += [["property", "uchar", name] for name in ("red", "green", "blue")]
        expected += [["element", "face", "2"]]
        if declarations[:-1] != expected or declarations[-1] not in (
            ["property", "list", "uchar", "int", "vertex_indices"],
            ["property", "list", "uchar", "int", "vertex_index"],
        ):
            raise ValueError(f"Unexpected fixture schema: {declarations}")
        for vertex in VERTICES:
            fields = stream.readline().split()
            values = tuple(map(float, fields[:3])) + tuple(map(int, fields[3:]))
            if values != vertex:
                raise ValueError(f"Unexpected vertex: {values}")
        for face in FACES:
            if tuple(map(int, stream.readline().split())) != (3, *face):
                raise ValueError("Incorrect triangle connectivity")
        if stream.read().strip():
            raise ValueError("Unexpected trailing records")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "patch.ply"
        subprocess.run([*sys.argv[1:], path, "ascii"], check=True)
        check(path)
    print("PLY04_PASS encoding=ascii vertices=4 rgb_channels=12 triangles=2")
