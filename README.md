```text
          ▄██▄
         ██████          ____                   _        _ _
        ███▀▀███        |  _ \ ___  _ __  _   _| |_ __ _(_) |
       ███    ███       | |_) / _ \| '_ \| | | | __/ _` | | |
      ███      ███      |  __/ (_) | | | | |_| | || (_| | | |
     ▀▀▀        ▀▀▀     |_|   \___/|_| |_|\__, |\__\__,_|_|_|
      ░▒▓▓▓▓▓▓▓▓▒░                        |___/
       ▄▓▓▓▓▓▓▓▓▄
     ▄▓▀  __  __ ▀▓▄
    ▓─│ (◉)──(◉) │       [ lazy senior dev mode · Antigravity ]
   ▐▌ │    ──    │       He says nothing. He writes one line. It works.
   ░   \  .  .  /
        ╰──────╯
```

# Ponytail for Antigravity

> Lazy senior dev mode for Google Antigravity: the smallest change that fully solves the task, without cutting validation, error handling, security, or tests.

This is an Antigravity-compatible fork of [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail), stripped down to only what Antigravity uses: global rules (`AGENTS.md`) and 5 native skills.

## What's Included

### Global Rules (`AGENTS.md`)
- **Purpose & Impact**: Always-on "lazy senior dev mode" across all workspaces. Forces the agent to check scope before editing, reuse existing helpers/stdlib, write the smallest complete change without cutting validation/security/tests, and end replies with what was skipped and any risks.
- **How to invoke**: Active automatically once installed in `~/.gemini/GEMINI.md`.

### Skills (`skills/`)

| Skill | How to invoke | Purpose & Impact |
|-------|---------------|------------------|
| **`ponytail`** | `/ponytail [lite\|full\|ultra\|off]` or say `"ponytail"` | Switches strictness for the session: `lite` (builds as asked + names smaller option), `full` (default rules), `ultra` (pushes back on unjustified requirements before coding). |
| **`ponytail-review`** | `/ponytail-review` or `"review this"` | Read-only code review of uncommitted changes, a commit, or a PR. Traces callers outside the diff and ranks concrete findings (*Must fix*, *Should fix*, *Nice to have*) across bugs, security, load, missing tests, speed, and lean code. |
| **`ponytail-audit`** | `/ponytail-audit` or `"audit this codebase"` | Read-only quality audit of the entire repo (or a folder). Finds dead code, duplication, missing tests, and scale/security risks, ranked up to 20 findings. |
| **`ponytail-debt`** | `/ponytail-debt` or `"list the shortcuts"` | Scans the repo via `git grep` for `shortcut:` comments and builds a technical debt ledger, flagging any without an upgrade trigger (`no-trigger`). |
| **`ponytail-help`** | `/ponytail-help` or `"ponytail help"` | Displays a one-shot quick reference card of levels and skills. |

## Install

### Option 1: One-Prompt Install (Recommended)
Open this repo in Antigravity (or paste the repo URL) and send this prompt to Gemini:

```text
Install Ponytail globally for Antigravity from this repo:
1. Copy skills/ponytail* into ~/.gemini/config/skills/
2. If ~/.gemini/GEMINI.md is empty or missing, copy AGENTS.md to ~/.gemini/GEMINI.md; otherwise append AGENTS.md to it (unless Ponytail rules are already present).
3. Verify the files exist and report back.
```

### Option 2: Install Script
```bash
git clone https://github.com/cerebrux/ponytail.git
cd ponytail
chmod +x install.sh
./install.sh
```

### Option 3: Manual
1. Copy `skills/ponytail*` into `~/.gemini/config/skills/`.
2. Copy (or append) `AGENTS.md` into `~/.gemini/GEMINI.md`.

## License
MIT — see [LICENSE](LICENSE).
