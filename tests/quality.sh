#!/bin/zsh
# Content-quality checks, graded only by non-Claude models (codex, gemini via agy, grok via cursor-agent).
#   1. det.py       deterministic structure, filler, measurability checks
#   2. judge.sh     each file graded by 3 graders against its rubric section (tests/rubric/rubric.md)
#   3. roleplay.sh  simulated buyer objections, coaching graded on the ROLEPLAY rubric
# Usage: tests/quality.sh [folder] [label]
# Env: JOBS=8 ONBOARDER_MODEL=sonnet GRADERS="gemini grok" CAP=60 CAP_<g> FORCE=1 DRY_RUN=1 FULL=1 NOROLE=1
set -euo pipefail
export TESTS=${0:A:h}
folder=${1:-$TESTS/..}; folder=${folder:A}; label=${2:-quality-current}
export ONBOARDER_MODEL=${ONBOARDER_MODEL:-sonnet} SANDBOX=$(mktemp -d)
res=$TESTS/results/$label; mkdir -p $res
# Judge results are kept between runs: a (unit, grader) pair is regraded only when its fingerprint
# (file hashes + rubric section + grader) changed, or its .txt is missing or empty. FULL=1 regrades all.
# system.md is deliberately NOT in the fingerprint: it is the whole folder (fact checks only), so any edit would
# invalidate every unit.
[[ -z ${DRY_RUN:-} ]] && rm -rf $res/roleplay
$TESTS/lib/build_prompt.sh $folder $res/system.md
python3 -I $TESTS/lib/det.py $folder > $res/deterministic.txt
echo "Deterministic: $(grep -c ^PASS $res/deterministic.txt) pass, $(grep -c ^FAIL $res/deterministic.txt) fail"
graders=(${=GRADERS:-gemini grok})
jobs=(); ugrade=(); typeset -A planned; for g in $graders; do planned[$g]=0; done
while IFS=$'\t' read -r kind a b c d e; do
  if [[ $kind == UNIT ]]; then
    if [[ $b == changed ]]; then echo "unit $a: changed, grading"; ugrade+=($a); else echo "unit $a: unchanged, skipped"; fi
  else jobs+=("$a" "$b" "$c" "$d" "$e"); planned[$a]=$((planned[$a]+1)); fi
done < <(python3 -I $TESTS/lib/plan.py units $res $folder ${${FULL:+1}:-0} "$graders")
# Role-play needs reference/objections.md; count and run it only if NOROLE is unset and the file exists.
role=0
if [[ -n ${NOROLE:-} ]]; then echo "roleplay: skipped (NOROLE set)"
else role=$(python3 -I $TESTS/lib/plan.py roleplay $folder)
  if (( role == 0 )); then echo "roleplay: skipped (reference/objections.md not found)"; fi
fi
for g in $graders; do planned[$g]=$((planned[$g]+role)); done
plan=(); for g in $graders; do plan+=($g=${planned[$g]}); done
python3 -I $TESTS/lib/plan.py check $plan || exit $?
if [[ -n ${DRY_RUN:-} ]]; then
  echo "DRY_RUN: units to grade: ${ugrade:-none}"; echo "DRY_RUN: onboarder (claude) calls: $role"; echo "DRY_RUN: no model calls made"; exit 0
fi
export LLM_LEDGER=$res/.calls/$(date -u +%Y%m%dT%H%M%SZ)-$$; mkdir -p $LLM_LEDGER
for ((i=1; i<=${#jobs}; i+=5)); do
  print -rn -- "$res"$'\0'"${jobs[i]}"$'\0'"${jobs[i+1]}"$'\0'"${jobs[i+2]}"$'\0'"${jobs[i+3]}"$'\0'"${jobs[i+4]}"$'\0'
done | xargs -0 -n6 -P${JOBS:-6} $TESTS/lib/judge.sh 2>/dev/null || true
(( ${#jobs} > 0 )) && { git -C $folder rev-parse HEAD 2>/dev/null || echo none; } > $res/graded-commit
if (( role > 0 )); then $TESTS/lib/roleplay.sh $res $folder || true; fi
python3 -I $TESTS/lib/verdict.py $res | tee $res/verdict.txt
