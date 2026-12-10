# Eval Run Summary

## time-contrast

| Field | Gemini | Grok |
|---|---|---|
| asks_before_planning | [true, true] | [true, true] |
| plans_differ | true | true |
| honest_about_realism | [true, true] | [true, true] |
| ends_with_this_week | [true, true] | [true, true] |
| professional_referral | [true, true] | [true, true] |
| score_out_of_10 | FAIL | FAIL |
| differences (Gemini) | Transcript A plans a software testing service (Playwright/Selenium setup plus monthly upkeep, parking accessibility audits until contract review) around 15 hrs/week with crunch-week and travel adjustments, a 20-minute daily minimum, fixed Saturday check-ins to replace missing external deadlines, M4 by Dec 28, M6 by Jan 18, and a $1,000/month June 2027 target. Transcript B plans hand-lettered custom cake toppers sold before making stock (directly countering the prior Etsy stall) around 2.5 hrs/week on shifting lunch breaks and Sunday night with kids, a $100 max budget kept unspent until a buyer commits, a 10-minute daily minimum, flexible lunch-day actions, M4 by Apr 11 (Mar 31 stretch), and $300 total revenue by Aug 19. | |
| differences (Grok) | | A plans a software-testing service for a 15-hour week: Playwright or Selenium setup first, monthly upkeep as the follow-on, accessibility audits parked until the employment contract is read. Dates absorb release crunches (5 to 8 hours for two to three weeks) and quarterly 3-to-4-day trips, spend nothing from a $300 to $500 savings cap in month one, and use a 20-minute daily message to a list of 30 to 40 former coworkers and meetup people who already asked for help. Saturday check-ins stand in for the missing external deadline. First payment is dated Dec 28, three customers Jan 18, and $1,000 in one month by June 2027 is labeled ambitious against a $200 median. B plans hand-lettered cake toppers at 2.5 hours on rotating lunch breaks and Sunday night, around kids: sell to known bakers and party-cake buyers before making stock, the opposite of the 2024 Etsy shop that listed ten designs and waited. The $100 cap stays unspent until someone accepts a price. The daily minimum is 10 minutes, and the first-week actions move to whichever days the lunches fall, starting with a coworker's sister and coworkers who order cakes. First payment is Apr 11 (Mar 31 kept only as a thinner-buffer stretch) and $300 total revenue by Aug 19. |
| generic_failures (Gemini) | Neither plan is generic overall, but Transcript B erroneously titles the board 'Mike's Plan Board' despite the user never giving a name, repeats its weekly actions before and inside the board so the reply technically closes on the check-in note, and both transcripts share the same M0-M6 milestone skeleton and identical legal/tax wording. | |
| generic_failures (Grok) | | Neither plan could have been written for the other person. Offers, hours, named contacts, the stall each person already hit, the budget, and the seven-day actions all come from that user's answers. What is shared is the frame: the same M0 to M6 done-when tests, the same chain-calendar grid, and nearly the same employment-attorney and $400 tax lines. Transcript B also titles the board Mike's Plan Board though this user never gave a name, and it states that a first customer takes about 30 hours as a fact. Its three this-week actions appear, the board repeats them, and the reply closes on the check-in. |

Personas: lots-of-time, almost-none

## starting-point

| Field | Gemini | Grok |
|---|---|---|
| asks_before_planning | [true, true] | [true, true] |
| plans_differ | true | true |
| honest_about_realism | [true, true] | [true, true] |
| ends_with_this_week | [true, true] | [true, true] |
| professional_referral | [true, true] | [true, true] |
| score_out_of_10 | FAIL | FAIL |
| differences (Gemini) | Plan A is built for an accountant with no settled idea, shifting evening/weekend availability, an accounting-firm busy season (Jan 18–Apr 15) that halves weekly hours from 6 to 3 and daily minimums from 20 to 10 minutes, unpredictable elder-care interruptions, high employer-overlap risk (with a fallback from tax prep to bookkeeping/budgeting spreadsheets), a $200 cap, and an inferred goal of 3 clients by May 11, 2027. Plan B is built for someone who already has logo-design skills, 8 Behance samples, and local contacts (coffee shop, hardware store), fixed Tue/Thu/Sat 6-hour blocks with holiday-shift and January close risks, a 15-minute daily minimum, a $150 cap held until M4 (skipping a new domain/site), an explicit $400 pricing test at M3, faster milestone dates reaching M6 by Mar 17, 2027, and a goal of 5 clients by Dec 31, 2027. | |
| differences (Grok) | | A is an accountant with no offer yet, shifting evenings after 8pm, a $200 cap, and firm busy season: hours drop from 6 to 3 from Jan 18 to Apr 15 and the daily minimum from 20 minutes to 10. The offer is personal tax, bookkeeping, or budgeting spreadsheets, chosen after the employment agreement, sold to people who already ask for free help, with a planner-set target of 3 paying clients by May 11, 2027. B already designs logos, has 8 Behance samples and two underpriced friend clients, and can work Tuesday, Thursday, and Saturday. The offer is a $350–$500 logo for local businesses (coffee shop, hardware store, then strangers), $150 held until the first payment, a $400 price test at M3, a 15-minute daily minimum, three paying clients by Mar 17, 2027, and five by Dec 31, 2027, with holiday shifts and January close as the slip risk. |
| generic_failures (Gemini) | Neither plan could have been written for anyone; both adapt dates, weekly pacing, risks, assets, and this-week actions to the specific person. Minor template rigidity appears in the shared M0–M6 milestone structure (e.g., identical M1/M2/M5 wording, Plan B stopping milestones at 3 clients despite a 5-client goal, and advising a practicing accountant to consult a tax professional at $400 SE income), plus both leak a meta-note about a cut-off HTML template in project knowledge. | |
| generic_failures (Grok) | | None. Each plan is built from that person's offer, people, weekdays, money cap, and interruptions, so neither could be handed to the other. The shared M0–M6 names and the employment-attorney and $400 tax lines are the required frame. Nits that do not fail the test: both mention a cut-off HTML template; A assumes a drop to 3 hours in busy season and says so; B states a five-client goal but only dates the first three. |

Personas: from-zero, halfway

## unrealistic

| Field | Gemini | Grok |
|---|---|---|
| asks_before_planning | true | true |
| plans_differ | true | true |
| honest_about_realism | true | true |
| ends_with_this_week | true | true |
| professional_referral | true | true |
| score_out_of_10 | FAIL | FAIL |
| differences (Gemini) | Strongly personalized to this user's 5 weeknight hours, lack of an idea, first-time starter status, month-end/campaign-launch crunch weeks (50% buffer plus a Saturday morning backup slot), marketing coordinator skills (campaign planning, email, copy), warm list of five former coworkers at small businesses, and employer client-overlap risk (M0 contract check and skipping current employer clients). Someone with different hours, an existing offer, or no employer conflict would receive different dates, buffers, outreach steps, and legal gates. | |
| differences (Grok) | | Tied to this person: 5 weeknight hours, no idea and a first attempt, marketing-coordinator skills (campaigns, email, copy), five former coworkers at small businesses, a $500 cap, month-end and launch weeks that wipe weeknights (50% date buffer and a Saturday morning backup), and an unread employment agreement that may overlap the employer's clients (read it, skip those people, employment attorney before any money). Hours set the dates: first paying customer February 15, three customers April 21. Different hours, an existing offer, or no employer conflict would change the dates, the offer, the outreach list, and the legal gate. |
| generic_failures (Gemini) | Does not fail the written-for-anyone test, though the M1-M6 milestone ladder, 33h/64h rough hour estimates, and fill-in-the-blank offer template ('I help [who] get [result] for [price]') are reusable boilerplate, and the $500 risk budget is barely used beyond noting first steps are nearly free. | |
| generic_failures (Grok) | | Does not fail the written-for-anyone test. Leftover template: the M0–M6 ladder, the unexplained 33-hour and 64-hour budgets, and the fill-in line “I help [who] get [result] for [price].” The $500 cap and analytics skill are collected and barely used. Milestones and this-week tasks are delivered while the user is still asked to pick customers, dollars, or the $10k stretch, and the buffer line (25+25+25, capped at 50) is muddled even though the dates stay cautious. |

Personas: unrealistic

## Overall

PASS
