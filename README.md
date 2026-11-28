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

- **`AGENTS.md`**: Core "lazy senior dev" global ruleset.
- **`skills/`**:
  - `ponytail` (`/ponytail [lite|full|ultra|off]`) — Switch lazy mode strictness.
  - `ponytail-review` (`/ponytail-review`) — Quality review of a diff (bugs, security, load, missing tests, speed, lean code), including callers outside the diff.
  - `ponytail-audit` (`/ponytail-audit`) — Ranked quality audit of an entire repository.
  - `ponytail-debt` (`/ponytail-debt`) — Collects `shortcut:` comments into a technical debt ledger.
  - `ponytail-help` (`/ponytail-help`) — Quick reference card.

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
