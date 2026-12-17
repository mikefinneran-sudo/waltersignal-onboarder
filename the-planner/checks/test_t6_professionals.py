from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "reference/professionals.md").read_text()

PRESENT = [
    "## Outside The United States",
    "The tax rows above are United States rules (IRS).",
    "United Kingdom, HM Revenue and Customs (gov.uk)"
]

ABSENT = []


def test_required_text_present():
    for s in PRESENT:
        assert s in TEXT, s


def test_old_text_removed():
    for s in ABSENT:
        assert s not in TEXT, s
