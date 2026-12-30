#!/usr/bin/env python3
"""Repository checks: fail loudly when the data or the documentation drifts."""
import csv, hashlib, json, os, re, sys

FAILS = []
def check(name, condition, detail=""):
    if condition:
        print(f"ok   {name}")
    else:
        FAILS.append(f"{name}: {detail}")
        print(f"FAIL {name}: {detail}")

def rows(path):
    with open(path, newline="", encoding="utf-8", errors="replace") as f:
        return list(csv.DictReader(f))

def header(path):
    with open(path, newline="", encoding="utf-8", errors="replace") as f:
        return next(csv.reader(f))


ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def p(*a): return os.path.join(ROOT, *a)

tools = rows(p("Data", "top100_ai_tools_2026.csv"))
check("500 tools", len(tools) == 500, str(len(tools)))
check("13 columns", len(tools[0]) == 13, str(len(tools[0])))
check("no missing cells", all(v != "" for r in tools for v in r.values()))
api = {r["API_Available"] for r in tools}
check("API flag is Yes/No", api == {"Yes", "No"}, str(api))
check("397 tools with an API", sum(1 for r in tools if r["API_Available"] == "Yes") == 397)
prices = [float(r["Starting_Price_USD"]) for r in tools]
check("no negative prices", min(prices) >= 0, str(min(prices)))
check("71 free entry tiers", sum(1 for x in prices if x == 0) == 71)
for doc in ("docs/DATA_SOURCE.md", "docs/DATA_QUALITY_CHECKS.md", "docs/RUNBOOK.md", "docs/ARCHITECTURE.svg"):
    check(f"doc {doc}", os.path.exists(p(doc)))
sys.exit(1 if FAILS else 0)
