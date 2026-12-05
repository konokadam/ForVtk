"""Inventory explicit non-central numeric kinds; detect new occurrences."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import sys

KIND = r'(?:c_(?:double|float|int\w*|long\w*|short|signed_char|size_t)|real(?:32|64|128)|int(?:8|16|32|64))'
PATTERN = re.compile(r'\b(?:real|integer)\s*\(\s*(?:kind\s*=\s*)?(?:'+KIND+r'|\d+)\s*\)|\bdouble\s+precision\b|\b\d+(?:\.\d*)?(?:[ed][+-]?\d+)?_'+KIND+r'\b', re.I)
TOKEN = re.compile(r"'([^']|'')*'|\"([^\"]|\"\")*\"|!.*$")


def scan(root):
    counts = Counter()
    files = 0
    for folder in ('src', 'examples', 'tests'):
        if not (root / folder).is_dir():
            raise ValueError(f'Missing directory: {folder}')
        for path in sorted((root / folder).rglob('*.f90')):
            files += 1
            for line in path.read_text(encoding='utf-8-sig').splitlines():
                code = TOKEN.sub(' ', line)
                if PATTERN.search(code):
                    key = (path.relative_to(root).as_posix(), ' '.join(code.lower().split()))
                    counts[key] += 1
    return files, counts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--baseline', type=Path)
    parser.add_argument('--write-baseline', action='store_true')
    args = parser.parse_args()
    baseline = args.baseline or args.root / 'tools' / 'precision_baseline.json'
    files, current = scan(args.root)
    if args.write_baseline:
        baseline.parent.mkdir(parents=True, exist_ok=True)
        baseline.write_text(json.dumps([[*k, v] for k, v in sorted(current.items())], indent=2)+'\n', encoding='utf-8')
        print(f'BASELINE_WRITTEN files={files} occurrences={sum(current.values())}')
        return 0
    old = Counter({(p, s): n for p, s, n in json.loads(baseline.read_text(encoding='utf-8'))})
    added = current - old
    removed = old - current
    for (path, line), count in sorted(added.items()):
        print(f'NEW {path}: {line} (x{count})')
    print(f'PRECISION_AUDIT_{"FAIL" if added else "PASS"} files={files} occurrences={sum(current.values())} new={sum(added.values())} removed={sum(removed.values())}')
    return int(bool(added))


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (OSError, ValueError) as exc:
        print(f'PRECISION_AUDIT_ERROR: {exc}', file=sys.stderr)
        sys.exit(2)
