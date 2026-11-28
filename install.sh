#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_DIR="${HOME}/.gemini"
SKILLS_DIR="${GEMINI_DIR}/config/skills"
RULES_FILE="${GEMINI_DIR}/GEMINI.md"

mkdir -p "${SKILLS_DIR}"

# Install skills
cp -R "${SCRIPT_DIR}/skills/ponytail"* "${SKILLS_DIR}/"
echo "Installed skills to ${SKILLS_DIR}"

# Install global rules without overwriting existing non-empty rules
if [ -s "${RULES_FILE}" ]; then
  if grep -q "Ponytail, lazy senior dev mode" "${RULES_FILE}"; then
    echo "Ponytail rules already present in ${RULES_FILE}, skipping."
  else
    printf "\n\n" >> "${RULES_FILE}"
    cat "${SCRIPT_DIR}/AGENTS.md" >> "${RULES_FILE}"
    echo "Appended Ponytail rules to ${RULES_FILE}"
  fi
else
  cp "${SCRIPT_DIR}/AGENTS.md" "${RULES_FILE}"
  echo "Installed global rules to ${RULES_FILE}"
fi

echo "Done. Restart or start a new Antigravity session to pick up the changes."
