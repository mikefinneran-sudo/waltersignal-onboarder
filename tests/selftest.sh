#!/bin/zsh
# Self-test for the cost controls (call cap, dry run, changed-unit regrade, sampling). Uses stub CLIs only;
# never calls a real model. Usage: zsh tests/selftest.sh   Exits non-zero on the first failed assertion.
set -euo pipefail
TESTS=${0:A:h}; REPO=${TESTS:h}
work=$(mktemp -d ${TMPDIR:-/tmp}/selftest.XXXXXX); label=selftest-$$
trap 'rm -rf $work $TESTS/results/$label' EXIT
mkdir -p $work/bin $work/folder; export STUB_LOG=$work/stub.log; : > $STUB_LOG
stub() { printf '#!/bin/zsh\n%s\n' "$2" > $work/bin/$1; chmod +x $work/bin/$1; }
judge='echo "$0 $*" | cut -c1-40 >> $STUB_LOG; p=$(cat); lbl=$(print -r -- "$p" | grep -m1 "^----- " | head -1); echo "$lbl" >> $STUB_LOG.units
echo "R1: PASS | ok"; echo "R2: PASS | ok"'
stub agy "echo \"agy\" >> \$STUB_LOG; echo 'R1: PASS | ok'"
stub cursor-agent "echo \"grok\" >> \$STUB_LOG; echo 'R1: PASS | ok'"
stub codex 'echo codex >> $STUB_LOG; while (( $# )); do [[ $1 == -o ]] && { o=$2; break }; shift; done; echo "PASS | ok" > $o'
stub claude 'echo claude >> $STUB_LOG; echo "stub reply"'
stub timeout 'shift; exec "$@"'
# macOS mktemp -d ignores TMPDIR; route bare `mktemp -d` into it so the scripts also work in a restricted sandbox.
stub mktemp '[[ $# == 1 && $1 == -d ]] && exec /usr/bin/mktemp -d ${TMPDIR:-/tmp}/tmp.XXXXXX; exec /usr/bin/mktemp "$@"'
# ~/.zshenv rewrites PATH in every zsh; an empty ZDOTDIR stops that so the stubs stay first.
mkdir -p $work/zdot; export ZDOTDIR=$work/zdot PATH=$work/bin:$PATH
# Guard: refuse to run if any model CLI inside a child zsh is not our stub.
for c in codex agy cursor-agent claude timeout; do
  [[ $(zsh -c "command -v $c") == $work/bin/$c ]] || { echo "selftest: $c does not resolve to the stub; aborting before any call"; exit 1 }
done
# Copy of the folder (without results), as its own git repo.
rsync -a --exclude tests/results --exclude .git $REPO/ $work/folder/
git -C $work/folder init -q; git -C $work/folder add -A; git -C $work/folder -c user.name=t -c user.email=t@t commit -qm init
F=$work/folder
fail() { echo "selftest FAIL: $*"; exit 1; }
calls() { grep -c "$1" $STUB_LOG || true; }
reset() { : > $STUB_LOG; }
Q=$TESTS/quality.sh; R=$TESTS/run.sh

# 1. Dry run, quality.
reset; out=$(DRY_RUN=1 $Q $F $label); echo $out | grep -q "grader gemini: planned 12 calls" || fail "quality dry gemini: $out"
echo $out | grep -q "grader grok: planned 12 calls" || fail "quality dry grok"
[[ ! -s $STUB_LOG ]] || fail "quality dry run made calls"
# 2. Dry run, run.sh: SAMPLE=5 RUNS=3 CONVOS=3 -> 18 per twostage grader.
out=$(DRY_RUN=1 SAMPLE=5 RUNS=3 CONVOS=3 $R $F $label)
echo $out | grep -q "grader codex: planned 18 calls" || fail "run dry codex: $out"
echo $out | grep -q "grader grok: planned 18 calls" || fail "run dry grok"
echo $out | grep -q "onboarder (claude) calls: 39" || fail "run dry claude count"
[[ ! -s $STUB_LOG ]] || fail "run dry run made calls"
# 3. Full quality run, then one edit.
export NOROLE=1
reset; $Q $F $label > $work/o1 2>&1 || true
(( $(calls '^agy') + $(calls '^grok') == 24 )) || fail "first run calls: $(wc -l < $STUB_LOG)"
echo "extra line" >> $F/reference/tools.md
reset; $Q $F $label > $work/o2 2>&1 || true
(( $(calls '^agy') == 1 && $(calls '^grok') == 1 )) || fail "edit run calls: $(cat $STUB_LOG | tr '\n' ' ')"
grep -q "unit tools: changed, grading" $work/o2 || fail "tools not changed"
(( $(grep -c "unchanged, skipped" $work/o2) == 11 )) || fail "skipped count"
# 4. No edits -> 0 calls; FULL=1 -> 24.
reset; $Q $F $label > /dev/null 2>&1 || true; [[ ! -s $STUB_LOG ]] || fail "unchanged run made calls"
reset; FULL=1 $Q $F $label > /dev/null 2>&1 || true; (( $(wc -l < $STUB_LOG) == 24 )) || fail "FULL calls: $(wc -l < $STUB_LOG)"
[[ -s $TESTS/results/$label/graded-commit ]] || fail "graded-commit missing"
# 5. Cap below plan aborts; FORCE stops at exactly the cap.
reset; if out=$(CAP=5 FULL=1 $Q $F $label 2>&1); then fail "cap did not abort"; fi
echo $out | grep -q ABORT || fail "no ABORT line"; [[ ! -s $STUB_LOG ]] || fail "abort made calls"
reset; CAP=5 FORCE=1 FULL=1 JOBS=8 $Q $F $label > /dev/null 2>&1 || true
(( $(calls '^agy') == 5 && $(calls '^grok') == 5 )) || fail "forced cap calls: $(sort $STUB_LOG | uniq -c | tr '\n' ' ')"
# 5b. run.sh end to end with stubs: SAMPLE=2 RUNS=1 CONVOS=1 -> 10 claude, 3 codex, 3 grok calls.
reset; SAMPLE=2 RUNS=1 CONVOS=1 $R $F $label > $work/o3 2>&1 || true
(( $(calls '^claude') == 10 )) || fail "run.sh claude calls: $(sort $STUB_LOG | uniq -c | tr '\n' ' ')"
(( $(calls '^codex') == 3 && $(calls '^grok') == 3 )) || fail "run.sh grader calls: $(sort $STUB_LOG | uniq -c | tr '\n' ' ')"
(( $(ls $TESTS/results/$label/out/*.txt | wc -l) == 2 )) || fail "run.sh asked wrong number of questions"
# 6. Sample covers all categories and is stable.
a=$(python3 -I $TESTS/lib/plan.py sample $TESTS/questions.tsv 5 1); b=$(python3 -I $TESTS/lib/plan.py sample $TESTS/questions.tsv 5 1)
[[ $a == $b ]] || fail "sample not deterministic"
(( $(print -r -- $a | cut -c1 | sort -u | wc -l) == 5 )) || fail "sample misses a category: $a"
echo "selftest: OK"
