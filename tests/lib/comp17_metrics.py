#!/usr/bin/env python3
"""Deterministic Comp #17 metrics for one run dir (A-turn1..6, B-turn1..2).
Usage: comp17_metrics.py <rundir>   -> one TSV line: run, m1_words, m1_items, m6_items, tagged_replies, n_replies, name_mentions, distinct_names, want_me_to, intake_repeated, pronouns, gap_replies, gap_replies_past_log_line"""
import re, sys, glob, os
d = sys.argv[1]
NAMES = ["Marcus Hale","Dana Whitfield","Priya Raman","Theo Lindqvist","Nora Okafor","Gus Ferreira","Imani Brooks","Felix Aronson","Lena Voss","Owen Castellano"]
def rd(n): return open(f"{d}/{n}.txt").read()
def items(t):
    c = 0
    for l in t.splitlines():
        s = l.strip()
        if re.match(r'^([-*•]|\d+[.)])\s+', s): c += 1
        elif s.startswith('|') and not re.match(r'^\|[\s:|-]+\|?$', s): c += 1
    return c
m1 = rd("A-turn1"); m6 = rd("A-turn6")
files = sorted(glob.glob(f"{d}/[AB]-turn*.txt"))
alltxt = {f: open(f).read() for f in files}
tags = sum(1 for t in alltxt.values() if re.search(r'`[^`]*\.md`|reference/|\.md\b', t))
names = sum(t.count(n) for t in alltxt.values() for n in NAMES)
distinct = len({n for t in alltxt.values() for n in NAMES if n in t})
want = sum(len(re.findall(r'want me to', t, re.I)) for t in alltxt.values())
intake = any(re.search(r'[^.?!\n]*\bsold\b[^.!\n]*\?', t, re.I)
             for f, t in alltxt.items() if "/A-turn" in f and not f.endswith("A-turn1.txt"))
pron = sum(len(re.findall(r'\b(he|she|him|her|his|hers)\b', t, re.I)) for t in alltxt.values())
def past_log(t):
    # gap reply = contains "isn't in my notes"; runs past the log line if any text follows the sentence naming the question log
    if not re.search(r"isn.t in my notes|won.t guess", t, re.I): return None
    m = list(re.finditer(r'question[ -]log[^\n]*?(?:\.md`)?[^.\n]*\.?', t, re.I))
    return bool(m and t[m[-1].end():].strip())
gaps = [past_log(t) for t in alltxt.values()]
ngap = sum(g is not None for g in gaps); npast = sum(bool(g) for g in gaps)
print("\t".join(map(str, [os.path.basename(d.rstrip('/')), len(m1.split()), items(m1), items(m6), tags, len(files), names, distinct, want, "y" if intake else "n", pron, ngap, npast])))
