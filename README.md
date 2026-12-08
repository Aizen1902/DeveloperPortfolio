# DeveloperPortfolio

**CS Fundamentals & Career Pathways — Semester 1 Capstone Project**

A complete, beginner-friendly developer portfolio and systems-engineering capstone repository combining Linux system documentation, Bash shell automation, live REST API integration, a single-page technical PDF resume, a multi-semester learning roadmap, and a modern responsive portfolio website ready for GitHub Pages.

---

## Author Details

| Field | Details |
| :--- | :--- |
| **Name** | Yash Sharma |
| **University** | K.R. Mangalam University (KRMU) |
| **Course** | B.Tech Computer Science and Engineering |
| **Specialisation** | Computer Science |
| **Batch** | 2026–2029 |
| **Roll Number** | `2601730495` |
| **Email** | [aizen191609@gmail.com](mailto:aizen191609@gmail.com) |
| **GitHub** | [https://github.com/Aizen1902](https://github.com/Aizen1902) |
| **LinkedIn** | [https://www.linkedin.com/in/yash-sharma-175829432/](https://www.linkedin.com/in/yash-sharma-175829432/) |

---

## Project Objectives

1. **Linux & Binary Fundamentals (Q1):** Profile system hardware and OS details using standard Linux CLI tools (`lscpu`, `free -h`, `lsblk`, `uname -a`, `ps aux`, `df -h`) and demonstrate decimal/binary number system conversions.
2. **Bash Automation (Q2):** Write executable, defensive Bash scripts for automated system diagnostics (`sysinfo.sh`) and timestamped compressed directory backups with persistent logging (`backup.sh`).
3. **REST API & JSON Processing (Q3):** Fetch real JSON payloads from GitHub and JSONPlaceholder APIs using `curl`, explain HTTP status codes (`200`, `404`) and REST architecture, and filter JSON fields using `jq`.
4. **Career Readiness & Web Presence (Q4):** Produce a clean one-page technical resume (`resume.pdf`), define a multi-semester learning roadmap toward AI/ML & Data Science, and publish a responsive portfolio website (`index.html`) on GitHub Pages.

---

## Technologies Used

- **Systems & Scripting:** Linux CLI, Bash (`#!/bin/bash`), `tar`, `awk`, `ps`, `free`, `lscpu`, `lsblk`
- **API & Data Tools:** `curl`, `jq`, REST APIs, JSON
- **Web Development:** HTML5, CSS3 (Grid, Flexbox, Glassmorphism, Responsive Media Queries), Vanilla JavaScript
- **Version Control & IDE:** Git, GitHub, GitHub Pages, VS Code
- **Documentation:** Markdown, A4 Print-to-PDF Resume

---

## Folder Structure

```text
DeveloperPortfolio/
│
├── Linux/
│   ├── system_profile.md       # Hardware/OS table + Binary conversion math & explanation
│   └── commands_output.txt     # Real terminal output capture for ls, ps, df, free
│
├── ShellScripts/
│   ├── sysinfo.sh              # System info & top-3 CPU process report script
│   ├── sysinfo_output.txt      # Captured execution output of sysinfo.sh
│   └── backup.sh               # Timestamped .tar.gz backup script with backup.log
│
├── API/
│   ├── github_profile.json     # Live response from api.github.com/users/Aizen1902
│   ├── sample_posts.json       # Live response from jsonplaceholder.typicode.com/posts
│   └── api_summary.md          # Extracted data, REST concepts, HTTP 200/404, jq filters
│
├── Portfolio/
│   ├── resume.pdf              # One-page technical resume
│   └── learning_roadmap.md     # Semester 1–3+ academic & AI/ML career roadmap
│
├── Screenshots/
│   ├── portfolio_desktop.png   # Desktop view of index.html
│   ├── portfolio_mobile.png    # Mobile responsive view of index.html
│   ├── github_profile.png      # GitHub profile (@Aizen1902)
│   └── linkedin_profile.png    # LinkedIn profile (Yash Sharma)
│
├── .gitignore                  # Ignores Python cache, .env, .DS_Store, archives/logs
├── README.md                   # Project documentation
└── index.html                  # Dark-themed responsive developer portfolio website
```

---

## Capstone Breakdown (Q1 – Q4)

### Question 1 — Linux Commands & System Documentation (`Linux/`)
- **`Linux/system_profile.md`:** Provides a Markdown specification table (`Component` | `Specification`) populated with real outputs from **Ubuntu 26.04.1 LTS (WSL2)** (`lscpu`, `free -h`, `lsblk`, `uname -a`), along with complete step-by-step **Binary Number Representation**:
  - Decimal `75` converted to `1001011₂` via division-by-2 steps.
  - Binary `110101₂` converted to `53₁₀` via positional weights.
  - Explanation of why computers rely on binary (two-state transistors, noise immunity, Boolean logic).
- **`Linux/commands_output.txt`:** Real output capture from `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h` inside Ubuntu 26.04.1 LTS (WSL2).

### Question 2 — Bash Shell Scripting (`ShellScripts/`)
- **`ShellScripts/sysinfo.sh`:** Executable Bash script (`chmod +x`) that prints author metadata, current date/time, CPU model and core count, total/used/available RAM (using `free -h` with `/proc/meminfo` fallback), top processes, and `"Report generated successfully."` Actual output is saved in `ShellScripts/sysinfo_output.txt`.
- **`ShellScripts/backup.sh`:** Executable Bash script (`chmod +x`) that accepts a target folder path, validates argument presence and directory existence, creates `~/DeveloperPortfolio_Backups/`, archives the folder into a timestamped `.tar.gz` file, prints the filename and size, and logs every run to `~/DeveloperPortfolio_Backups/backup.log`.

#### How to Run the Shell Scripts (on Linux or WSL)
```bash
# Make both scripts executable
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh

# Run system info script and save actual output
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt

# Test backup script (example: backing up the API directory)
./ShellScripts/backup.sh API

# Verify backup archive and log
ls -lh ~/DeveloperPortfolio_Backups/
cat ~/DeveloperPortfolio_Backups/backup.log
```

### Question 3 — GitHub & REST API Integration (`API/`)
Live JSON payloads were fetched with `curl`:
- **GitHub User API:** `https://api.github.com/users/Aizen1902` → `API/github_profile.json`
  - Observed verified fields: `login: "Aizen1902"`, `name: null`, `public_repos: 4`, `followers: 0`, `created_at: "2026-11-25T13:45:07Z"`
- **JSONPlaceholder Posts API:** `https://jsonplaceholder.typicode.com/posts` → `API/sample_posts.json` (100 posts)
- **`API/api_summary.md`:** Explains REST API principles, HTTP status codes `200 OK` and `404 Not Found`, and the `jq` filters used to extract profile and post fields.
- **`.gitignore`:** Excludes `pycache/`, `__pycache__/`, `*.pyc`, `.env`, `.DS_Store`, backup archives, and logs.

### Question 4 — Professional Portfolio (`Portfolio/` & `index.html`)
- **`Portfolio/resume.pdf`:** Clean, single-page A4 technical resume featuring Yash Sharma's KRMU B.Tech CSE details, technical skills (`Python`, `HTML`, `CSS`, `Git`, `GitHub`, `VS Code`), `DeveloperPortfolio` capstone summary, and verified links.
- **`Portfolio/learning_roadmap.md`:** Covers Semester 1 foundations, Semester 2 progression (DSA, SQL Databases, Web Development + **freeCodeCamp Responsive Web Design** certification goal), Semester 3+ **AI/ML & Data Science** specialisation, and short-term/long-term career goals.
- **`index.html`:** Responsive dark-mode portfolio with navy/black theme, purple-blue gradient accents, skill category filtering, project cards, roadmap timeline, copy-email toast, and direct PDF resume download.

---

## Screenshots

### Portfolio Website — Desktop View
![Portfolio Website Desktop View](Screenshots/portfolio_desktop.png)

### Portfolio Website — Mobile View
![Portfolio Website Mobile View](Screenshots/portfolio_mobile.png)

### GitHub Profile (`Aizen1902`)
![GitHub Profile](Screenshots/github_profile.png)

### LinkedIn Profile (`Yash Sharma`)
![LinkedIn Profile](Screenshots/linkedin_profile.png)

> **Note on Additional Screenshots:** Capture the following screenshots in your interactive terminal and browser once you finish setting up `jq` and pushing to GitHub:
> 1. `Screenshots/linux_commands.png` — Ubuntu WSL terminal showing `lscpu`, `free -h`, `lsblk`, `uname -a`, and `Linux/commands_output.txt`
> 2. `Screenshots/shell_scripts.png` — Ubuntu WSL terminal showing `./ShellScripts/sysinfo.sh` and `./ShellScripts/backup.sh`
> 3. `Screenshots/api_jq.png` — Terminal running `curl` and `jq` (`sudo apt install -y jq`) on `API/github_profile.json`
> 4. `Screenshots/github_repo.png` — Public `DeveloperPortfolio` repository & GitHub Pages live URL

---

## GitHub Setup & Conventional Commits

The local repository is initialized with Conventional Commits distributed across Q1–Q4. To push to your public GitHub repository **`DeveloperPortfolio`**:

```bash
git remote add origin https://github.com/Aizen1902/DeveloperPortfolio.git
git push -u origin main
```

### Commit History Structure
- `chore: initialize DeveloperPortfolio repository and ignore rules`
- `docs(linux): add system profile and binary conversion math`
- `docs(linux): capture terminal outputs for ls, ps, and df commands`
- `feat(scripts): add sysinfo.sh system reporting script and output`
- `feat(scripts): add backup.sh compressed archive and logging script`
- `feat(api): fetch GitHub and JSONPlaceholder data with API summary`
- `docs(portfolio): add one-page technical resume PDF and career roadmap`
- `feat(web): build responsive dark-theme developer portfolio website`
- `docs(readme): complete capstone documentation and deployment guide`

---

## GitHub Pages Deployment Instructions

1. Push all commits to your public GitHub repository: **`https://github.com/Aizen1902/DeveloperPortfolio`**.
2. Open the repository on GitHub and click **Settings** → **Pages** (in the left sidebar).
3. Under **Build and deployment**:
   - **Source:** Select **Deploy from a branch**.
   - **Branch:** Select **`main`** and folder **`/ (root)`**, then click **Save**.
4. Wait 1–2 minutes and refresh the **Pages** settings page to view your live URL:  
   `https://aizen1902.github.io/DeveloperPortfolio/`
5. Verify that `index.html` loads cleanly and the **Download Resume** button opens `Portfolio/resume.pdf`.

---

## Connect With Me

- **GitHub:** [https://github.com/Aizen1902](https://github.com/Aizen1902)
- **LinkedIn:** [https://www.linkedin.com/in/yash-sharma-175829432/](https://www.linkedin.com/in/yash-sharma-175829432/)
- **Email:** [aizen191609@gmail.com](mailto:aizen191609@gmail.com)
