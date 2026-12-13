from pathlib import Path
import struct
import subprocess
import sys
import tempfile


def check(path):
    data = path.read_bytes()
    count, = struct.unpack_from("<I", data, 80)
    if count != 20 or len(data) != 84 + 50 * count:
        raise ValueError("Expected 20 binary STL triangles")
    areas = [[0., 0.] for _ in range(3)]
    for i in range(count):
        coords = struct.unpack_from("<9f", data, 96 + 50*i)
        vertices = [coords[j:j+3] for j in (0, 3, 6)]
        a, b, c = vertices
        u = [y-x for x, y in zip(a, b)]
        v = [y-x for x, y in zip(a, c)]
        cross = [u[(j+1)%3]*v[(j+2)%3]-u[(j+2)%3]*v[(j+1)%3] for j in range(3)]
        planes = [(j, side) for j, extent in enumerate((2, 1, 1)) for side in (0, 1)
                  if all(point[j] == side*extent for point in vertices)]
        if len(planes) != 1:
            raise ValueError("Triangle outside an exterior face")
        axis, side = planes[0]
        area = cross[axis]*(2*side-1)/2
        if area <= 0:
            raise ValueError("Degenerate or inward triangle")
        areas[axis][side] += area
    if areas != [[1., 1.], [2., 2.], [2., 2.]]:
        raise ValueError(f"Incorrect exterior face areas: {areas}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "surface.stl"
        run = subprocess.run([*sys.argv[1:], path], check=True, capture_output=True, text=True)
        if "boundary_faces=10 reopened_triangles=20" not in run.stdout:
            raise ValueError(run.stdout)
        check(path)
    print("STL02_PASS boundary_faces=10 triangles=20 area=10")
