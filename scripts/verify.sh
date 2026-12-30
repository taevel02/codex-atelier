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

for name, limit in (("config/AGENTS.md", 2234), ("AGENTS.md", 355)):
    check(name, Path(name).stat().st_size, limit)

# Local skill descriptions use one-line YAML scalars.
total = 0
for path in sorted(Path("skills").glob("*/SKILL.md")):
    _, metadata, _ = path.read_text().split("---", 2)
    description, = (line.partition(":")[2].strip() for line in metadata.splitlines()
                    if line.startswith("description:"))
    total += len(description)
check("local skill description characters", total, 637)

for path in (Path("CLAUDE.md"), Path(".claude/CLAUDE.md"),
             Path("AGENTS.override.md"), Path(".claude/rules"),
             Path(".agents/skills"), Path(".codex/skills")):
    if path.exists():
        raise SystemExit(f"new context source requires budget accounting: {path}")
PY
