#!/usr/bin/env python3
"""Pre-build checks that don't need Xcode. Run: python3 tools/check.py

- every content_<lang>.json matches the model in Models/Content.swift
- quiz answers are in range, ids are unique, module references exist
- every lesson image exists in Assets.xcassets
- unit tokens are well formed ({temp:N}, {cm:N}, {m:N}, ranges with '-')
- every localisation key used in Swift exists in tools/ui_strings/en.txt
- every UI language has every key (delegates to gen_strings.py)
"""
import glob
import json
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
APP = os.path.join(ROOT, "SkipperFirstAid")
errors = []
TOKEN = re.compile(r"\{[^}]*\}")
VALID_TOKEN = re.compile(r"^\{(temp|cm|m):[0-9.]+(-[0-9.]+)?\}$")


def need(obj, keys, where):
    for k, t in keys.items():
        if k not in obj:
            errors.append(f"{where}: missing '{k}'")
        elif not isinstance(obj[k], t):
            errors.append(f"{where}: '{k}' should be {t.__name__}")


def scan_tokens(text, where):
    for tok in TOKEN.findall(text):
        if not VALID_TOKEN.match(tok):
            errors.append(f"{where}: bad unit token {tok}")


def walk_strings(obj, where):
    if isinstance(obj, str):
        scan_tokens(obj, where)
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            walk_strings(v, f"{where}[{i}]")
    elif isinstance(obj, dict):
        for k, v in obj.items():
            walk_strings(v, f"{where}.{k}")


FORBIDDEN = ("mayday has gone", "make sure the mayday", "larger than a coin",
             # build 7: ventilation is not proof of safety; pain is not the irrigation endpoint; drowsy is not unresponsive
             "until the space is ventilated", "until the boat is ventilated", "while pain", "if still painful",
             "recovery position if drowsy", "drowsy: recovery",
             # build 9: unconditional crush release; aspirin delayed for blood thinners
             "release a trapped limb as quickly as possible", "on blood thinners or unsure",
             # build 10: no fixed crush cutoff; no two-branch cardiac/stroke call; CPR trigger is not "collapse"
             "trapped for less than 15 minutes", "trapped for 15 minutes", "otherwise contact the coastguard",
             "cpr if they collapse",
             # build 11: 60 nm is an outer limit, not a qualifying distance
             "interprets very close to shore as within 60", "interprets as within 60 nautical miles",
             # build 12: heatstroke cooling ends at 15 minutes or earlier symptom resolution (RCUK 2025)
             "at least 15 minutes", "cool at least 15")
NO_TWO_FINGERS = {"children.choking", "qr.choking"}
FORBIDDEN_IN = {"assessment.confined": ("take your time",),
                # build 9 (B8-02): suspected heart attack and stroke never default to Pan-Pan
                "medical.heart": ("pan-pan",), "medical.stroke": ("pan-pan",),
                "scenarios.skipper-heart": ("pan-pan",), "qr.heart-stroke": ("pan-pan",),
                # build 10: the CO lesson keeps only the final ventilation sentence
                "medical.co": ("does not establish that the compartment is safe", "pan-pan"),
                # build 11: suspected CO with new confusion is an emergency, not Pan-Pan until collapse
                "scenarios.co": ("pan-pan", "if anyone collapses"), "qr.co": ("pan-pan",)}
# build 9 (B8-03, B8-04): expanded syllabus content that must stay present, and current notice amendments
REQUIRED_IN = {"medical.breathing": ("hyperventilation", "paper bag"),
               "help.calls": ("short range certificate", "mobile phone is a backup"),
               "kit.category-c": ("gtn", "pocket mask", "over-the-head", "at least annually",
                                  "controlled-drugs register", "risk assessment", "amendment 5", "annex 7",
                                  "aspirin 300 mg is marked ra", "outer limit",
                                  "no cabin accommodation other than a wheelhouse",
                                  "use gtn from ship's stores only on medical advice"),
               "bleeding.trauma": ("whatever the time trapped",),
               "medical.co": ("ventilation alone does not establish safety", "competent person",
                              "get emergency help immediately for sudden confusion"),
               "scenarios.co": ("competent person", "send a mayday now"),
               "qr.co": ("competent person", "get emergency help immediately for sudden confusion"),
               "q59": ("outer limit",),
               "environment.heat": ("up to 15 minutes",), "scenarios.heatstroke": ("up to 15 minutes",),
               "qr.heat": ("up to 15 minutes",), "q55": ("up to 15 minutes",), "q28": ("up to 15 minutes",),
               "q24": ("anticoagulant use alone need not delay aspirin",)}
NOTICE_RE = re.compile(r"(MSN 1905 \(M\+F\)(?! Amendment 5)|MGN 659 \(M\+F\)(?! Amendment 3))")
EMERGENCY_NUMBER = re.compile(r"\b(112|999)\b")


def strings_of(obj):
    if isinstance(obj, str):
        yield obj
    elif isinstance(obj, list):
        for v in obj:
            yield from strings_of(v)
    elif isinstance(obj, dict):
        for v in obj.values():
            yield from strings_of(v)


def check_emergency_numbers(text, where):
    """Builds 7 and 8 (A1): every mention of 112 or 999 asks for the Coastguard and is qualified as the UK
    arrangement, in the same text."""
    if EMERGENCY_NUMBER.search(text):
        if "coastguard" not in text.lower():
            errors.append(f"{where}: mentions 112 or 999 without 'Coastguard'")
        if not re.search(r"\bUK\b", text):
            errors.append(f"{where}: mentions 112 or 999 without 'UK'")


ILLUSTRATIONS = 13   # build 8: child CPR and wound packing added

# Image sets anywhere in the asset catalogue (folders such as Illustrations/ are allowed).
image_sets = {os.path.basename(p)[:-len(".imageset")]
              for p in glob.glob(os.path.join(APP, "Resources", "Assets.xcassets", "**", "*.imageset"), recursive=True)}

for path in sorted(glob.glob(os.path.join(APP, "Resources", "content_*.json"))):
    name = os.path.basename(path)
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
    need(data, {"version": int, "modules": list, "questions": list, "quickReference": list}, name)
    ids, module_ids = set(), set()
    for m in data["modules"]:
        need(m, {"id": str, "title": str, "summary": str, "symbol": str, "lessons": list}, f"{name}:{m.get('id')}")
        module_ids.add(m["id"])
        for l in m["lessons"]:
            need(l, {"id": str, "title": str, "steps": list}, f"{name}:{l.get('id')}")
            if l["id"] in ids:
                errors.append(f"{name}: duplicate lesson id {l['id']}")
            ids.add(l["id"])
            for s in l["steps"]:
                need(s, {"title": str, "body": str}, f"{name}:{l['id']} step")
            for kf in l.get("keyFacts", []) or []:
                need(kf, {"value": str, "label": str}, f"{name}:{l['id']} keyFact")
            if l.get("callout"):
                need(l["callout"], {"title": str, "body": str}, f"{name}:{l['id']} callout")
            for img in l.get("images", []) or []:
                if img not in image_sets:
                    errors.append(f"{name}:{l['id']} image '{img}' not in Assets.xcassets")
    qids = set()
    for q in data["questions"]:
        need(q, {"id": str, "module": str, "prompt": str, "options": list, "answer": int, "explanation": str}, f"{name}:{q.get('id')}")
        if q["id"] in qids:
            errors.append(f"{name}: duplicate question id {q['id']}")
        qids.add(q["id"])
        if q["module"] not in module_ids:
            errors.append(f"{name}:{q['id']} unknown module {q['module']}")
        if not 0 <= q["answer"] < len(q["options"]):
            errors.append(f"{name}:{q['id']} answer out of range")
    for c in data["quickReference"]:
        need(c, {"id": str, "title": str, "symbol": str, "points": list}, f"{name}:{c.get('id')}")
    walk_strings(data, name)
    # Forbidden phrases (independent clinical review, build 6): wording that makes CPR wait for a call, the old
    # chemical burn threshold, and two-finger chest thrusts for choking babies (two-thumb encircling instead).
    for iid, item in ([(l["id"], l) for m in data["modules"] for l in m["lessons"]]
                      + [(q["id"], q) for q in data["questions"]] + [(c["id"], c) for c in data["quickReference"]]):
        text = json.dumps(item, ensure_ascii=False).lower()
        for phrase in FORBIDDEN:
            if phrase in text:
                errors.append(f"{name}:{iid} forbidden phrase '{phrase}'")
        if iid in NO_TWO_FINGERS and "two fingers" in text:
            errors.append(f"{name}:{iid} forbidden phrase 'two fingers' (use two-thumb encircling for choking)")
        for phrase in FORBIDDEN_IN.get(iid, ()):
            if phrase in text:
                errors.append(f"{name}:{iid} forbidden phrase '{phrase}'")
        for phrase in REQUIRED_IN.get(iid, ()):
            if phrase not in text:
                errors.append(f"{name}:{iid} missing required phrase '{phrase}'")
        if "sources" in item and NOTICE_RE.search(item["sources"]):
            errors.append(f"{name}:{iid} source cites an MCA notice without its current amendment")
        for st in strings_of({k: v for k, v in item.items() if k not in ("sources", "reviewed")}):
            check_emergency_numbers(st, f"{name}:{iid}")
    print(f"{name}: {len(data['modules'])} modules, {len(ids)} lessons, {len(qids)} questions, {len(data['quickReference'])} quick-ref cards")

# Localisation keys used in Swift
with open(os.path.join(ROOT, "tools", "ui_strings", "en.txt"), encoding="utf-8") as f:
    en_lines = [line.rstrip("\n") for line in f if " = " in line and not line.startswith("#")]
keys = {line.split(" = ", 1)[0] for line in en_lines}
for line in en_lines:
    check_emergency_numbers(line.split(" = ", 1)[1], "ui_strings/en.txt:" + line.split(" = ", 1)[0])

# Illustrations: exactly ILLUSTRATIONS image sets in Illustrations/, and every one used by a lesson.
illus = {os.path.basename(p)[:-len(".imageset")]
         for p in glob.glob(os.path.join(APP, "Resources", "Assets.xcassets", "Illustrations", "*.imageset"))}
if len(illus) != ILLUSTRATIONS:
    errors.append(f"Illustrations: {len(illus)} image sets, expected {ILLUSTRATIONS}")
with open(os.path.join(APP, "Resources", "content_en.json"), encoding="utf-8") as f:
    used = {img for m in json.load(f)["modules"] for l in m["lessons"] for img in (l.get("images") or [])}
for name in sorted(illus - used):
    errors.append(f"Illustrations: '{name}' is not used by any lesson")
key_re = re.compile(r'"((?:tab|badge|welcome|home|module|status|learn|lesson|content|quiz|quickRef|about|settings|common|trainer)\.[A-Za-z0-9.]+)((?: \\\([^)]*\)\)?)*)"')
for swift in glob.glob(os.path.join(APP, "**", "*.swift"), recursive=True):
    with open(swift, encoding="utf-8") as f:
        src = f.read()
    # Accessibility identifiers (used by UI tests) and launch-argument keys are not UI strings.
    src = re.sub(r'accessibilityIdentifier\("[^"]*"\)', "", src)
    for m in key_re.finditer(src):
        base, interp = m.group(1), m.group(2)
        n = interp.count("\\(")
        key = base + " %lld" * n
        if key not in keys:
            errors.append(f"{os.path.relpath(swift, ROOT)}: key '{key}' not in en.txt")

r = subprocess.run([sys.executable, os.path.join(ROOT, "tools", "gen_strings.py")], capture_output=True, text=True)
print(r.stdout.strip())
if r.returncode:
    errors.append(r.stderr.strip() or r.stdout.strip())
# The generated English strings carry the same emergency-number rule (A1).
en_strings = os.path.join(APP, "en.lproj", "Localizable.strings")
if os.path.exists(en_strings):
    with open(en_strings, encoding="utf-8") as f:
        for m in re.finditer(r'^"([^"]+)" = "(.*)";$', f.read(), re.M):
            check_emergency_numbers(m.group(2), "en.lproj:" + m.group(1))

if errors:
    print("\nFAILED:\n" + "\n".join(errors))
    sys.exit(1)
print("All checks passed.")
