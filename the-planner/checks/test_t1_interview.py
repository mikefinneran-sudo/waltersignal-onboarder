from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "rules.md").read_text()

PRESENT = [
    "which country do you live in",
    "2. Offer: \"What skill or product would you sell",
    "what equipment or software do you already own for this",
    "Does anyone at home depend on this money",
    "It is fine to have no target yet.",
    "Reorder once. If an answer makes a later question the most important one"
]

ABSENT = [
    "2. Idea: \"What is the business idea"
]


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
