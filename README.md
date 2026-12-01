# LinkedIn and Naukri Job Apply skill

A Codex skill for finding recent jobs on LinkedIn and Naukri, reviewing visible job-related feed posts, identifying walk-in interviews, and preparing user-reviewed applications in the user's browser session.

## What it does

- Downloads a fresh source resume from your signed-in Naukri profile at the start of each job-search run, then uses it and your LinkedIn/Naukri profiles to prepare accurate application details.
- Bases job searches on your most recent experience and role unless you specify a different target.
- Prioritizes jobs posted in the last seven days, newest first.
- Checks relevant feed posts for job announcements and flags walk-in interview information.
- Keeps you in control of sign-in and confirms each application before final submission.

The skill drives the visible browser UI. It does not collect passwords, bypass site controls, invent answers, or submit applications without your confirmation.

## Install in Codex

1. Download or clone this repository.
2. Copy this repository folder (the folder containing `SKILL.md`) into your Codex skills directory and name it `linkedin-naukri-job-apply`:

   - Windows: `%USERPROFILE%\.agents\skills\linkedin-naukri-job-apply`
   - macOS/Linux: `~/.agents/skills/linkedin-naukri-job-apply`

3. Restart Codex if the skill does not appear in the skill list.
4. In Codex, use `/skills` or type `$linkedin-naukri-job-apply`; in ChatGPT desktop, open **Skills** in the sidebar or type `@` to select it.
5. Ask Codex to find/apply to recent LinkedIn and Naukri jobs.
6. Provide your resume when prompted. Sign in yourself to the LinkedIn and Naukri profiles you want to use in the Codex browser.

## Use

Give Codex target roles and preferences such as location, remote/hybrid preference, seniority, and exclusions. It will review jobs from the last seven days, sort by recency, and show you the application details for confirmation before each final submission. You can stop or change preferences at any time.

## Development

The repository root is the installable skill. Edit `SKILL.md`, then copy the repository folder to your local Codex skills directory. Keep the frontmatter `name` aligned with the folder name.

## Publish this project on GitHub

Create an empty repository on GitHub, then from this project directory run:

```powershell
git init
git add README.md SKILL.md agents/openai.yaml
git commit -m "Add LinkedIn and Naukri job application skill"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/linkedin-naukri-job-apply.git
git push -u origin main
```

Replace `YOUR-USERNAME` and the repository URL with your GitHub details. Alternatively, use GitHub's web interface to create the repository and upload these files.
