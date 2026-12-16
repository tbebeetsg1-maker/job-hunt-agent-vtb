# 🤖 Job Hunt Agent

**An AI agent that reads my job alert emails, scores every posting against my resume, and sends me one themed daily email with the jobs worth applying to, fully hands-off.**

Built with **n8n** (self-hosted in Docker), the **OpenAI API**, **PostgreSQL**, **Gmail**, and **Power Automate Desktop**, tracked on a **JIRA** Kanban board.

> **Status:** Live and running daily since Dec 2, 2026 · Cloud-ready AWS design documented (kept local at $0) · Extra credit in progress: Power BI comparison

---

## 💡 The problem

Job alerts from LinkedIn, Indeed, Dice, Monster, Glassdoor, Handshake and LandOffer were flooding my inbox: dozens of emails a day, hundreds of listings, mostly repeats and poor fits. Reading them all by hand took real time, and good matches got buried.

## ✅ What the agent does

1. **Reads** new job alert emails from Gmail (LinkedIn, Indeed, Dice, Monster, Glassdoor, Handshake, LandOffer), reading the HTML version when an email's plain text has no links
2. **Extracts** every job listing with AI (title, company, location, work type, salary, apply link)
3. **Verifies** every apply link: the AI returns a link *number*, and code looks up the real URL, so the AI can never invent or miscopy a link
4. **Removes repeats** (the same job across several alerts) and **skips jobs already in the database** before scoring
5. **Scores** each new job 0–100 against my resume and target roles (senior and mid-level titles capped, since I'm targeting 0–2 year roles), assigns a lane (**Primary** = AI automation roles, **Safety** = Data Analyst roles), and explains why in one sentence
6. **Saves** everything to PostgreSQL with duplicate protection
7. **Moves processed alerts to Trash**, only *after* their jobs are safely saved
8. **Emails me one daily report**: the 10 best AI automation jobs + 5 best Data Analyst jobs **I haven't seen yet**, with apply links
9. **Exports a weekly Excel report** (Power Automate Desktop) every Monday

**Human in the loop:** the agent never applies for me. It sorts and recommends; I decide.

---

## 🔄 How it works

```mermaid
flowchart TD
    A[⏰ Hourly 8am–8pm] --> B{Report already<br/>sent today?}
    B -- yes --> Z[Stop]
    B -- no --> C[📬 Gmail:<br/>new job alerts]
    C --> D[🧹 Clean emails<br/>label links]
    D --> E[🤖 AI: extract jobs]
    E --> F[🔗 Verify links]
    F --> G[Remove repeats]
    G --> H{Already in<br/>database?}
    H -- new --> I[🤖 AI: score 0–100<br/>vs my resume]
    I --> J[(🐘 PostgreSQL)]
    H -- known --> K
    J --> K[🗑️ Trash processed alerts]
    K --> L[📧 Daily report email]
    L --> M[Mark jobs as shown<br/>+ log the run]
    J -. weekly .-> N[📊 Power Automate:<br/>Excel report]
```

### Built to run unattended
- **Self-healing schedule:** runs every hour from 8am to 8pm but sends **only one report a day**. If my laptop is off in the morning, the agent catches up within an hour of turning it on.
- **Daily queue:** each job appears in exactly one report (`reported_at`). Leftovers roll forward to the next day, so nothing is lost and nothing repeats.
- **Vacation-proof:** a 14-day search window and the queue mean a week offline loses nothing.
- **Error alerts:** a separate n8n workflow emails me if a scheduled run fails.
- **Auto-start:** Docker Desktop and both containers start automatically with Windows.

---

## 📧 The daily report

- **Today at a Glance:** jobs to apply to today, alert emails read, new jobs saved, new Strong Fits, Strong Fits still in the queue
- **⭐ Top AI Automation Jobs — APPLY** and **🛟 Data Analyst Backup Jobs — APPLY**, each with a score badge, salary when listed, and *"Why it matches"*
- **12 monthly themes:** dark, high-contrast colors and seasonal emojis that change automatically (🎄 in December, 💕 in February…), while the green 🟢 APPLY badges always keep their meaning

<p align="center"><img src="images/daily-report-email.png.png" alt="Daily report email" width="480"></p>

### 📊 The weekly Excel report

Every Monday, Power Automate Desktop exports the last 7 days of Strong and Potential Fit jobs (score 50+), best first, to a dated Excel file.

![Weekly Excel report](images/weekly-excel-report.png.png)

### 🔧 The n8n workflow

![n8n workflow](images/n8n-workflow.png.png)

### 📊 The Power BI dashboard

Power BI Desktop reads the agent's PostgreSQL database (read-only login) and my application tracker, so I can see how the job search is going, not just what came in today. One click on **Refresh** pulls the latest data; a folder query always picks up the newest tracker file, even though its name changes daily.

![Job Hunt Agent Power BI dashboard](images/Job%20Hunt%20Agent%20Dashboard.png)

- **KPI cards:** jobs found, strong matches (score 75+), applications sent, average match score
- **Charts:** jobs by job board, jobs found over time, application status, applications by fit
- **Top Matches table:** highest-scored jobs first, with a link to each posting and a green score scale
- **What it showed:** LinkedIn sends the best matches (about half are strong, vs. about 1 in 5 on Indeed), and every rejection so far came from jobs rated *Not a Fit*, none from *Strong Fit*

---

## 🧰 Tech stack

| Area | Tools |
|---|---|
| Automation | **n8n** (self-hosted), **Power Automate Desktop**, Windows Task Scheduler |
| AI | **OpenAI API** (`gpt-6-luna`), strict JSON-schema structured outputs |
| Data | **PostgreSQL 17**, versioned SQL migrations, ODBC |
| Infrastructure | **Docker Desktop** on WSL2 (Ubuntu), private Docker network |
| Integrations | Gmail API (Google Cloud OAuth 2.0), Gmail REST via HTTP Request |
| Project management | **JIRA** Kanban (built via the Jira REST API), GitHub build log |
| Reporting | **Power BI Desktop** (Power Query, DAX measures) |
| Languages | JavaScript (n8n Code nodes), SQL, PowerShell |

---

## 🔒 Security choices

- n8n and PostgreSQL run on a **private Docker network**, bound to `127.0.0.1` only, so nothing is reachable from outside this PC
- API keys and passwords live only in **n8n's encrypted credential vault**, never in code or GitHub
- A **project-scoped OpenAI key**, so usage and cost are tracked per project
- **Parameterized SQL** everywhere (no SQL injection)
- Power Automate connects with a **read-only database login** (`SELECT` on one table only, read-only sessions) through a Windows DSN, so the password never appears in the flow
- **Google OAuth app moved from Testing to Production**: Testing apps get Gmail sign-ins that expire every 7 days, which would break an unattended agent weekly. With 2-Step Verification on the Google account, a homepage and a [privacy policy](PRIVACY.md), the app was published to Production (single-user and unverified, $0) so the sign-in no longer expires

---

## ☁️ Cloud-ready, by choice

The agent runs on my laptop in Docker, which keeps the cost at **$0**. With the hourly self-healing schedule, a laptop that's off just means the run happens later, so 24/7 hosting isn't needed for one person's job search.

**If it needed to run 24/7, here's how it would move to AWS:**
- **Compute:** one EC2 **t3.small** (2 GB RAM, enough for n8n + PostgreSQL), Ubuntu, in my own VPC
- **Same containers:** the existing n8n and PostgreSQL Docker containers and volumes, started with Docker Compose
- **Security:** a security group allowing only HTTPS, SSH from my IP only, and HTTPS in front of n8n
- **Gmail sign-in:** add the server's HTTPS address as an OAuth redirect URL in Google Cloud
- **Backups:** nightly `pg_dump` of the database to S3
- **Cost control:** an AWS Budget alert, plus EventBridge + Lambda to stop the instance overnight (the same scheduling pattern I've already built in another project)

**Estimated cost:** about $15–18/month for a t3.small running 24/7, versus $0 locally. Not worth it at this scale, but ready if the need changes.

---

## 🗄️ Database

| Table | Purpose |
|---|---|
| `jobs` | Every job found: fingerprint (`job_key`, unique), details, apply link, AI score, lane, reason, status, fit label (generated), `reported_at` |
| `target_roles` | My target job titles (Primary and Safety lanes) |
| `report_log` | One row per daily report: trigger type, emails read, new jobs saved, jobs shown |

Schema changes are versioned migrations in [`sql/`](sql/).

---

## 📈 Results so far

| Metric | Value |
|---|---|
| Alert emails processed | 330+ |
| Unique jobs tracked | 1,000+ |
| Typical daily run | **~3 minutes**, fully automatic |
| Initial backlog run (75 emails, 743 listings) | 39 minutes |
| **Total OpenAI cost** (build + backlog) | **$0.18** (about 1–2¢ per typical day) |
| **Build time** | ~19 hours ([BUILD_LOG.md](BUILD_LOG.md)) |

---

## 🧠 What I learned

- **Trust but verify AI output.** The AI sometimes invented or miscopied URLs, so I replaced every link with a numbered label and resolved the real URL in code.
- **Design for real life.** My laptop isn't on at a fixed time, so the schedule checks hourly and remembers whether today's report already went out.
- **Respect API limits.** Trashing 75 emails at once hit Gmail's rate limit; one at a time with automatic retry fixed it.
- **Least privilege.** Every tool gets only the access it needs, like the read-only database login for Power Automate.
- **Measure everything.** I tracked build time, run time and cost from day one.

---

## 📂 Repository

```
├── README.md         ← you are here
├── BUILD_LOG.md      ← day-by-day build log, time tracking, run log
├── PRIVACY.md        ← privacy policy for the Google OAuth app
├── images/           ← screenshots
├── sql/              ← database setup + versioned migrations (01, 04, 05, 06)
└── workflows/        ← n8n workflow exports (import into your own n8n)
```

> **Using the workflows:** import the JSON files into n8n, then connect your own Gmail, OpenAI and Postgres credentials. Credentials, IDs and personal details were removed before publishing, and the scoring prompt uses a generic candidate profile; replace it with your own resume summary.

## 👩‍💻 Author

**Tabitha Bebee** · AI Automation Engineer | Agentic AI, Workflow Automation & Data Analytics
[Connect with me on LinkedIn](https://www.linkedin.com/in/tabitha-bebee)
