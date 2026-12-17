from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "rules.md").read_text()

PRESENT = [
    "### The Gate",
    "A required question is never skipped because the person seemed not to need it.",
    "No hours: plan at 3 hours a week and say so.",
    "Offer two named candidate offers built from question 4, each with a starting price",
    "Do not invent a target. The plan stops at the first paying customer"
]

ABSENT = []


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
