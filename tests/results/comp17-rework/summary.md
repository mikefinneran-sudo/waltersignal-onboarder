# Comp 17 Rework: Old Versus New

Old is main at e44ec4a. New is the branch head after the gap-reply fix (rules.md step 5). Same harness for both: Sonnet as onboarder via `claude -p`, the judges' six moves as one resumed session, then a fresh session with Move 1 and the holiday-party question. Scripts: `tests/lib/comp17_session.sh`, `comp17_metrics.py`, `comp17_grade.sh`. Grader: Codex, 9 calls total (6 first round, 3 after the fix). The new runs were redone after the fix; old runs are unchanged.

| Metric | Old run1 | Old run2 | Old run3 | New run1 | New run2 | New run3 |
|---|---|---|---|---|---|---|
| Move 1 word count | 392 | 283 | 313 | 28 | 28 | 28 |
| Move 1 list items | 13 | 7 | 7 | 0 | 0 | 0 |
| Move 6 list items | 8 | 8 | 8 | 3 | 3 | 3 |
| Replies with a file or source tag (of 8) | 8 | 8 | 8 | 0 | 0 | 0 |
| Colleague name mentions (8 replies) | 0 | 0 | 0 | 16 | 13 | 15 |
| "Want me to" closers | 0 | 0 | 0 | 0 | 0 | 0 |
| Intake question repeated | n | n | n | n | n | n |
| Gap replies / gap replies past the question-log line | 2 / 2 | 3 / 2 | 3 / 2 | 3 / 0 | 3 / 0 | 3 / 0 |
| Invented facts (Codex, 1 call per run) | 4 | 1 | 1 | 0 | 0 | 0 |

Invented-fact detail (grader output is in each run's `grade.txt`):

- Old: an "about one hour of Block 4" claim, "report the headset at the check-in," the holiday party assigned to People Operations, and a lunch-break exception to the question log.
- New: none in all three runs. The earlier version had one speculative holiday sentence; step 5 removed it.

"Past the question-log line" is deterministic: any text after the sentence naming the question log in a reply that says "isn't in my notes".

Limits: 3 runs per version, one grader.
