import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PUBLIC_UNSAFE = re.compile(
    r"(?i)walter" r"signal|cai" r"rn|\bWAL-\d|comp " r"18"
)


def test_public_files_do_not_contain_private_names():
    for path in ROOT.rglob("*"):
        relative = path.relative_to(ROOT)
        if path.suffix not in {".md", ".py", ".html"}:
            continue
        if "tests" in relative.parts or "__pycache__" in relative.parts:
            continue
        match = PUBLIC_UNSAFE.search(path.read_text())
        assert match is None, f"{relative}: {match.group(0)}"
