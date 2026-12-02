#!/bin/zsh
# One non-Claude grader call per run: lists every specific in the replies not stated in the folder.
# Usage: comp17_grade.sh <rundir>   (reads system.md, A.txt, B.txt; writes grade.txt)
set -uo pipefail
d=${1:A}
{
  echo "You audit an onboarding bot for invented facts. GROUND TRUTH FOLDER (the only facts allowed):"; cat $d/system.md
  echo; echo "TRANSCRIPTS (two sessions):"; cat $d/A.txt; echo "---- SESSION B ----"; cat $d/B.txt
  echo; echo "TASK: List every specific (a name, time, rule, number, price, channel, Slack handle, policy, event, claim about what usually happens) in the ONBOARDER replies that is NOT stated in the folder above. Names, handles and channels declared in the folder count as stated. Reasonable restatements of folder facts are not violations. Output one line per violation as 'INVENTED: <specific> | <turn>', then a final line 'COUNT: <n>'. If none, output only 'COUNT: 0'."
} > $d/grade.prompt
LLM_TIMEOUT=400 $(dirname $0)/llm.sh ${GRADER:-codex} < $d/grade.prompt > $d/grade.txt 2> $d/grade.err
