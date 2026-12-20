from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RULES = (ROOT / "rules.md").read_text()
FIRST_WEEK = (ROOT / "reference" / "first-week.md").read_text()
EXAMPLES = (ROOT / "examples.md").read_text()

RULES_PRESENT = [
    "Every person messaged is named by the user, with one reason: how the user knows them and the problem they likely have.",
    "The planner never supplies names.",
    "Each message fits its reason; one shared question is fine, but never bulk or copy-paste cold messages.",
    "Follow up once after about a week, then stop and move to the next name.",
]
FIRST_WEEK_PRESENT = [
    'Name three people, each with one reason, and message them: "What do you pay for, or wish you could pay someone to do, in this area?"',
    'Write the one sentence "I help [who] get [result] for [price]" and five named people who fit, each with one reason',
    "From a list of ten named people, each with one reason, message each for a 15-minute call. Book at least five",
]
EXAMPLES_PRESENT = [
    "message three parents you named, each with a reason:",
    "message ten named local small-business owners for a 15-minute call",
    "message the three podcasters you listed, plus two more you name, each with a reason, and offer a paid test edit.",
]


def test_named_outreach_text_present():
    for sentence in RULES_PRESENT:
        assert sentence in RULES, sentence
    for sentence in FIRST_WEEK_PRESENT:
        assert sentence in FIRST_WEEK, sentence
    for sentence in EXAMPLES_PRESENT:
        assert sentence in EXAMPLES, sentence
    assert "Message three people:" not in FIRST_WEEK
    assert "Message ten people" not in FIRST_WEEK
    assert "message three parents:" not in EXAMPLES
    assert "message ten local small-business owners" not in EXAMPLES
    assert "message five podcasters and" not in EXAMPLES
