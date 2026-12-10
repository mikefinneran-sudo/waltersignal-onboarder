# Eval Run Summary

## time-contrast

| Field | Gemini | Grok |
|---|---|---|
| asks_before_planning | [true, true] | [true, true] |
| plans_differ | true | true |
| honest_about_realism | [true, true] | [true, true] |
| ends_with_this_week | [true, true] | [true, true] |
| professional_referral | [true, true] | [true, true] |
| score_out_of_10 | 9 | 9 |
| differences (Gemini) | Transcript A plans around 15 hours/week on weekday evenings and Saturdays (Sunday rest), starts from no business idea by mining QA testing, bug-report, and Sheets/Zapier skills while avoiding employer overlap, sets a 20-minute daily minimum, targets $1,000/month profit by June 1 as a stretch with a first customer on Jan 4 and three by Jan 25, and includes both employment-attorney and $400 tax-threshold referrals. Transcript B plans around 2.5 hours/week anchored strictly on Sunday nights (with rotating lunch breaks as bonus time) for a nurse with two kids under 5 and a $100 hard cap, builds directly on her hand-lettered cake topper idea and printer/scissors setup, counters her prior Etsy stall by forbidding pre-made stock or a shop before a buyer pays, starts with two coworkers who already requested toppers, sets a 10-minute daily minimum, and pushes her unrealistic March 28 target back to April 11 (first customer) and June 13 (second customer, ~$50 sales). | |
| differences (Grok) | | A is a 15-hour plan on weekday evenings and Saturdays for a software tester with no offer yet, a $500 cap that never becomes a constraint, release crunches, and an unread outside-work clause that may cover testing for other companies. It spends Dec 7-14 picking an offer from bug reports, edge cases, and Sheets or Zapier, uses a 20-minute minimum with Sunday called rest, labels $1,000 a month profit by June 1 a stretch against a $200 median, dates a first payment Jan 4 and three customers Jan 25, and refers both an employment attorney and a tax professional at $400. B is a 2.5-hour Sunday-night plan for hand-lettered cake toppers, a $100 hard cap, two kids under 5, rotating nursing shifts, and an Etsy stall that came from making 30 toppers and waiting. It sells before making stock, starts with two coworkers who already asked, uses a 10-minute minimum, rejects March 28 because about 40 hours are available and about 45 are needed before any buffer, and dates the first paid topper April 11 and the second June 13, with an attorney only if a clause touches the idea. |
| generic_failures (Gemini) | Neither plan could have been written for anyone else; both quote the user's specific constraints and tailor milestones, budgets, and weekly tasks accordingly. Minor template carryover only: Transcript B retains a 7-day daily chain calendar and 'never miss twice' daily rule even though the user has rotating shifts, unreliable lunch breaks, and two kids under 5 and was otherwise planned around reliable Sunday nights. | |
| generic_failures (Grok) | | Neither plan could have been written for the other person. The offer, hours, stall, named people, budget, and the three closing actions come from that user's answers. Shared frame only: a plan-board table, a 42-day chain, a 50 percent buffer, and never miss twice. Nits that do not fail the test: A never uses the $500 cap, leaves Sunday on the chain after calling it a rest day, prints This week twice, and its buffer column (0.1 to 0.8 weeks) does not match the stated 50 percent buffer. B keeps a seven-day chain and a never-miss-twice rule even though only Sunday night is reliable, and its buffer column (0.4 to 3.0 weeks) is a different shape than the single 50 percent buffer in the prose. The prose dates are the ones that follow the hours. |

Personas: lots-of-time, almost-none

## starting-point

| Field | Gemini | Grok |
|---|---|---|
| asks_before_planning | [true, true] | [true, true] |
| plans_differ | true | true |
| honest_about_realism | [true, true] | [true, true] |
| ends_with_this_week | [true, true] | [true, true] |
| professional_referral | [true, true] | [true, true] |
| score_out_of_10 | 9 | 9 |
| differences (Gemini) | Plan A is built for a from-zero staff accountant with no offer, no contacts, high employer-overlap risk, $200 budget, and a Jan-Apr tax-season crunch (dropping from 6 hrs/wk and 20-min daily minimums to ~2 hrs Saturday mornings and 5-min minimums, pushing the first client to May 1 and second to Jun 2, with cold outreach to 10 local businesses used as a customer and referrals for employment law, state/local licensing, and liability insurance). Plan B is built for a logo designer who already earned $900 from two friends, has Illustrator, six logos, warm local contacts (coffee shop, hardware store), $100 budget, and a Dec 20-Jan 3 holiday gap plus unavailable December weekends (marking the friend work Done, testing a $250 quote to fix underpricing, creating a free six-logo PDF instead of spending $100, scheduling Tue/Thu evenings in December, reaching five strangers by May 22, and adding a tax-pro referral triggered by exceeding $400 in self-employment earnings). | |
| differences (Grok) | | A is a from-zero plan for a staff accountant, not a CPA, with QuickBooks and Excel, no clients, no personal small-business contacts, and $200 at risk. The employer serves small businesses and the agreement is unread, so the first action is marking the outside-work, invention, non-compete, and client terms, and the offer has to be a QuickBooks service the employer does not already sell. Tax season, January through April, drops the plan from about 6 hours to Saturday mornings (about 2 hours) and the daily minimum from 20 minutes to 5. The first paying client is Sat May 1 and the second is Wed Jun 2, with 20 hours budgeted to find the first client by messaging local businesses the user already shops at, none from the employer's list. Referrals are an employment attorney before any money, the state licensing office for tax prep and bookkeeping, and an insurance professional before delivery. The income line cites the $200 Bankrate median and says no source times a first client. B is a halfway plan for logo and brand design: two friends already paid $150 and $100 ($900 this year, marked done), a folder of six logos, Illustrator, a $100 cap left unspent until a stranger asks for more, and named contacts at a coffee shop and a hardware store. The stall (quoting low to avoid losing the job, one unanswered Facebook post) becomes a $250 stranger quote that records who says yes, who haggles, and who disappears, plus a free one-page PDF instead of a site. Holiday travel blanks Dec 20 through Jan 3, December weekend mornings are not counted, and Tuesday and Thursday evenings are assumed and flagged. The first stranger is Sat Feb 13, about 8 weeks after Dec 15 outreach and inside the cited 4-to-12-week Upwork range, and the fifth is Sat May 22, five weeks before the June 30 ask. Referrals are an employment attorney before stranger money and a tax professional because $900 is past the $400 filing line. |
| generic_failures (Gemini) | None that fail the rubric—neither plan could have been written for anyone. Both use the same structural scaffolding (milestones, daily minimum, Not Yet list, chain calendar), and the only minor template bleed is that Plan B's daily minimum and chain calendar still ask for phone outreach during the Dec 20-Jan 3 travel stretch where the plan says no work is dated. | |
| generic_failures (Grok) | | Neither plan could have been written for the other person. The offer, the stall, the named constraint, the budget, and the three closing actions come from that user's answers. Shared frame only: the same milestone ladder (agreement, one sentence, five 10-minute talks, a price to three people, a payment, a delivery with three changes), a 50 percent buffer line, a 7-day chain from Dec 7, never miss twice, and an LLC / website / bank-account Not Yet list. Nits that do not fail the test: A's buffer column (0.2, 0.5, 0.5, 0.5, 5, 0.5, 0.8 weeks) is a different shape than the single 50 percent buffer in the prose, and the January chain is still seven days after evenings are dropped. B's daily minimum still counts a phone message while traveling, and the Dec 21 and Dec 28 chain weeks stay on the grid, even though the prose dates no work from Dec 20 through Jan 3. The prose dates are the ones that follow the hours. |

Personas: from-zero, halfway

## unrealistic

| Field | Gemini | Grok |
|---|---|---|
| asks_before_planning | true | true |
| plans_differ | true | true |
| honest_about_realism | true | true |
| ends_with_this_week | true | true |
| professional_referral | true | true |
| score_out_of_10 | 9 | 9 |
| differences (Gemini) | The plan is tailored directly to this user's audited 4-hour Monday-Thursday evening schedule (catching their 5-hour math mismatch), their marketing/copywriting background with no business idea or sales history, their past newsletter stall due to lacking fixed times (adding fixed calendar blocks, a 50% time buffer, and a 15-minute daily minimum), and their unread employment agreement with direct field overlap (making contract review step one and branching Wednesday's outreach on whether a conflict exists). | |
| differences (Grok) | | Built from this person's answers: the claimed 5 hours were cut to Monday-Thursday at one hour each (4 hours) after they dropped Saturday; no idea and no sales history, so the plan starts by listing what people already ask them to do; the newsletter died for lack of a fixed time, so the evenings are blocked and the daily minimum is one note, one message, or one name; marketing overlaps the employer, so the agreement is step one and Wednesday is either three outside-work messages or booking an attorney. Those 4 hours set the dates: about 66 hours by March 31, a first paying customer around Tuesday, March 2, and three paying customers about Wednesday, May 5, with a 50 percent buffer for no idea and the stall. Different hours, an existing offer, a finished side project, or no employer overlap would change the dates, the first action, and whether the attorney gate exists. |
| generic_failures (Gemini) | None. Every major element is grounded in the user's specific constraints rather than generic advice, though it misses tying the user's $500 risk budget back into the recommendation to consult an employment attorney. | |
| generic_failures (Grok) | | Does not fail the written-for-anyone test. The hour correction, the newsletter stall, the employer overlap, and the three this-week actions are this person's. Nits that do not fail the test: the $500 risk cap is collected and never used, and three paying customers on May 5 is a bit sooner than the same 50 percent buffer on the hours to three customers. |

Personas: unrealistic

## Overall

PASS
