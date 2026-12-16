# Build Log: Job Hunt Agent

A day-by-day record of building an AI job hunt agent with n8n, OpenAI and SQL: what I did, what broke, and how I fixed it.

## ⏱️ Time Tracking

Time tracked task-by-task in a live tracker. Times are estimated from session timestamps.

| Date | Time | Running total |
|---|---|---|
| Nov 11, 2026 | 1h 09m | 1h 09m |
| Nov 16, 2026 | 52m | 2h 01m |
| Nov 18, 2026 | 1h 03m | 3h 04m |
| Nov 19, 2026 | 49m | 3h 53m |
| Nov 23, 2026 | 2h 06m | 5h 59m |
| Dec 1, 2026 | 3h 55m | 9h 54m |
| Dec 2, 2026 | 2h 25m | 12h 19m |
| Dec 3, 2026 | 10m | 12h 29m |
| Dec 4, 2026 | 2h 02m | 14h 31m |
| Dec 7, 2026 | 15m | 14h 46m |
| Dec 8, 2026 | 1h 03m | 15h 49m |
| Dec 9, 2026 | 1h 30m | 17h 19m |
| Dec 11, 2026 | 20m | 17h 39m |
| Dec 13, 2026 | 15m | 17h 54m |
| Dec 15, 2026 | 15m | 18h 09m |
| Dec 16, 2026 | 45m | **18h 54m** |

## ⏱️ Run Log

How long the agent takes to run, and what each run did. Run times come from n8n's own execution records. Starting Dec 2, each daily report also writes a row to the `report_log` table automatically.

| Date | Type | Alert emails | Jobs found | Unique jobs scored | New jobs saved | Run time |
|---|---|---|---|---|---|---|
| Dec 16, 2026 | Manual run after adding Glassdoor (v12) | 12 | 27 | 20 (of 22 unique) | 20 | 1m 21s |
| Dec 16, 2026 | Manual run after reconnecting Gmail | 31 | 355 | 54 (of 150 unique) | 54 | 4m 09s |
| Dec 16, 2026 | Scheduled runs (2 PM, 3 PM): failed, Gmail sign-in expired | – | – | – | 0 | 22s each |
| Dec 15, 2026 | Manual run after Gmail retries (v11) | 26 | 172 | 60 (of 138 unique) | 60 | 6m 07s |
| Dec 15, 2026 | Scheduled run (11:00 AM): failed, Gmail connection dropped | – | – | – | 0 | 29s |
| Dec 14, 2026 | Scheduled run (10:00 AM) | 21 | 206 | 46 (of 133 unique) | 46 | 3m 56s |
| Dec 13, 2026 | Scheduled run (12:00 PM) | 46 | 435 | 115 (of 213 unique) | 115 | 7m 24s |
| Dec 10, 2026 | Scheduled run (2:00 PM), after three DNS failures | 20 | 213 | 77 (of 170 unique) | 77 | 5m 04s |
| Dec 10, 2026 | Scheduled runs (11 AM, 12 PM, 1 PM): failed, DNS error in Docker | – | – | – | 0 | 5s each |
| Dec 9, 2026 | Manual run after the HTML fallback + Monster link fix (v9) | 13 | 162 | 92 (of 94 unique) | 92 | 4m 21s |
| Dec 9, 2026 | Manual runs (3:34, 3:36 PM): failed, a paste error in the Slim step, then the database source rule | 13 | 6 | – | 0 | <1m each |
| Dec 9, 2026 | Scheduled run (11:00 AM) | 10 | 70 | 33 (of 69 unique) | 33 | 3m 55s |
| Dec 8, 2026 | Manual run after the Indeed match fix (v7) | 6 | 6 | 6 (of 6 unique) | 6 | 28s |
| Dec 8, 2026 | Scheduled run (2:00 PM), after reconnecting Gmail | 10 | – | 35 (of 82 unique) | 35 | 2m 15s |
| Dec 8, 2026 | Scheduled runs (11 AM, 12 PM, 1 PM): failed, Gmail sign-in expired | – | – | – | 0 | <1s each |
| Dec 7, 2026 | Scheduled run (12:00 PM), after an 11:00 OpenAI error | 17 | 166 | 48 (of 111 unique) | 48 | 3m 45s |
| Dec 7, 2026 | Scheduled run (11:00 AM): failed, temporary OpenAI server error | 17 | – | – | 0 | 2m 52s |
| Dec 5, 2026 | Scheduled run (3:00 PM) | 8 | 81 | 22 (of 72 unique) | 22 | 1m 25s |
| Dec 4, 2026 | Manual run after the LinkedIn fix (v4) | 6 | 35 | 32 (of 35 unique) | 32 | 1m 34s |
| Dec 4, 2026 | Scheduled run (2:00 PM), 51 known jobs skipped | 8 | 85 | 25 (of 76 unique) | 25 | 1m 31s |
| Dec 3, 2026 | Scheduled run (11:00 AM), 43 known jobs skipped | 8 | 88 | 36 (of 79 unique) | 36 | 2m 10s |
| Dec 2, 2026 | First scheduled run (12:00 PM) | 8 | 70 | 64 | 24 | 2m 53s |
| Dec 1, 2026 | Manual backlog run (Nov 21 – Dec 1) | 75 | 743 | 309 | 300 | 39 min |
| Dec 1, 2026 | Manual catch-up run (Nov 17 – 21) | 16 | 136 | 127 | 58 | 13.5 min |

**Cost:** the only paid service is the OpenAI API (n8n, Docker, PostgreSQL, Gmail API, JIRA and GitHub are free). The project uses its own OpenAI project key, so its cost can be read from OpenAI's Usage page. **Cost so far: $0.18** (Nov 23 – Dec 1: 724 OpenAI requests, about 911K tokens, from the `job-hunt-agent` key, including the full backlog of 91 alert emails). That works out to roughly 1–2 cents for a typical day of new alerts.

---

## Day 1: Wednesday, Nov 11, 2026

### Planning (1:47 – 1:53 PM)
- My instructor recommended building with tools from an AI automation skills list (n8n / Power Automate / Zapier, Python + OpenAI SDK / LangGraph, UiPath, JIRA).
- Compared options and picked an **AI Job Hunt Agent** instead of a basic Gmail auto-responder, so the project covers n8n, AI, a SQL database and JIRA in one build.
- **Plan:** n8n reads my Indeed/LinkedIn job alert emails → AI pulls out job details → AI scores each job (0–100) against my resume → jobs are saved to a SQL table (no duplicates) → I get a morning email with my top matches → I mark jobs as Applied or Skip.
- Set up a build tracker to log every task and minute.

### Install Docker Desktop (1:53 – 2:27 PM)
- Checked for Docker with `docker --version` → not installed.
- Installed it with one command using Windows' package manager: `winget install -e --id Docker.DockerDesktop` → **Successfully installed** (Docker Desktop 4.99.0).
- 🐛 **Problem:** Docker Desktop opened with *"WSL not installed."* Docker on Windows runs on WSL (Windows Subsystem for Linux).
- 🐛 **Problem 2:** `wsl --install` returned *"'wsl' is not recognized."* The cause: I had opened **Windows PowerShell (x86)**, the 32-bit version, which can't see the 64-bit `wsl` command.
- ✅ **Fix:** Ran `C:\Windows\Sysnative\wsl.exe --install` from the same Administrator window. `Sysnative` lets a 32-bit window reach the real 64-bit System32 folder. Ubuntu installed and I created a Linux user.
- ✅ Docker Desktop: **Engine running**.
- **Lesson:** Always open the 64-bit *Windows PowerShell*, not *(x86)*.

### Run n8n in Docker (2:27 – 2:39 PM)
- Started n8n as a container:

```
docker run -d --name n8n --restart unless-stopped -p 5678:5678 -e GENERIC_TIMEZONE=America/Chicago -e TZ=America/Chicago -v n8n_data:/home/node/.n8n docker.n8n.io/n8nio/n8n
```

  - `-d`: runs in the background
  - `--restart unless-stopped`: comes back automatically after a reboot
  - `-p 5678:5678`: n8n opens at http://localhost:5678
  - `-e ...Chicago`: scheduled runs use my local time zone
  - `-v n8n_data:...`: saves workflows to a Docker volume so nothing is lost on restart
- Created the n8n owner account (local only) and activated n8n's free community license (advanced debugging, execution search, folders).
- ✅ n8n is running at `localhost:5678`.

### Create GitHub repo + build log (2:39 – 2:55 PM)
- Created this repo: `job-hunt-agent-vtb`.
- Added this build log. 🤖 Agentic touch: I had my AI assistant (Claude) open GitHub in my browser and commit this file for me.

**Day 1 time so far:** about 1 hour 10 minutes

---

## Day 2: Monday, Nov 16, 2026

### OpenAI API key (4:00 – 4:15 PM)
- Created a **separate API key just for this project** instead of reusing a key from another build. Why: if one key leaks I can revoke it without breaking other projects (least privilege), and OpenAI's usage page shows this project's cost on its own.
- Saved the key in **n8n's encrypted Credentials vault** (never in a workflow file or on GitHub). ✅ *Connection tested successfully.*

### Job alert setup: Dice + Monster (4:15 – 4:43 PM)
- Added **Dice** and **Monster** as sources alongside Indeed and LinkedIn. The agent reads alert *emails*, so any job board that emails alerts can plug in; the AI step handles each site's different email format (source-agnostic design).
- Updated my target roles to match my new positioning: **AI Automation Engineer | Agentic AI, Workflow Automation & Data Analytics**.
- **Dice:** daily alerts for AI Automation Engineer, Automation Engineer, Workflow Automation, Integration Analyst, Integration Engineer, GenAI Engineer, Data Analyst, AI Solutions Analyst and AI Implementation Analyst, each as a Remote alert + a local alert.
- 🐛 **Problem:** 3 of my "local" Dice alerts had silently kept the Remote filter from the previous search, so they would only send remote jobs (duplicates) and miss local hybrid/onsite jobs. ✅ **Fix:** deleted and re-created them with Remote off. **Lesson:** check the filter tags on every saved search.
- **Monster:** hit Monster's **10-alert limit**. Removed 4 old DBA alerts that no longer fit my focus, kept Database Analyst, and filled the rest with Remote-only alerts (Dice already covers local).
- 🤖 Claude created the Monster alerts for me in my browser.

### JIRA board (4:43 – 4:52 PM)
- Created a free JIRA Cloud site and a **Kanban** space: **Job Hunt Agent (key `JHA`)**.
- 🤖 Instead of clicking through the setup screens, Claude built the board with the **Jira REST API**: 6 epics (one per phase), 20 linked tasks, and 2 bugs for the Day 1 WSL issues (JHA-27, JHA-28), with statuses matching my build tracker.

**Day 2 time:** about 52 minutes · **Running total:** about 2 hours

---

## Day 3: Wednesday, Nov 18, 2026

### Database design (3:22 – 3:31 PM)
- Picked **PostgreSQL** (free, runs in Docker next to n8n, built-in n8n node, in-demand skill).
- Designed two tables:
  - **`jobs`**: one row per posting, with a `job_key` fingerprint (company | title | location) so the same job sent by two boards is stored once. Links differ per site, so the URL can't be the key.
  - **`target_roles`**: the titles the AI scores against, with a Primary/Safety lane and an on/off switch, so I can change targets with one line of SQL instead of editing the workflow. Seeded 11 titles.

### PostgreSQL in Docker + n8n connection (3:31 – 3:59 PM)
- Started PostgreSQL 17 as its own container (`jobhunt-db`, port 5432, persistent volume).
- 🐛 **Problem:** `docker run` failed with *"failed to connect to the docker API"*. Cause: Docker Desktop wasn't running after a reboot. ✅ **Fix:** started Docker Desktop, waited for *Engine running*, re-ran. (JHA-30)
- 🐛 **Problem:** locked out of n8n (owner password lost). ✅ **Fix:** `docker exec -u node -it n8n n8n user-management:reset` + `docker restart n8n`, then recreated the owner account. Saved credentials (OpenAI key) survived because they live in the Docker volume. (JHA-31)
- Created the n8n **Postgres** credential. Host is `host.docker.internal`, not `localhost`: inside the n8n container, *localhost* means the container itself.
- 🤖 Claude built and ran a **DB Setup** workflow in n8n that creates both tables, CHECK rules, indexes, and a **trigger** that auto-stamps `status_updated_at` when a job's status changes. Verified: `target_roles` = 11 rows, `jobs` = 0.
- Script saved to GitHub: [`sql/01_create_tables.sql`](sql/01_create_tables.sql).

### Schema changes after reviewing my manual tracker (3:59 – 4:10 PM)
- Compared the design to the job tracker I keep with ChatGPT. Decided to keep the two **separate** and compare them later in Power BI (manual vs. automated tracking).
- **Migration 02:** `source` limited to LinkedIn, Dice, Indeed, Monster.
- **Migration 03:** full status pipeline (New, Skip, Applied, Recruiter Contact, Interview, Offer, Rejected, No Response) and a **generated `fit_label` column** (Strong Fit 75+, Potential Fit 50–74, Not a Fit under 50) so the agent speaks the same language as my tracker. Fit stays separate from outcome, so a rejection doesn't erase that a job was a good match.

### Design decisions (4:10 – 4:25 PM)
- **One daily report email** (instead of dozens of alert emails): today's numbers, top matches with apply links, a safety-lane section, and my pipeline.
- **Alert emails go to Trash after processing**, but only *after* their jobs are saved, so a failed run never loses a job.
- **The agent never applies for me.** It sorts and scores; I review and apply (human in the loop).

**Day 3 time:** about 1 hour 3 minutes · **Running total:** about 3 hours 4 minutes
---

## Day 4: Thursday, Nov 19, 2026

### Job alert sources (3:40 – 4:02 PM)
- **LinkedIn:** alert already matched my target titles (AI Automation Engineer, Automation Engineer, AI Engineer, Data Analyst), daily by email. Kept "Top job picks" on; the AI score will filter weak picks.
- **Indeed:** I had job *preferences* but no saved-search *alerts*. Created 8 daily alerts (4 titles × Remote + local).
- Found that every job site sends alerts to the same Gmail inbox, so the agent only needs **one** Gmail connection.
- Decision: the first run will also process saved alerts from the **last 7 days** (real test data on day one).

### Gmail connection via Google Cloud OAuth 2.0 (4:02 – 4:29 PM)
- Self-hosted n8n needs its own Google app to read Gmail, so I set it up in **Google Cloud**:
  1. Created a project (`Job Hunt Agent`) and enabled the **Gmail API**
  2. Configured the **OAuth consent screen** (External, Testing mode, my inbox as the only test user, so no Google app review is needed)
  3. Created an **OAuth Web client** with n8n's redirect URI (`http://localhost:5678/rest/oauth2-credential/callback`)
  4. Added a **Gmail OAuth2** credential in n8n and signed in: *Account connected* ✅
- Skipped the Google Cloud \$300 free trial (not needed; the Gmail API is free).
- All three connections are now in place: **Gmail** (email in), **OpenAI** (AI brain), **PostgreSQL** (memory).

**Day 4 time:** about 49 minutes · **Running total:** about 3 hours 53 minutes

---

## Day 5: Monday, Nov 23, 2026

### Security: private Docker network (10:07 – 10:21 AM)
- Created a private Docker network (`jobhunt-net`) and recreated the database and n8n containers on it.
- Both are now bound to **127.0.0.1 only**, so nothing outside this computer can reach them. Data and credentials stayed safe in their Docker volumes.

### Gmail step: reading the job alerts (10:21 – 11:00 AM)
- Built the **Job Hunt Agent** workflow: manual trigger → **Get job alert emails** (Gmail).
- First search also caught LinkedIn invitations and Dice "profile viewed" emails, so I locked it to the 4 alert senders (plus subject "job alert" for Dice/Monster) and excluded the "is now active" confirmations.
- Added a Code node, **Slim emails for AI**, that cleans tracking links down to the real job link and cuts the email text from about 310K to 94K characters (cheaper and faster AI calls).

### AI step: pulling out job details (11:10 AM – 12:23 PM)
- **Model:** OpenAI `gpt-6-luna` (GPT-4 models are being retired, and Luna is cheaper than the mini models) with a **strict JSON schema**, so every answer has the same shape.
- **Problem:** the AI sometimes invented links (`jk=missing`) or miscopied long ones.
- **Fix ("trust but verify"):** the Code node now swaps every link for a label like `[LINK 3]`. The AI only returns the **link number**, and a new **Resolve links + verify** Code node looks up the exact URL and drops any job whose number doesn't match a real link.
- **Test run:** 32 of 32 emails recognized as job alerts, **308 jobs** extracted, every link number valid, **167 unique jobs** (the rest are the same job in more than one alert; the database will skip those).
- **Plan change:** the Power Automate Desktop weekly Excel export is now part of the core build, not extra credit.

**Day 5 time:** about 2 hours 6 minutes · **Running total:** about 5 hours 59 minutes

---

## Day 6: Tuesday, Dec 1, 2026

### AI match scoring (10:11 – 10:49 AM)
- Reconnected Gmail. **Fix:** the sign-in only works when n8n is opened at `localhost:5678`; opening it at `127.0.0.1:5678` gives "Unauthorized", because Chrome treats them as different sites.
- Added **Remove repeat jobs** (by `job_key`), so the AI scores each job only once.
- Added **AI – Score jobs** (`gpt-6-luna`, strict JSON schema): a 0–100 `match_score`, a `lane` (Primary = AI automation roles, Safety = Data Analyst roles) and a one-line `match_reason`. The candidate profile was rebuilt from my actual resume.

### Save, trash and the first real run (10:49 – 11:57 AM)
- **Migration 04:** added the `lane` column.
- **Save jobs to DB:** a parameterized `INSERT … ON CONFLICT (job_key) DO NOTHING`, so a repeat job never overwrites an existing one, and no SQL injection is possible.
- **Move alerts to Trash:** Gmail's trash API, called only after the jobs are saved. **Broke:** 75 requests at once got a "too many requests" error. **Fix:** send one at a time with automatic retry.
- **Backlog cleared:** 91 alert emails → 879 listings → 358 new jobs saved, and every alert moved to Trash.

### Daily report email (1:39 – 3:20 PM)
- **Get report data** (one SQL query) → **Build report email** (HTML) → **Send daily report** (Gmail).
- **Any alerts?** fork: the report is still sent on days with no new alerts.
- **Design (with JGV2):** 12 dark, high-contrast monthly themes, a green 🟢 APPLY badge on every job, and a "Today at a Glance" summary. I removed the pipeline section because nothing updates job statuses yet.
- **Migration 05 (`reported_at`) = a daily queue:** each email shows the 10 best AI Automation jobs + 5 Data Analyst jobs I haven't seen yet, then marks them as shown. Every job appears exactly once, and leftovers roll to the next day.
- **Error Alerts** workflow: emails me if a scheduled run fails.

### Running on its own (3:50 – 4:13 PM)
- **Migration 06 (`report_log`):** one row per day a report is sent.
- **Self-healing schedule:** runs every hour from 8am to 8pm, but first checks *"Has a report already gone out today?"* If yes, it stops in about a second. If my PC is turned on late, the agent still runs within the hour, with only one report per day.
- Search window widened to **14 days**, so a vacation never drops alerts.
- Docker Desktop starts at sign-in, and both containers restart automatically.

### Power Automate prep (4:13 – 4:18 PM)
- Confirmed the database is reachable only from this PC (`127.0.0.1:5432`), and installed the PostgreSQL ODBC driver for Power Automate Desktop.

**Day 6 time:** about 3 hours 55 minutes · **Running total:** about 9 hours 54 minutes

---

## Day 7: Wednesday, Dec 2, 2026

### First hands-off run
- The hourly schedule fired at **12:00 PM** on its own: 8 alert emails → 70 jobs found → 64 scored → 24 new jobs saved, report emailed, all in **2m 53s**.
- The once-a-day guard worked: the 1 PM and 2 PM runs saw the `report_log` row and stopped in about a second.

### Weekly Excel report with Power Automate Desktop
- **Read-only database role (`pa_reader`):** can only read the `jobs` table, so the export can never change data.
- **ODBC connection:** a Windows data source (`JobHuntDB`) using the PostgreSQL ODBC driver.
- **Flow:** SQL query (last 7 days, score 50+) → Excel with column headers → saves `JobHunt_Week_yyyy-MM-dd.xlsx` to a reports folder (creates the folder if it's missing).
- **Broke:** the file never saved. **Fix:** "Close Excel" was inside the If block; moved it below End.
- **Broke:** dates showed a time of 0:00. **Fix:** format the date in SQL (`to_char`, MM/DD/YYYY, Chicago time).
- **Schedule:** Windows Task Scheduler runs it every Monday at 11 AM (catches up if the PC was off). **Broke:** a "run this flow?" pop-up blocked it. **Fix:** a registry setting turns off the prompt, which only took effect after restarting Power Automate's background process.

### Skip jobs already in the database
- New steps before AI scoring: **Find known jobs** (one SQL query for all job keys) → **Keep only new jobs** → **Any new jobs?** Jobs already saved are no longer sent to OpenAI, so daily runs are faster and cheaper. To verify on the first run with new alerts.

### Portfolio
- README: flow diagram, screenshots (daily email, weekly Excel, n8n canvas), SQL migrations and both workflows exported without credentials or personal details.
- **Cloud-ready, by choice:** documented how it would move to AWS EC2, but kept it on my PC to keep the cost at $0.

**Day 7 time:** about 2 hours 25 minutes · **Running total:** about 12 hours 19 minutes

---

## Day 8: Thursday, Dec 3, 2026

### Skip-known-jobs test passed
- Scheduled run at **11:00 AM**: 8 alert emails → 88 jobs found → 79 unique.
- **43 were already in the database** and were skipped before AI scoring, so only **36 new jobs** were sent to OpenAI, scored and saved.
- Report emailed and alerts moved to Trash in **2m 10s**. Later runs saw the `report_log` row and stopped in under a second.
- **Core build complete.** Next: first weekly Excel export (Mon, Dec 7), then the Power BI extra credit.

**Day 8 time:** about 10 minutes · **Running total:** about 12 hours 29 minutes

---

## Day 9: Friday, Dec 4, 2026

### Missed LinkedIn emails (bug + fix)
- **Broke:** several LinkedIn emails stayed in my inbox ("X is hiring for Y", "New jobs similar to…"). The Gmail search only matched LinkedIn's job alert sender (`jobalerts-noreply@linkedin.com`), but these recommendation emails come from `jobs-noreply@linkedin.com`, so the agent never read them.
- **Fix:** added that sender to the **Get job alert emails** search, while skipping "apply now" saved-job reminders and application updates. Published as **v4**.
- **Result:** a manual run read 6 of those emails → 35 jobs → **32 new jobs** scored and saved in 1m 34s. Roles that would have been missed are now in the database.
- **Lesson:** the **Execute workflow** button used the hourly trigger, which stopped at the once-a-day check. To force a run, start it from the manual trigger.

### Power BI dashboard (extra credit)
- **Data:** connects to PostgreSQL with the read-only `pa_reader` login (Import mode), plus my application tracker. A folder query always picks the **newest** tracker file, so the file name can change daily and **Refresh** still works.
- **Measures (DAX):** Jobs Found, Strong Matches (score 75+), Applications Sent, Avg Match Score, and an Email Date column so the trend groups by day.
- **Visuals:** 4 KPI cards, jobs by job board, jobs found over time, application status, applications by fit, and a Top Matches table with clickable links and a green score scale.
- **Design:** bright theme with colors that mean something (green = strong match, blue = applied, orange = rejected, purple = recruiter contact), rounded borders, bold titles and a teal header.
- **Broke:** a new column landed in the wrong table, and an "Email Date" formula was first created as a measure. **Fix:** create the column from the table's own right-click menu.
- **What it showed:** LinkedIn sends the best matches (about half are strong, vs. about 1 in 5 on Indeed). Every rejection so far came from jobs I rated **Not a Fit**, none from Strong Fit. Focusing on the agent's top-scored jobs is the right call.

**Day 9 time:** about 2 hours 2 minutes · **Running total:** about 14 hours 31 minutes

---

## Day 10: Monday, Dec 7, 2026

### First Monday check-in
- Gmail reconnected from the weekly reminder, and the **first scheduled weekly Excel export** ran at 11 AM.

### Temporary OpenAI error (bug + fix)
- **Broke:** the 11:00 AM run stopped at **AI – Score jobs** with an OpenAI server-side error ("The service was not able to process your request"). Nothing was saved or trashed, so no data was lost.
- **Self-healed:** the 12:00 PM run picked up all 17 alert emails and saved 48 new jobs in 3m 45s.
- **Fix:** turned on **Retry On Fail** for both AI steps (3 tries, 5 seconds apart) and published **v5**. A short OpenAI hiccup now retries quietly instead of failing the run.

**Day 10 time:** about 15 minutes · **Running total:** about 14 hours 46 minutes

---

## Day 11: Tuesday, Dec 8, 2026

### From Testing to Production: the weekly Gmail sign-in
- **Broke:** the 11 AM, 12 PM and 1 PM runs stopped at **Get job alert emails**: the Gmail credential "needs to be reconnected."
- **Root cause:** my Google OAuth app was still in **Testing** status. Google expires refresh tokens for Testing apps after **7 days**, so the agent would break every week, a setting that's fine while building but not for something that runs on its own.
- **Fix (test → production):**
  1. Turned on **2-Step Verification** for the Google account (Google Cloud now requires it to open the console).
  2. Completed the app's **Branding** page with a homepage (the GitHub repo) and a short [privacy policy](PRIVACY.md), which Google requires before publishing.
  3. **Published the OAuth app to Production.** It stays unverified: it's a single-user app, it isn't listed anywhere, and verification (a paid security review) is only needed for apps other people sign in to. Cost: **$0**.
  4. **Reconnected Gmail** so the new sign-in is the long-lasting kind. Check on Dec 15 that it keeps running without a reconnect.
- The 2:00 PM run caught up automatically: 10 alert emails, 35 new jobs, report sent.

### Missed Indeed "job match" emails (bug + fix)
- **Broke:** Indeed sends two kinds of email: saved-search alerts (`donotreply@jobalert.indeed.com`) and "you could be a strong match" picks (`donotreply@match.indeed.com`). The agent only searched for the first, so 6 match emails were skipped.
- **Second issue:** match emails wrap the **View job** link in an encoded tracking link (`cts.indeed.com/v3/…`). The **Slim emails for AI** step only keeps link styles it knows, so it dropped the link and the job was filtered out.
- **Fix:** added the sender to the search (**v6**) and taught the Slim step to keep a `cts.indeed.com` link **only when it follows "View job"**, skipping the Yes/No/Maybe and profile links that use the same wrapper (**v7**). A **Handshake** source label is in place for when Handshake emails start arriving.
- **Result:** a manual run scored and saved all 6, including **AI Analyst at MedSR (80)** and **AI Solutions Specialist at Aetna (78)**.

**Day 11 time:** about 1 hour 3 minutes · **Running total:** about 15 hours 49 minutes

---

## Day 12: Wednesday, Dec 9, 2026

### Missed job emails: two new boards and a sender change
- **Found:** checking the inbox by hand turned up emails the agent never read: **Monster** alerts from a new sender (`alerts@mg.alerts-monster.com`), **Handshake** digests, and a **LandOffer** job email.
- **Fix 1 (search, v8):** added the three senders to **Get job alert emails** and gave the Slim step **Handshake** and **LandOffer** source labels.
- **Fix 2 (database):** the first manual run failed at **Save jobs to DB**. The `jobs_source_check` rule only allowed the original four boards. Migration [`sql/07_expand_source_check.sql`](sql/07_expand_source_check.sql) widens it to six.

### Emails with no links in the plain text (bug + fix)
- **Broke:** the next run read Monster and Handshake emails but found **0 job links** in them. Monster's emails have **no plain-text version at all** (HTML only), and Handshake's plain text lists the jobs but leaves the links out. The AI only sees the plain text, so it had nothing to point to.
- **Fix:** when the plain text has no links, **Slim emails for AI** now converts the HTML version to text and keeps each link right after its words.
- **Second issue:** Monster wraps each job link in an encoded tracking link that ends in `/signature`. The decoder expected `.signature`, so it read garbage. It now splits on either, reads the real link, and keeps only links that carry a job ID (skipping resume, settings and app-store links). Published as **v9**.
- **Tested first:** before publishing, I ran the new code against the failed run's real emails right in the browser: 2 to 22 job links per Monster email, 11 to 20 per Handshake email, 7 for LandOffer.
- **Result:** a manual run read **13 emails** → 162 jobs → 94 unique → **92 new jobs** scored and saved in 4m 21s, and all 13 emails moved to Trash.
- **Lesson:** job boards change their emails without notice. A quick look at the inbox every week or two catches what the agent quietly misses.

**Day 12 time:** about 1 hour 30 minutes · **Running total:** about 17 hours 19 minutes

---

## Day 13: Thursday, Dec 10 – Friday, Dec 11, 2026

### Late report: DNS inside Docker
- **Broke:** the laptop started around 10 AM, but the 11 AM, 12 PM and 1 PM runs all failed at **Get job alert emails** with "The DNS server returned an error." The laptop was online, but Docker's own network couldn't look up Gmail's address yet.
- **Self-healed:** Docker refreshed its settings, and the 2 PM run saved 77 new jobs. n8n doesn't make up missed runs, so the 10 AM slot (laptop off) was simply skipped.

### Scoring: targeting 0–2 years of experience (v10)
- **Problem:** some top matches were really mid-level (3–5 years). The AI only sees what the alert email shows (title, company, location, pay), never the full description, and the profile listed 10+ years of business experience, so mid-level roles looked like a fit.
- **Fix:** added an **Experience level** section to the scoring prompt. Senior signals (Senior, Lead, Principal, Staff, Manager, Architect, level III+) cap the score at 45; mid-level signals (level II, "3+ years") cap it at 60; very high pay ($130k+) caps it at 70; entry signals (Junior, Associate, Apprentice) add a few points. The match reason now says when the level lowered a score.
- **Result (first run with it):** Lead AI Automation Engineer **40**, Senior GenAI Solutions Architect **45**, Principal Data Analyst **45**. Before, titles like these scored in the 80s.
- **Next, if needed:** open the full posting only for jobs scoring 75+, to catch "3–5 years" hidden in the description.

**Day 13 time:** about 20 minutes · **Running total:** about 17 hours 39 minutes

---

## Day 14: Sunday, Dec 13, 2026

### Power BI refresh error (bug + fix)
- **Broke:** Refresh failed: *Column 'Company' in table 'Applications' contains a duplicate value.* Power BI had linked the two tables by company as **one-to-many**, assuming each company appears once in the application tracker. Two applications to the same company broke that rule, and the jobs table error was fallout from the cancelled refresh.
- **Fix:** changed the relationship to **many-to-many** (same filter direction). Refresh works again.
- Power BI Desktop has no refresh-on-open option, so the routine is: start Docker, open the file, click **Refresh**.

### Cost monitoring
- Set the OpenAI monthly budget to **$5** (was $100), with email alerts at **$2** and **$4**. Hard limit left off so the agent never stops mid-month. Spend so far: about **$0.30 a month**.

**Day 14 time:** about 15 minutes · **Running total:** about 17 hours 54 minutes

---

## Day 15: Tuesday, Dec 15, 2026

### Gmail connection dropped (bug + fix, v11)
- **Broke:** the first run after starting the laptop failed at **Get job alert emails**: "The connection to the server was closed unexpectedly." Same pattern as Dec 10: the network wasn't settled yet.
- **Fix:** turned on **Retry On Fail** for the Gmail step: 5 tries, 5 seconds apart (n8n's maximum). Safe to retry because the step only reads email.
- **Result:** a manual run read **26 emails** → 172 jobs → **60 new jobs** saved in 6m 07s.

**Day 15 time:** about 15 minutes · **Running total:** about 18 hours 9 minutes

---

## Day 16: Wednesday, Dec 16, 2026

### Gmail sign-in expired again
- **Broke:** the 2 PM and 3 PM runs failed: the Gmail credential "needs to be reconnected." The n8n credential page still said **Account connected**, but Google had expired the sign-in behind it.
- **Checked:** the Google Cloud console shows the app **In production**. The Dec 8 sign-in still lasted almost exactly 7 days, so it was most likely issued before the Production change took effect. Google doesn't upgrade a sign-in it already issued.
- **Fix:** reconnected with **Switch account** (the first sign-in made while the app was definitely in Production) and ran the report manually: 31 emails, 54 new jobs.
- **Follow-up:** check on Dec 23–24 that it's still running. If it expires again, switch the Gmail step to a **Gmail App Password**, which doesn't expire.

### New job board: Glassdoor (v12)
- Glassdoor sends jobs from two addresses: `noreply@` (job alerts and "great fit" digests) and `info@` (recruiter picks). Most emails are HTML-only, which the HTML fallback from Day 12 already handles.
- Every Glassdoor job link carries a job ID. The Slim step turns it into a short, clean job link and drops the tracking.
- **Changes:** migration [`sql/08_add_glassdoor_source.sql`](sql/08_add_glassdoor_source.sql), a Glassdoor source label and link rule in **Slim emails for AI**, and both senders in the Gmail search.
- **Tested first:** before publishing, the link rule was checked against 12 real Glassdoor emails: 1 to 5 jobs per job email, each label right next to its job title.
- **Result:** a manual run read **12 Glassdoor emails** → 27 jobs → **20 new jobs** saved, top match **85**, and all 12 emails moved to Trash.

**Day 16 time:** about 45 minutes · **Running total:** about 18 hours 54 minutes
