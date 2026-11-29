#!/usr/bin/env python3
"""Shared planning for run.sh and quality.sh. Local work only; never calls a model.
  plan.py sample <questions.tsv> <SAMPLE|all> <SEED>   stratified question IDs, one per line, in file order
  plan.py units <res> <folder> <FULL:0|1> <graders>    per-unit status plus the jobs to grade (see below)
  plan.py roleplay <folder>                            number of role-play buyers, or 0 if objections.md is missing
  plan.py check g=N ...                                print planned/cap lines; exit 4 with ABORT if over a cap and FORCE unset
`units` prints "UNIT<TAB>label<TAB>changed|unchanged" and "JOB<TAB>grader<TAB>label<TAB>SECTION<TAB>abs files<TAB>fingerprint".
Fingerprint = sha256 of (git hash-object of each file in units.tsv order, rubric section text, grader name).
It deliberately leaves out system.md (the whole folder, used only for fact checks): otherwise any edit would
invalidate every unit."""
import hashlib, os, random, re, subprocess, sys
T = os.path.dirname(os.path.abspath(__file__)); TESTS = os.path.dirname(T)
CATS = 'TAPCR'

def sample(path, n, seed):
    rows = [l.split('\t')[0] for l in open(path).read().splitlines() if l.strip()]
    if n == 'all' or int(n) >= len(rows): return rows
    n = int(n); rng = random.Random(str(seed))
    by = {c: [r for r in rows if r[0] == c] for c in CATS}
    by = {c: v for c, v in by.items() if v}
    for v in by.values(): rng.shuffle(v)
    cats = list(by); picked = []
    if n <= len(cats): picked = [by[c][0] for c in cats[:n]]
    else:
        k = 0
        while len(picked) < n:
            avail = [c for c in cats if len(by[c]) > k]
            if not avail: break
            if len(picked) + len(avail) > n: rng.shuffle(avail); avail = avail[:n - len(picked)]
            picked += [by[c][k] for c in avail]; k += 1
    return [r for r in rows if r in picked]

def fingerprint(folder, section, files, grader):
    h = hashlib.sha256()
    for f in files:
        r = subprocess.run(['git', 'hash-object', f'{folder}/{f}'], capture_output=True, text=True)
        h.update((r.stdout.strip() or 'missing:' + f).encode() + b'\n')
    r = subprocess.run([sys.executable, '-I', f'{T}/rubric_section.py', f'{TESTS}/rubric/rubric.md', section],
                       capture_output=True, text=True)
    h.update(r.stdout.encode() + b'\n' + grader.encode())
    return h.hexdigest()

def units(res, folder, full, graders):
    for line in open(f'{T}/units.tsv').read().splitlines():
        if not line.strip(): continue
        label, sec, files = line.split('\t')[:3]; files = files.split(); jobs = []
        for g in graders:
            fp = fingerprint(folder, sec, files, g)
            base = f'{res}/judge/{g}/{label}'
            try: old = open(base + '.fp').read().strip()
            except OSError: old = None
            try: ok = os.path.getsize(base + '.txt') > 0
            except OSError: ok = False
            if full or old != fp or not ok:
                jobs.append(f'JOB\t{g}\t{label}\t{sec}\t{" ".join(f"{folder}/{f}" for f in files)}\t{fp}')
        print(f'UNIT\t{label}\t{"changed" if jobs else "unchanged"}')
        for j in jobs: print(j)

def roleplay(folder):
    try: t = open(folder + '/reference/objections.md').read()
    except OSError: return 0
    return len(re.findall(r'(?m)^#{2,3} "(.*?)"?\s*$', t)) + 3

def check(items):
    over = False
    for it in items:
        g, p = it.split('=')
        cap = int(os.environ.get(f'CAP_{g}') or os.environ.get('CAP') or 60)
        print(f'grader {g}: planned {p} calls, cap {cap}')
        over |= int(p) > cap
    if over and os.environ.get('FORCE') != '1':
        print('ABORT: planned calls exceed cap'); sys.exit(4)

if __name__ == '__main__':
    c = sys.argv[1]; a = sys.argv[2:]
    if c == 'sample': print('\n'.join(sample(a[0], a[1], a[2])))
    elif c == 'units': units(a[0], a[1], a[2] == '1', a[3].split())
    elif c == 'roleplay': print(roleplay(a[0]))
    elif c == 'check': check(a)
    else: sys.exit('unknown command ' + c)
