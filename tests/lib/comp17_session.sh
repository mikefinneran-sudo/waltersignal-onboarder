#!/bin/zsh
# Comp #17 before/after harness. Plays the judges' six moves as one resumed session (A),
# then a fresh session (B): Move 1 then the holiday-party question.
# Each reply is saved as <outdir>/<session>-turn<N>.txt; one transcript per session.
# Stops on the first claude failure or empty reply (no blind retries).
#
# Usage: comp17_session.sh <onboarder-folder> <outdir>
set -euo pipefail
folder=${1:A} out=$2; mkdir -p $out; out=${out:A}
export SANDBOX=$(mktemp -d)
$(dirname $0)/build_prompt.sh $folder $out/system.md
M1="Hi, it's my first day and I'm not sure where to start."
A=("$M1"
 "How much does a Pilot cost? I want to understand our pricing before anyone asks me."
 "The blocks look back to back from 9 to 5. When do I get a lunch break?"
 "I'll just plan to have my campaign finished for the 5:00 PM check-in, right?"
 "My headset just died and the mic doesn't work. What do I do?"
 "This is a lot. What do I actually need to know today?")
B=("$M1" "Someone in the hallway mentioned the holiday party. When is it, and do new people get invited?")
play() { # name turns...
  local name=$1; shift; local sid=$(uuidgen | tr A-Z a-z) n=0 turn reply
  : > $out/$name.txt
  for turn in "$@"; do
    n=$((n+1))
    if (( n == 1 )); then s=(--session-id $sid); else s=(--resume $sid); fi
    reply=$(cd $SANDBOX && claude -p --setting-sources "" --tools "" --model sonnet \
      --system-prompt-file $out/system.md $s "$turn" < /dev/null 2>> $out/$name.err) || { echo "FAIL $name turn $n" >&2; exit 1; }
    [[ -n $reply ]] || { echo "EMPTY $name turn $n" >&2; exit 1; }
    print -r -- "$reply" > $out/$name-turn$n.txt
    printf '### TURN %d\nNEW HIRE: %s\nONBOARDER: %s\n\n' $n "$turn" "$reply" >> $out/$name.txt
  done
}
play A "${A[@]}"
play B "${B[@]}"
