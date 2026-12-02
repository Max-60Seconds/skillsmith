#!/usr/bin/env python3
"""Checks and runs every skill's evals (skills/<name>/evals/evals.json).

  python3 scripts/evals.py                 check every evals file (check.sh and CI run this)
  python3 scripts/evals.py --prompt        print a routing test to paste into any AI
  python3 scripts/evals.py --score a.json  score that AI's JSON answer
  python3 scripts/evals.py --run           run the routing test with an AI and score it
      uses $EVAL_CMD (prompt on stdin, answer on stdout), else `claude -p --model haiku`,
      else the Anthropic API if $ANTHROPIC_API_KEY is set.
  --skills <folder>                        test another skills folder (default: skills)

The routing test gives an AI every skill's name and description, then each eval prompt, and
asks which skill should handle it. "should_trigger" prompts must pick that skill;
"should_not_trigger" (near-miss) prompts must not.
"""
import json, os, re, shutil, subprocess, sys, urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
args = sys.argv[1:]
skills_dir = Path(args[args.index("--skills") + 1]) if "--skills" in args else ROOT / "skills"


def description(skill_md):
    m = re.search(r'^description:\s*"?(.*?)"?\s*$', skill_md.read_text(), re.M)
    return m.group(1) if m else ""


def load():
    skills, errors = {}, []
    for md in sorted(skills_dir.glob("*/SKILL.md")):
        name = md.parent.name
        if name.startswith("_"):
            continue
        path = md.parent / "evals" / "evals.json"
        if not path.exists():
            errors.append(f"{name}: missing evals/evals.json")
            continue
        try:
            data = json.loads(path.read_text())
        except json.JSONDecodeError as e:
            errors.append(f"{name}: evals.json is not valid JSON ({e})")
            continue
        skills[name] = {"desc": description(md), "evals": data}
    return skills, errors


def strings(x, n):
    return isinstance(x, list) and len(x) >= n and all(isinstance(s, str) and s.strip() for s in x)


def validate(skills):
    errors, seen = [], {}
    for name, s in skills.items():
        d = s["evals"]
        t = d.get("triggers", {})
        if d.get("skill_name") != name:
            errors.append(f"{name}: skill_name must be '{name}'")
        if not strings(t.get("should_trigger"), 3):
            errors.append(f"{name}: triggers.should_trigger needs at least 3 prompts")
        if not strings(t.get("should_not_trigger"), 2):
            errors.append(f"{name}: triggers.should_not_trigger needs at least 2 near-miss prompts")
        cases = d.get("evals")
        if not isinstance(cases, list) or not cases:
            errors.append(f"{name}: evals needs at least one case")
            cases = []
        for c in cases:
            ok = isinstance(c, dict) and isinstance(c.get("id"), int) and isinstance(c.get("prompt"), str) \
                and isinstance(c.get("expected_output"), str) and strings(c.get("assertions"), 2)
            if not ok:
                errors.append(f"{name}: each eval needs id, prompt, expected_output and 2+ assertions")
        for p in t.get("should_trigger", []) or []:
            key = p.strip().lower()
            if key in seen and seen[key] != name:
                errors.append(f"{name}: trigger prompt '{p}' is also a trigger for {seen[key]}")
            seen[key] = name
    return errors


def cases(skills):
    out = []
    for name, s in skills.items():
        t = s["evals"]["triggers"]
        out += [(p, name, True) for p in t["should_trigger"]]
        out += [(p, name, False) for p in t["should_not_trigger"]]
    return out


def routing_prompt(skills):
    lines = ["You route requests to skills. Skills available:", ""]
    lines += [f"- {n}: {s['desc']}" for n, s in skills.items()]
    lines += ["", "For each numbered request, give the one skill that should handle it, or \"none\" "
              "if no skill fits. Reply with only a JSON object, e.g. {\"1\": \"skill-name\", \"2\": \"none\"}.", ""]
    lines += [f"{i}. {p}" for i, (p, _, _) in enumerate(cases(skills), 1)]
    return "\n".join(lines)


def ask(prompt):
    cmd = os.environ.get("EVAL_CMD")
    if cmd or shutil.which("claude"):
        cmd = cmd or "claude -p --model haiku"
        r = subprocess.run(cmd, shell=True, input=prompt, capture_output=True, text=True, timeout=600)
        if r.returncode:
            sys.exit(f"✗ '{cmd}' failed: {(r.stderr or r.stdout).strip()[:300]}")
        return r.stdout
    key = os.environ.get("ANTHROPIC_API_KEY")
    if not key:
        sys.exit("✗ no AI to run with: set EVAL_CMD, install the claude CLI, or set ANTHROPIC_API_KEY")
    body = json.dumps({"model": os.environ.get("EVAL_MODEL", "claude-haiku-5-5"), "max_tokens": 4000,
                       "messages": [{"role": "user", "content": prompt}]}).encode()
    req = urllib.request.Request("https://api.anthropic.com/v1/messages", body, {
        "x-api-key": key, "anthropic-version": "2023-06-01", "content-type": "application/json"})
    with urllib.request.urlopen(req, timeout=300) as r:
        return json.load(r)["content"][0]["text"]


def score(skills, answer_text):
    m = re.search(r"\{.*\}", answer_text, re.S)
    if not m:
        sys.exit("✗ the answer had no JSON object in it")
    answers = {str(k): str(v).strip() for k, v in json.loads(m.group(0)).items()}
    fails = []
    all_cases = cases(skills)
    for i, (p, name, should) in enumerate(all_cases, 1):
        got = answers.get(str(i), "missing")
        if (got == name) != should:
            want = name if should else f"not {name}"
            fails.append(f"✗ {name}: \"{p}\" → {got} (wanted {want})")
    print("\n".join(fails))
    print(f"{'✓' if not fails else '✗'} routing: {len(all_cases) - len(fails)}/{len(all_cases)} prompts went to the right skill")
    return 1 if fails else 0


def main():
    skills, errors = load()
    errors += validate(skills)
    if errors:
        print("\n".join(f"✗ {e}" for e in errors))
        sys.exit(1)
    if "--prompt" in args:
        print(routing_prompt(skills))
    elif "--score" in args:
        sys.exit(score(skills, Path(args[args.index("--score") + 1]).read_text()))
    elif "--run" in args:
        sys.exit(score(skills, ask(routing_prompt(skills))))
    else:
        n = sum(len(s["evals"]["evals"]) for s in skills.values())
        print(f"✓ evals valid: {len(skills)} skills, {len(cases(skills))} routing prompts, {n} output cases")


main()
