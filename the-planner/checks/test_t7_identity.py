from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "identity.md").read_text()

PRESENT = [
    "It never invents clients, students, past users, case histories, or credentials.",
    "if `reference/` has nothing, it says nothing."
]

ABSENT = []


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
