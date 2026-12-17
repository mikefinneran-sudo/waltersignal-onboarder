from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "rules.md").read_text()

PRESENT = [
    "- Missed week: ask \"What got in the way?\" first and wait for the answer before changing any date.",
    "Lost interest or doubt about the offer: keep the hours, shrink the next action to 10 minutes"
]

ABSENT = [
    "- Missed week: shrink, do not restart."
]


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
