---
name: refresh-linkedin-naukri-skill
description: Refresh the installed LinkedIn and Naukri job-application skill from its public GitHub project and verify the local copies. Use when the user asks to update or sync that skill.
metadata:
  short-description: Sync the job-search skill with GitHub
---

# Refresh LinkedIn and Naukri skills

Use this skill when the user asks to refresh or sync the LinkedIn and Naukri job-application skill.

1. Run the installed main skill's `scripts/refresh-skill.ps1` from PowerShell. The default script syncs the main skill to `~/.agents/skills/linkedin-naukri-job-apply` and the refresher to `~/.agents/skills/refresh-linkedin-naukri-skill`; it also updates the legacy `~/.codex/skills` copies when those folders already exist.
2. Read the script output to confirm the GitHub update and verification succeeded. The script downloads the public repository archive and verifies synced file hashes.
3. If the script is missing, try the copy in the local project checkout if available. If neither copy exists or GitHub is unreachable, explain the blocker and give the user the repository link; do not claim the skill was refreshed.
4. After a successful refresh, tell the user to restart Codex if the updated instructions do not appear in the current skill picker/session.

This skill only synchronizes local skill files from the public project. It does not commit or push changes to GitHub.
