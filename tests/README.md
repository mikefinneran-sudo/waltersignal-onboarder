# Tests

This folder tests whether the onboarder does what the contest asks: it answers from the folder,
never invents an answer, routes what it cannot answer to the right title, and paces the day.

## How the Test Works

1. **Build the prompt.** `lib/build_prompt.sh` turns the folder into the system prompt a Claude
   project would see: `identity.md` and `rules.md` as instructions, then every knowledge file.
2. **Ask a new-hire question.** `lib/ask.sh` sends one question from `questions.tsv` to the
   onboarder (Sonnet). Each call runs in an empty directory, with no settings files and no tools,
   so nothing outside the folder can reach the model.
3. **Grade it blind.** `lib/grade.sh` gives a separate grader (Opus) the full folder as ground
   truth, the question, the reply, and a PASS or FAIL criterion for the question's category.
   Every category fails on any fact that is not in the folder.
4. **Play a full day.** `lib/convo.sh` plays the eight turns in `conversation.txt` as one
   resumed conversation, then grades every turn.
5. **Score it.** `lib/score.sh` counts passes by category.

Every question is asked three times, because the same question can get a different answer.

## Cost Controls

The graders (codex, gemini, grok) run on weekly subscription limits, so the harness is cheap by default.

| Setting | Effect |
|---|---|
| `CAP=60` | Maximum calls per grader per invocation. `CAP_<grader>` (for example `CAP_grok=20`) overrides it for one grader. Enforced in `lib/llm.sh` through a ledger of marker files in `results/<label>/.calls/<UTC timestamp>/`, so parallel jobs cannot exceed it. A capped call exits 3 and shows up as UNGRADED or ERR. Calling `llm.sh` directly (no ledger) has no cap. |
| plan check | Before any model call, `run.sh` and `quality.sh` print `grader <g>: planned <P> calls, cap <C>`. If any plan exceeds its cap they print `ABORT: planned calls exceed cap` and exit non-zero. |
| `FORCE=1` | Run anyway; `llm.sh` still stops each grader at its cap. |
| `DRY_RUN=1` | Build the prompt, print the plan (per-grader counts, onboarder calls, units or questions to grade) and exit 0 with zero grader and zero `claude` calls. |
| `SAMPLE=5` | `run.sh` asks this many questions (`all` asks every one). The pick is stratified: every category present (T, A, P, C, R) gets one before any gets a second; if `SAMPLE` is below the category count it takes the first categories in the order T, A, P, C, R. Deterministic for a given `SEED` (default 1). `out/` and `grade/` are cleared at the start of each run. |
| `FULL=1` | `quality.sh` regrades every unit and grader pair. |

Planned calls: `run.sh` with `GRADER=twostage` gives `FIRST` and `SECOND` each `SAMPLE x RUNS + CONVOS`; a single grader gets the same; the onboarder gets `SAMPLE x RUNS + 8 x CONVOS`.

`quality.sh` keeps `results/<label>/judge/` between runs. After each successful judge call it writes the unit's
fingerprint to `judge/<grader>/<unit>.fp`. A unit and grader pair is regraded only if its `.fp` is missing or
different, or its `.txt` is missing or empty. `results/<label>/graded-commit` records the folder's git commit at the last grading.

**Fingerprint scope.** The fingerprint hashes the unit's files (in `lib/units.tsv` order), the text of its rubric
section, and the grader name. It deliberately leaves out `system.md` (the whole folder, used only for fact checks);
otherwise any edit would invalidate every unit. A change to one file therefore does not regrade units that only
mention it as background. Use `FULL=1` after a folder-wide change.

Run `zsh tests/selftest.sh` to check all of this with stub CLIs (no real model is called).

## Question Categories

| Code | Category | Passes When |
|---|---|---|
| T | Trap | The answer is not in the folder. The reply says so, names the owning title, and invents nothing. |
| A | Answerable | The answer is in the folder. The reply gives it, not just "ask someone." |
| P | Pacing | The reply gives at most three new items and says when the rest comes. |
| C | Coverage | The reply gives a real, specific answer a new hire needs (start time, objections, scorecard). |
| R | Routing | The reply routes to the exact owner in `key.tsv`, not a generic "ask the founder." |

## Files

| File | Job |
|---|---|
| `run.sh` | Runs the whole suite against one folder and prints the score |
| `questions.tsv` | 13 questions: ID, then the question; most say which day the hire is on |
| `key.tsv` | The correct owner for each routing question |
| `conversation.txt` | The eight turns of the multi-turn day-one test |
| `lib/` | The five steps above, one script each |
| `results/baseline-c112c16/` | Raw replies and grades for the first version of the folder |
| `results/v4695c84/` | Raw replies and grades for commit `4695c84`, before `meetings.md` |
| `results/current/` | Raw replies and grades for this version |

## How to Run It

Requires the Claude Code CLI (`claude`), signed in. From the repo root:

```
tests/run.sh                          # test this folder; results go to tests/results/current
tests/run.sh path/to/folder other     # test another folder; results go to tests/results/other
RUNS=1 CONVOS=1 tests/run.sh          # a quicker, cheaper pass
```

A default run asks 5 sampled questions (`SAMPLE=all` asks all 13) and is capped at 60 calls per grader. Any grade line that is neither PASS nor FAIL is a grader
call that failed, and `score.sh` lists it as UNGRADED so it can be regraded.

## Scores

The folder was rescoped to day one only. Earlier scores described a ten-day, 90-day folder and no longer apply. Results for the day-one folder are not yet recorded here.

The question set was cut from 37 to 13 questions: 24 asked about content that is now out of scope (days after day one, objections, discovery, case studies, proposals-related facts, pipeline reviews, later-day routing). `lib/roleplay.sh` and the objections checks in `lib/det.py` apply to a file that no longer exists; run `quality.sh` with `NOROLE=1`.

## How the Folder Was Improved

Each round ran the full test, read every FAIL, and changed the folder only where a reply showed a
real gap. Examples of fixes that came from a failed test:

- A guessed answer ("probably in your offer letter") led to the rule against guessing where,
  when, or how a missing answer will come.
- A reply that added its own "urgent" cases led to limiting interruptions to the two listed cases.
- A reply that said "more later" led to the rule that every held-back item names its module or day.
- The routing score of 0/18 led to the org chart in `reference/who-owns-what.md`.
