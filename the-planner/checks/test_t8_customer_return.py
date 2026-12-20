from pathlib import Path

TEXT = (Path(__file__).resolve().parents[1] / "rules.md").read_text()

PRESENT = [
    "For an offer sold to a business, state in one line what the customer gains in a year: money saved or earned, or hours saved times an hourly value stated in the person's answers.",
    "Check that the gain is at least twice the yearly price (a rule of thumb; the price per job times the jobs one customer would buy in a year).",
    "If it is not, lower the price or narrow the offer; never inflate the gain. If a lower price puts the person's target out of reach, apply Rule 4.",
    "If the answers do not give what the customer gains, ask once; this is a permitted extra question beyond the eight in Rule 1. If the person still cannot say, skip the line, say why, and make one first-week action ask each customer what the problem costs them.",
    "For an offer sold to a business, add the Rule 2 return line directly under the summary.",
]


def test_customer_return_text_present():
    for sentence in PRESENT:
        assert sentence in TEXT, sentence
