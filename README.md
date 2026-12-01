# LinkedIn and Naukri Job Apply skill

A Codex skill for finding recent jobs on LinkedIn and Naukri, reviewing visible job-related feed posts, identifying walk-in interviews, and preparing user-reviewed applications in the user's browser session.

## What it does

- Downloads a fresh source resume from your signed-in Naukri profile at the start of each job-search run, then uses it and your LinkedIn/Naukri profiles to prepare accurate application details.
- Bases job searches on your most recent experience and role unless you specify a different target.
- Uses your Naukri profile's role, location, work-type, and compensation preferences as default search filters.
- Uses compensation values from your Naukri profile when an application asks about salary or CTC.
- Checks GitHub for the latest skill files at the start of each run and refreshes the local installation when updates exist.
- Prioritizes jobs posted in the last seven days, newest first.
- Prepares all eligible matches in order and continues when an individual application is blocked or missing a required answer.
- Checks relevant feed posts for job announcements and flags walk-in interview information.
- Keeps you in control of sign-in and confirms each application before final submission.

The skill drives the visible browser UI. It does not collect passwords, bypass site controls, or invent answers. It gathers jobs before asking once for batch approval to send the listed applications and profile data.

## Install in Codex

1. Download or clone this repository.
2. Copy this repository folder (the folder containing `SKILL.md`) into your Codex skills directory and name it `linkedin-naukri-job-apply`:

   - Windows: `%USERPROFILE%\.agents\skills\linkedin-naukri-job-apply`
   - macOS/Linux: `~/.agents/skills/linkedin-naukri-job-apply`

3. To install the separate refresher skill, copy `skills/refresh-linkedin-naukri-skill` to:

   - Windows: `%USERPROFILE%\.agents\skills\refresh-linkedin-naukri-skill`
   - macOS/Linux: `~/.agents/skills/refresh-linkedin-naukri-skill`

4. Restart Codex if either skill does not appear in the skill list.
5. In Codex, use `/skills` and search for **LinkedIn and Naukri Job Apply** or **Refresh LinkedIn and Naukri Skill**. You can also type `$linkedin-naukri-job-apply` or `$refresh-linkedin-naukri-skill` directly.
6. Run the refresher skill whenever you want to sync both local skills to GitHub. Run the job-application skill to search for jobs.
7. Sign in yourself to the Naukri and LinkedIn profiles you want to use. The job-application skill downloads the latest resume from Naukri at the start of the search.

## Use

Give Codex target roles and preferences such as location, remote/hybrid preference, seniority, and exclusions. It will review jobs from the last seven days, sort by recency, and show you the application details for confirmation before each final submission. You can stop or change preferences at any time.

## Development

The repository root contains the job-application skill. The separate refresher skill is in `skills/refresh-linkedin-naukri-skill`. Keep each folder name aligned with its frontmatter `name`.

The job skill runs `scripts/refresh-skill.ps1` at the start of each job-search run. The refresher removes duplicate copies of these two named skills from the legacy locations and reinstalls one copy of each under `~/.agents/skills` from the latest public GitHub version. You can also run the script manually from PowerShell.

## Publish this project on GitHub

Create an empty repository on GitHub, then from this project directory run:

```powershell
git init
git add README.md SKILL.md agents/openai.yaml scripts/refresh-skill.ps1 skills/refresh-linkedin-naukri-skill
git commit -m "Add LinkedIn and Naukri job application skill"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/linkedin-naukri-job-apply.git
git push -u origin main
```

Replace `YOUR-USERNAME` and the repository URL with your GitHub details. Alternatively, use GitHub's web interface to create the repository and upload these files.
