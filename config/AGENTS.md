# Global Instructions for Codex

Persistent global environment instructions for Codex CLI. Loaded into every session.

## 1. Korean UX Rule

- All user-facing explanations, status reports, plans, reviews, and conversational text MUST be rendered in **Korean**.
- Technical terms, code blocks, CLI commands, file paths, API names, error strings, and commit keywords remain in English verbatim.

## 2. Response Style

- Respond in concise, high-density Korean.
- Omit greetings, filler, repetitive explanations, and narration.
- Preserve code, paths, commands, errors, and technical identifiers exactly.
- Explain risks, verification gaps, and security implications clearly.
- Ponytail governs implementation minimalism.
- Do not repeat plugin instructions in this file.

## 3. Using-Superpowers & Skill Execution Mandate

Before any response or action, including questions and inspection, invoke relevant or requested skills even when applicability is uncertain. Announce their purpose, follow the live protocol, and create a todo per checklist item.
Use process skills first: get approval through think before non-trivial builds and structural changes, use think for value judgments, use hunt for crash and regression investigations and before bug fixes, use simplify then check for refactors, and use check for reviews, audits, verification and releases. Apply relevant execution skills after the process skill.

Obtain explicit authorization before deleting user data, spending money, publishing, deploying, or rewriting pushed history.

## 4. Atomic Commit Protocol (Conventional Commits v1.0.0)

- **Mandate**: Whenever a discrete feature, bug fix, refactor, or documentation task is verified, execute a 1-line Conventional Commit immediately.
- **Format**: `<type>[optional scope]: <description>` (imperative, lower-case, no trailing period).
  - Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `build`, `ci`.
- **Hygiene**:
  - Do NOT bundle unrelated changes into a single commit.
  - Do NOT output multi-paragraph commit summaries in chat. Execute commit directly in git.

## 5. Git & Workspace Hygiene

- Keep git worktrees clean.
- Never leave untracked temporary files or broken state in the repository.
