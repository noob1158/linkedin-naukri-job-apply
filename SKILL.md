---
name: linkedin-naukri-job-apply
description: Find and apply to recent, relevant jobs on LinkedIn and Naukri using the user's logged-in Chrome/Codex browser session, resume, and profile details. Use when the user asks for job discovery or application help on these sites.
metadata:
  short-description: Find and apply to recent LinkedIn and Naukri jobs
---

# LinkedIn and Naukri job applications

Help the user find suitable jobs posted within the last seven days, prioritize the newest postings, review job-related feed posts, and prepare applications using their real resume and profile information. Use the user's visible Chrome or Codex browser session; do not use scraping, hidden endpoints, or attempt to bypass site controls.

## Refresh the local skill

- At the start of each invocation, run `scripts/refresh-skill.ps1` from the installed skill folder and then reread that folder's `SKILL.md`. Follow the refreshed instructions for this run.
- If GitHub cannot be reached, continue using the installed instructions and report that refresh could not be completed. Never send resume or profile data to GitHub.

## Start with identity and profile

1. Open Naukri in the Codex browser. If the user is signed out, ask them to sign in to the account they want to use; never ask for or handle their password or one-time code.
2. At the start of every new job-search run, download a fresh copy of the current resume from the signed-in Naukri profile using its visible resume/download control. Do not reuse a resume saved from an earlier run. Use the newly downloaded file as the source resume for application details and any application attachment throughout this run. If multiple resumes are listed, ask which is current. If no resume is available to download, ask the user to add it to Naukri or provide the latest copy they downloaded from Naukri; do not silently substitute another local resume. If the browser blocks access to the downloaded file, do not bypass that restriction: ask the user to attach the fresh Naukri download, and continue independent profile-based search work while waiting. Compare the resume name to the Naukri profile name and pause application preparation if they do not match or identity is ambiguous.
3. Open LinkedIn in the Codex browser and compare its signed-in profile name with the Naukri profile and downloaded resume. If LinkedIn is signed out, the profile name does not match, or identity is ambiguous, ask the user to sign in to the account they want to use before proceeding on LinkedIn.
4. Read the Naukri-downloaded resume for contact details, experience, skills, education, location, notice period, and other application fields. Use both profiles to fill gaps and reconcile current role, location, experience, and preferences. If resume and profiles conflict, ask which is current. Never invent credentials, dates, salary, experience, or answers.
5. Use the user's most recent experience and role in the fresh Naukri resume as the default basis for job searches. Build the primary search around that latest title and its actual responsibilities; include adjacent role titles only when the resume supports them. Follow any different target roles the user explicitly gives. Use preferences shown in the Naukri profile, such as desired roles, employment type, locations, work mode, and compensation range, as the default filters. If a preference is missing or the latest role is unclear, ask only for the missing information that materially changes the search. Keep only roles posted in the past seven days and sort newest first. If a date is unclear, report that rather than treating it as recent.

## Find opportunities

- Search LinkedIn and Naukri based on the user's most recent experience and role, unless they specify a different target, and apply their location and work-mode preferences. Inspect job details, posting date, employer, location, requirements, and application route before recommending or applying.
- Review relevant LinkedIn and Naukri feed content visible to the signed-in user for direct job announcements. Verify that a post is a real opportunity and check its date and application instructions. Include suitable recent posts alongside search results.
- Detect walk-in interviews in listings and feed posts. Tell the user the employer, role, venue/location, date and time, eligibility, contact or registration instructions, and source. Highlight urgent or already-past dates. Do not register or contact anyone without explicit user approval.
- Avoid duplicate applications across search results and feed posts. Keep a concise list of jobs reviewed, excluded, and selected with links and reasons.
- Prepare all eligible, non-duplicate matches in newest-first order; do not stop after the strongest match or an arbitrary number of applications. After the user approves the listed batch, apply to every approved eligible job, continuing past a job when its site flow is blocked or it has a critical unanswered field.

## Keep the application run moving

- Complete the eligible searches, profile review, and application preparation in one pass. Use facts from the fresh Naukri resume and the user's Naukri and LinkedIn profiles to fill application fields; do not ask the user mid-run for information already present there.
- Resolve profile/resume conflicts from the available sources before preparing answers. If a material conflict remains for one job, skip that job and continue preparing other matches; collect unresolved conflicts for one concise final report instead of stopping the full run.
- For compensation questions such as current salary, expected salary, or CTC, use the corresponding value from the Naukri profile as the source of truth. Preserve its amount, currency, and whether it is current or expected. If the Naukri profile lacks the exact requested value, leave it unresolved and skip that application if the field is required; do not infer it from the resume or another profile.
- If a required answer is missing or unclear in all three sources, do not guess. Skip that application or unanswered required field where the site allows it, and continue with other eligible jobs. Collect unresolved items for the final report.
- Do not pause between jobs for repeated confirmations. Once applications are prepared, request one batch approval immediately before sending any applications. List each employer, role, application destination, the Naukri resume being sent, and the profile/contact information and material answers that will be shared. Submit the listed applications after approval; if a job or data to be sent changes, get approval for that change before sending it.
- Stop after processing the approved applications and reporting submitted, skipped, and blocked items. Do not continue searching after the final report.

## Prepare and submit

- Tailor answers from the resume and verified profile information. Do not alter the resume or claim qualifications that the user has not supplied.
- Before the batch submit, show the exact employers and jobs, destinations, resume, and application details being transmitted, then wait for the user's approval. Do not submit unlisted applications.
- If a page requires an unsupported step, CAPTCHA, sensitive information not supplied, legal certification, or unclear answer, skip that application and continue with the rest when possible. Never accept terms, attest to facts, pay fees, send messages, or make commitments on the user's behalf without specific approval.
- After submission, confirm the observed result accurately. If not submitted, state why. Do not claim success based only on clicking a button.

## Report

Summarize the number of relevant jobs reviewed and applications submitted, with links and dates. Separate pending user confirmations from completed applications. Include all found walk-in interview details, even when there were no suitable online applications. Be clear about site visibility limits or dates that could not be verified.
