from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "rules.md").read_text()

PRESENT = [
    "The offer is part of the plan, never homework.",
    "quote the matching figure from `reference/timeline.md` first, with its source name",
    "2. Quote the median income figure from `reference/timeline.md` with its source name first."
]

ABSENT = [
    "Give the range and name what is unknown, using `reference/timeline.md`.",
    "2. Show the math from `reference/timeline.md` and `reference/milestones.md`"
]


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
