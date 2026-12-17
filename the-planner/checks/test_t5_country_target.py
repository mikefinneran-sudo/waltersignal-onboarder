from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "rules.md").read_text()

PRESENT = [
    "The tax figures in `reference/professionals.md` are United States figures.",
    "A local tax professional can tell you yours.",
    "If the person has no target, the last milestone is the first paying customer."
]

ABSENT = []


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
