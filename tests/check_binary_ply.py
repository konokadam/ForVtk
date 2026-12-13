"""Independent binary PLY check for the colored_patch fixture."""
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

VERTICES = [(0, 0, 0, 255, 0, 0), (1, 0, 0, 0, 255, 0),
            (1, 1, 0, 0, 0, 255), (0, 1, 0, 128, 129, 130)]
FACES = [(0, 1, 2), (0, 2, 3)]


def check(path):
    with path.open("rb") as stream:
        if stream.readline().strip() != b"ply":
            raise ValueError("Missing PLY signature")
        fields = {}
        endian = None
        names = []
        for line in stream:
            words = line.decode("ascii").split()
            if not words or words[0] in ("comment", "obj_info"):
                continue
            if words == ["end_header"]:
                break
            if words[0] == "format" and words[2:] == ["1.0"]:
                endian = {"binary_little_endian": "<", "binary_big_endian": ">"}[words[1]]
            elif words[0] == "element":
                name = words[1]
                names.append((name, int(words[2])))
                fields[name] = []
            elif words[0] == "property":
                fields[name].append(words[1:])
            else:
                raise ValueError(f"Unexpected header entry {words}")
        else:
            raise ValueError("Incomplete PLY header")
        if endian is None or names != [("vertex", 4), ("face", 2)]:
            raise ValueError("Unexpected encoding or elements")
        types = {"float": "f", "float32": "f", "uchar": "B", "uint8": "B"}
        vertex = struct.Struct(endian + "".join(types[t] for t, _ in fields["vertex"]))
        labels = [label for _, label in fields["vertex"]]
        for expected in VERTICES:
            values = dict(zip(labels, vertex.unpack(stream.read(vertex.size))))
            if tuple(values[k] for k in ("x", "y", "z", "red", "green", "blue")) != expected:
                raise ValueError(f"Incorrect vertex or color: {values}")
        if fields["face"] not in ([["list", "uchar", "int", "vertex_indices"]],
                                   [["list", "uchar", "int", "vertex_index"]]):
            raise ValueError(f"Unexpected face schema: {fields['face']}")
        face = struct.Struct(endian + "Biii")
        for expected in FACES:
            if face.unpack(stream.read(face.size)) != (3, *expected):
                raise ValueError("Incorrect triangle connectivity")
        if stream.read(1):
            raise ValueError("Unexpected bytes after faces")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "surface.ply"
        subprocess.run([*sys.argv[1:], path], check=True)
        check(path)
    print("PLY02_PASS vertices=4 rgb_channels=12 triangles=2")
