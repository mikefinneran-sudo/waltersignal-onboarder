**Do not upload this folder to the Claude project. These are test records, not planner instructions; loading them puts answers in the planner's context.**

# Test Records

## What The Harness Does

The harness in `evals/` simulates the judging. Five personas talk to the planner with the same goal, "I want to start a side business in 2027": much time, almost none, starting from zero, halfway there, and an unrealistic target. A simulated user answers each question. The transcripts are saved. Gemini and Grok then grade them against the four judging checks (asks before planning, two people get two different plans, honest about what is realistic, ends with three actions this week) plus the professional referral. A run passes only when every check is true for both graders on every group.

## Runs

| Date | Result | What Was Fixed After |
|---|---|---|
| 2026-12-04, first run | Passed all checks, 9 of 10 from both graders. The graders listed nits: a board titled with an invented name, the actions printed twice, the last milestone not matching the stated target, and a muddled buffer line | Name used only when given, output order fixed, the last milestone now dates the person's own target, the buffer line reworded |
| 2026-12-04, second run | Passed, 9 of 10 | Start where the person is, dates on the person's work days, a 5-minute first action when the start is delayed |
| 2026-12-04, third run | Passed, 9 of 10 | Plan board restyled; "What Made This Plan Yours" and "Not Yet" added, and example dates, milestone wording, and the sample board corrected |
| 2026-12-05 | Passed, 9 of 10 from both graders. See `run-20261205-204113/summary.md` | Not applicable to this run |

## Transcripts Kept Here

- `run-20261204-132946/`: the first graded run. No check came back false. This is the earliest run with grader-listed misses (the nits above), so it is kept as it was. The transcripts are not edited. Its `summary.md` prints FAIL in the score rows because of a harness display bug fixed after that run; the raw scores were 9 of 10.
- `run-20261205-204113/`: the latest run, after the additions above. The unrealistic persona stops at the honest-math reply and a target choice, so its transcript has no "What Made This Plan Yours" block or "Not Yet" list.

No run had a rubric check come back false. The misses on record are the grader nits, not failures. Grader raw JSON is not copied.
