from pathlib import Path
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET


if __name__ == "__main__":
    converter, checker, source = sys.argv[1:4]
    mode = sys.argv[4] if len(sys.argv) == 5 else "vtp"
    with tempfile.TemporaryDirectory() as directory:
        output = Path(directory) / "textured.vtp"
        subprocess.run([converter, source, output], check=True)
        point_data = ET.parse(output).find("./PolyData/Piece/PointData")
        if point_data is None:
            raise ValueError("Missing VTP point data")
        normals = point_data.attrib["Normals"]
        uv = point_data.attrib["TCoords"]
        subprocess.run([checker, output, mode, normals, uv], check=True)
    if mode == "vtp":
        print("OBJ04_PASS vertices=5 normal_components=15 uv_components=10")
