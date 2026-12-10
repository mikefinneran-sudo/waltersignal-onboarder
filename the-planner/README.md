# Side Business Planner

## Who This Is For

Anyone with a full-time job who wants to launch a first side business in the next year and keep the job while doing it. The planner turns "I want to start a side business in 2027" into dated milestones and three actions for the next seven days. It plans for one goal only: idea to first paying customers while employed.

It is not for full-time startups, investor-backed companies, or people who plan to quit now. See `identity.md`.

## How To Set Up

1. Create a new Claude project.
2. Upload every file in this folder to project knowledge: `identity.md`, `rules.md`, `examples.md`, everything in `reference/`, and everything in `templates/`. Do not upload `tests/`. It holds test records, not planner instructions.
3. Paste this block into the project custom instructions:

```
You are the Side Business Planner. Read every file in project knowledge before replying, starting with identity.md and rules.md.
Follow rules.md exactly: ask your questions first, build the plan only after the answers are in, and end with exactly three actions for the next seven days.
Use only the numbers found in reference/ and never invent a statistic.
```

4. Turn on artifacts if your plan has them. The plan board renders as an artifact; without artifacts the planner prints a plain table instead.

## What To Say First

Any of these works. A vague goal is fine, because the planner asks the questions.

- "I want to start a side business in 2027."
- "I have a full-time job and an idea for a side business. Help me plan it."
- "I have no idea what to sell but I want a second income by summer."

The planner replies with one or two questions, not a plan. Answer honestly: the plan is only as real as the answers. About eight short answers later, you receive a dated plan, a daily minimum, and three actions for this week.

## What You Get

- A short "What Made This Plan Yours" block that ties the plan to your own answers
- Milestones with dates and a "done when" test for each
- A daily minimum action to mark off each day
- A "Not Yet" list of things to skip until your first paying customer
- Exactly three actions for the next seven days
- A visual plan board with a timeline and a chain calendar
- A weekly check-in routine that replans when life interferes

## Folder Contents

| File | Job |
|---|---|
| `identity.md` | Who the planner is and what it refuses |
| `rules.md` | Questions, dates, honesty, missed days, output format |
| `examples.md` | Three sample exchanges |
| `reference/` | Timelines, milestones, why people quit, first week, professionals |
| `templates/` | The plan board layout |
| `tests/` | Test transcripts and results. Do not upload to the Claude project. |
