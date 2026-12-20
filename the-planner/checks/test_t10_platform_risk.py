from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TEXT = (ROOT / "reference" / "why-people-quit.md").read_text()
RULES = (ROOT / "rules.md").read_text()

PRESENT = [
    "Building the business on one vendor's platform that changes or shuts down",
    "Mem, a hosted notes app, announced it shuts down January 15, 2027 (https://get.mem.ai/pricing, VERIFIED 2026-12-20)",
    "Keep the customer list and files in something the person owns and can export; avoid building on one vendor's beta or invite-only platform",
    "Trusting a platform seller's, course seller's, or influencer's income or success claims",
    "Pattern, no source",
    "Treat the claims as unproven until an independent source confirms them",
]


def test_platform_risk_text_present():
    for sentence in PRESENT:
        assert sentence in TEXT, sentence
    assert "If the offer depends on one vendor's platform" in RULES
