---
name: ponytail-help
description: >
  Quick reference for ponytail levels and skills in Antigravity. One-shot display.
  Use for /ponytail-help, "ponytail help", "how do I use ponytail".
---

# Ponytail Help

Display this reference card when invoked. One-shot, do NOT edit files or persist anything.

## Levels

| Level | Trigger | Behavior |
|-------|---------|----------|
| **Lite** | `/ponytail lite` | Build what was asked, name the smaller option in one line. |
| **Full** | `/ponytail` | Smallest complete change, a test/check where logic needs one, and a reply naming skipped work and risks. Default (active via global rules). |
| **Ultra** | `/ponytail ultra` | Also questions the request and pushes back before building. |

## Skills

| Skill | Trigger | What it does |
|-------|---------|--------------|
| **ponytail** | `/ponytail` | Lazy mode levels (`lite`, `full`, `ultra`, `off`). |
| **ponytail-review** | `/ponytail-review` | Quality review of a diff: bugs, security, load, missing tests, speed, what to cut. |
| **ponytail-audit** | `/ponytail-audit` | Quality audit of the whole repo, ranked. |
| **ponytail-debt** | `/ponytail-debt` | Harvest `shortcut:` comments into a tracked ledger. |
| **ponytail-help** | `/ponytail-help` | This card. |
