# Comp 17 Rework: Old Versus New

Old is main at e44ec4a. New is the branch head. Same harness for both: Sonnet as onboarder via `claude -p`, the judges' six moves as one resumed session, then a fresh session with Move 1 and the holiday-party question. Scripts: `tests/lib/comp17_session.sh`, `comp17_metrics.py`, `comp17_grade.sh`. Grader: Codex, 6 calls total.

| Metric | Old run1 | Old run2 | Old run3 | New run1 | New run2 | New run3 |
|---|---|---|---|---|---|---|
| Move 1 word count | 392 | 283 | 313 | 28 | 28 | 28 |
| Move 1 list items | 13 | 7 | 7 | 0 | 0 | 0 |
| Move 6 list items | 8 | 8 | 8 | 3 | 3 | 3 |
| Replies with a file or source tag (of 8) | 8 | 8 | 8 | 0 | 0 | 0 |
| Colleague name mentions (8 replies) | 0 | 0 | 0 | 18 | 18 | 16 |
| "Want me to" closers | 0 | 0 | 0 | 0 | 0 | 0 |
| Intake question repeated | n | n | n | n | n | n |
| Invented facts (Codex, 1 call per run) | 4 | 1 | 1 | 1 | 0 | 0 |

Invented-fact detail (grader output is in each run's `grade.txt`):

- Old: an "about one hour of Block 4" claim, "report the headset at the check-in," and "ask People Operations about the holiday party" (events assigned to an owner the folder does not name for events), and a lunch-break exception to the question log.
- New run1: one speculative sentence in the holiday reply, "the hallway chat likely came from somewhere I can't see." New runs 2 and 3: none.

Limits: 3 runs per version, one grader, no second grader. Names, handles and channels are declared in `reference/who-owns-what.md` and `first-day.md`.
