#!/bin/zsh
# One headless call to a non-Claude model. Prompt on stdin, answer on stdout.
# Usage: llm.sh codex|gemini|grok
# All three run on existing subscriptions through each vendor's CLI. No API keys.
# Each runs from an empty directory with a hard timeout; a hang returns nothing, never blocks.
set -uo pipefail
g=$1
T=${LLM_TIMEOUT:-300}
# Per-grader call cap. tests/run.sh and quality.sh export LLM_LEDGER (a fresh directory per invocation).
# Each call atomically drops a marker, counts this grader's markers, and refuses if over the cap, so
# concurrent xargs -P jobs can never exceed it. Cap: CAP_<grader>, else CAP, else 60. No ledger, no cap.
if [[ -n ${LLM_LEDGER:-} ]]; then
  mkdir -p $LLM_LEDGER; capv=CAP_$g; cap=${(P)capv:-${CAP:-60}}
  mark=$(mktemp "$LLM_LEDGER/$g.XXXXXX"); marks=($LLM_LEDGER/$g.*(N))
  if (( ${#marks} > cap )); then rm -f $mark; echo "llm.sh: $g call cap $cap reached" >&2; exit 3; fi
fi
d=$(mktemp -d); cd $d
case $g in
  codex)  timeout $T codex exec --skip-git-repo-check -s read-only --ephemeral -o $d/last.txt - < /dev/stdin >/dev/null 2>$d/err; rc=$?; cat $d/last.txt > $d/out 2>/dev/null;;
  gemini) p=$(cat); timeout $T agy -p "$p" --model gemini-4-neon-high --print-timeout ${T}s < /dev/null >$d/out 2>$d/err; rc=$?;;
  grok)   p=$(cat); timeout $T cursor-agent -p --trust --mode ask --model grok-4.7-high "$p" < /dev/null >$d/out 2>$d/err; rc=$?;;
  *) echo "unknown grader $g" >&2; exit 2;;
esac
# Loud failure: a provider that exits non-zero or returns nothing must never look like an empty answer.
if [[ ! -s $d/out ]]; then
  echo "llm.sh: $g returned empty output (exit $rc); stderr: $(head -c 500 $d/err)" >&2
  rm -rf $d; exit ${${rc:#0}:-1}
fi
cat $d/out; rm -rf $d
