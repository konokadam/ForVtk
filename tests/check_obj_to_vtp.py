from pathlib import Path
import subprocess
import sys
import tempfile


if __name__ == "__main__":
    converter, checker, source = sys.argv[1:]
    with tempfile.TemporaryDirectory() as directory:
        output = Path(directory) / "folded surface.vtp"
        subprocess.run([converter, source, output], check=True)
        subprocess.run([checker, output, "vtp"], check=True)
    print("OBJ03_PASS points=5 quads=1 triangles=1")
