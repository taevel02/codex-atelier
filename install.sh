#!/usr/bin/env bash
set -euo pipefail

dry_run=false
case "${1:-}" in
    --dry-run|-d) dry_run=true ;;
    '') ;;
    *) printf 'Unsupported option: %s\n' "$1" >&2; exit 2 ;;
esac
[[ $# -le 1 ]] || exit 2

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
codex_dir="${CODEX_HOME:-$HOME/.codex}"
skills_dir="$HOME/.agents/skills"

run() {
    if "$dry_run"; then
        printf '+'; printf ' %q' "$@"; printf '\n'
    else
        "$@"
    fi
}

link() {
    local source="$1" target="$2"
    if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
        return
    fi
    if [[ -e "$target" || -L "$target" ]]; then
        printf 'Destination exists: %s\n' "$target" >&2
        return 1
    fi
    run mkdir -p "$(dirname "$target")"
    run ln -s "$source" "$target"
}

link "$root/config/AGENTS.md" "$codex_dir/AGENTS.md"
for name in simplify aso seo-audit; do
    target="$skills_dir/$name"
    if [[ -L "$target" && "$(readlink "$target")" == "$root/skills/$name" ]]; then
        run rm "$target"
    fi
done

# Keep the old skills available until the replacement installs successfully.
run codex plugin marketplace add tw93/Waza --ref v3.45.0
run codex plugin add waza@waza
for name in think hunt check ui read write learn health; do
    target="$skills_dir/$name"
    if [[ -L "$target" && "$(readlink "$target")" == "$root/plugins/waza/skills/$name" ]]; then
        run rm "$target"
    fi
done

if [[ "${CODEX_ATELIER_TOKEN_TOOLS:-${CODEX_RIG_TOKEN_TOOLS:-1}}" == 1 ]]; then
    if "$dry_run"; then
        bash "$root/scripts/setup-token-tools.sh" --dry-run
    else
        bash "$root/scripts/setup-token-tools.sh"
    fi
fi
