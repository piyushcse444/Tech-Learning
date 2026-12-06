# Tech Learning — Piyush's technical growth system

Version: 1.0 | Initialised: 2026-12-06

## Purpose
Build transferable technical expertise while continuing a stable public-sector IT career. The goal is meaningful salary progression and credible options for regular specialist posts, not a job change at any cost. Keep Cloud/DevSecOps, Information Security and AI infrastructure/AI engineering open until there is enough evidence to choose. Enjoy creative personal AI projects without turning them into another compulsory job.

## Start here
1. Read [AGENTS.md](AGENTS.md) for the tutor's rules.
2. Read [ROADMAP.md](ROADMAP.md) for the weekly plan and [LEARNING_REGIMEN.md](LEARNING_REGIMEN.md) for daily execution.
3. Open [PROGRESS.md](PROGRESS.md). This is the authoritative skill status; prior experience is not a passed assessment.
4. Start the baseline diagnostic in [01-linux/labs/000-baseline.md](01-linux/labs/000-baseline.md) and [02-networking/labs/000-baseline.md](02-networking/labs/000-baseline.md).
5. At the end of a session, update only the relevant notes, revision questions, progress, and learning log. Save a Git commit after reviewing the diff.

## Repository map
| Path | Purpose |
|---|---|
| AGENTS.md | Persistent instructions for any AI tutor or coding assistant |
| ROADMAP.md | 16-week core curriculum, checkpoints and optional extension |
| LEARNING_REGIMEN.md | Time budget, daily/weekly routine, review rules |
| PROGRESS.md | Current position and skill evidence |
| LEARNING_LOG.md | Append-only history of actual sessions |
| HANDOVER.md | Compact resume context for a fresh AI conversation |
| DECISIONS.md | Roadmap decisions and reasons |
| 01-linux/ | Linux and shell administration |
| 02-networking/ | Networking and request-flow architecture |
| 03-cloud-devsecops/ | Containers, Kubernetes, cloud, delivery, security, monitoring |
| 04-ai/ | AI tutor skills, models, agents, MCP and creative experiments |
| 05-english/ | Spoken/written English and interview practice |
| 06-projects/ | Integrated personal labs and reproducible projects |
| 07-career/ | Sanitised experience, recruitment evidence and decision criteria |
| templates/ | Reusable records and assessment formats |

## Git workflow (Windows CMD)
After extracting the ZIP, open CMD in the tech-learning folder. For a new empty private GitHub repository only:
```cmd
git init
git add .
git diff --cached --stat
git commit -m "Initial learning roadmap and tutor instructions"
git branch -M main
git remote add origin YOUR_PRIVATE_REPOSITORY_URL
git push -u origin main
```
If using an existing remote with history, clone it first and copy reviewed files into the clone; do not force-push or overwrite history. A private repo is not an approved place for confidential employer information.

## Restart prompt
Read AGENTS.md, ROADMAP.md, LEARNING_REGIMEN.md, PROGRESS.md and HANDOVER.md. Read the relevant subject files and recent log entries. State the current topic, evidence and next action, then teach one small section. Don't mark anything mastered without evidence. If you cannot read or modify my repository, say so and return exact Markdown changes for me to apply.

## Boundaries
Personal labs and synthetic data only in this repository. Never upload real bank architecture, internal names, endpoints, private keys, configuration dumps, customer data, restricted code or employer logs. Keep authorised workplace work and personal projects separate. Use only approved workplace systems and scope for real work. Obtain required employer permission before commercial activity.
