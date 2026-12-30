#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
for script in install.sh scripts/*.sh; do
    bash -n "$script"
done
python3 - <<'PY'
from pathlib import Path

def check(label, size, limit):
    print(f"{label}: {size}/{limit}")
    if size > limit:
        raise SystemExit(f"context budget exceeded: {label}")

for name, limit in (("config/AGENTS.md", 2222), ("AGENTS.md", 323)):
    check(name, Path(name).stat().st_size, limit)

if any(Path("skills").rglob("SKILL.md")):
    raise SystemExit("local skills require budget accounting")

for path in (Path("CLAUDE.md"), Path(".claude/CLAUDE.md"),
             Path("AGENTS.override.md"), Path(".claude/rules"),
             Path(".agents/skills"), Path(".codex/skills")):
    if path.exists():
        raise SystemExit(f"new context source requires budget accounting: {path}")
PY
