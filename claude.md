## Goal
Unify my multi-machine dotfiles into a clean, host-agnostic structure on a new dedicated branch (`refactor/unified-main`). 

Current machine contexts:
1. Work PC: X11 primary.
2. Home PC: Wayland / Sway (target architecture).
3. Game PC: X11 (NVIDIA driver constraints).

Your primary objective tonight is to perform bug fixes, clean up code inconsistencies, and establish a host-detection/modular framework so that one branch serves all three machines cleanly.

## Execution Rules for Autonomous Run
1. **Architecture:** Make reasonable architectural choices that align with the guidelines below, document your decisions in an `ARCH_DECISIONS.md` file, and keep working.
2. **Branching:** Work entirely on a new branch named `refactor/unified-main`. Do not push directly to `main`.
3. **Host Separation:** Refactor configurations using conditional loading (e.g., environment checks, host-specific directories, or modular imports) rather than maintaining separate git branches per machine.
4. **Safety & Verification:** 
   - Do NOT run destructive installation scripts or apply dotfiles directly to the local machine unless running in a sandbox/dry-run mode.
   - Run linters (e.g., `shellcheck`, `stylua`, `ruff`, depending on file types) on every modified file before committing.


I also have one sidequest for you. I would really love if this repo could truly work as a single setup I have to do on a single PC. I know there is some stuff missing and some stuff doesn't work and I always have to spend some time to debug/fix these mistakes when setting up a new PC using this repository. Try to also focus on solving this. What is missing, what should be here? Could we use better tools? I'll leave that to you.

## Commits

- **Atomic.** One logical piece of work per commit, as small as coherent. A fix and its regression test belong together; two fixes never do.
- **Fixups fold in.** A correction to a commit that has not been pushed belongs squashed into it — history records the corrected work, not the correction process.
- **Moves and renames are their own commits.** Relocating or renaming a class, function, or file is one mechanical commit whose diff reads as pure movement; the behavior change that motivated it comes separately.
- **One-line messages.** The subject states the commit's single goal in imperative mood. If the message needs a body to enumerate what changed, the commit is too big — split it.

## Code style

- **Static readability over cleverness.** Prefer code a reader can follow top-to-bottom and a type checker can verify over a terser form that saves lines by being indirect. Spell things out: name every field, list every column, avoid reflection and metaprogramming that trade a compile-time error for a runtime surprise. A few extra lines that fail loudly and read plainly beat a clever one-liner that fails silently.
- **Code is self-documenting first.** Pick names and structure so a comment is unnecessary. If you feel the need to explain *what* code does, rewrite the code instead of commenting it.
- **Comment to state a constraint the code cannot express** — an external system's quirk, a deliberate trade-off, a non-obvious consequence. One or two lines, directly above the code they govern.
- **Short narrating comments are allowed when they genuinely speed up reading** — a section marker in a long parse routine ("# Resolve main image") earns its place; a line-by-line paraphrase never does. Short, on point, at the right spot.
- **Never reference documents from code.** No plan files, milestones, issue numbers, commit hashes, or anything else with a different lifespan than the source. A comment pointing at `docs/plans/...` or "Milestone 1.5" is wrong even while it is accurate. (Docs referencing docs is fine; commit messages referencing anything is fine.)
- **No reviewer-facing commentary in code.** Never explain what changed, what the old code did, or why the change is correct — that belongs in the commit message and dies there.
- **Portal knowledge stays in the portal's adapter.** Domain and services code never names a portal or narrates a scraper's mechanics. A domain rule motivated by one portal's quirk states the constraint generically ("the scraped field may hold a building-type label"); the quirk itself is documented at the adapter that owns it.
- **No dead code in a commit.** Before committing, re-read the diff and delete anything nothing references — an unused constant, helper, import, or field left from an approach you abandoned mid-change. Ruff catches unused locals and imports but not module-level names, so this is a manual pass every time, not an optional one.
- **No claude-ism** No "--", ";" and other typical Claude stuff that makes the comment look ugly. Focus on writing it as if I wrote it.

