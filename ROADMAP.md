# Learning roadmap — flexible 16-week foundation

Version 1.0 | Starts when the first diagnostic is attempted (no artificial completion dates).

## Outcome
Reach working/intermediate competence across Linux, networking, containers, Kubernetes, CI/CD, cloud and core security. Build one integrated fictional application deployment and troubleshoot it. AI fluency and English run throughout. This is a foundation, not a promise of mastery in 16 weeks. Extend up to 24 weeks if labs or recall are weak.

## Principles and sequencing
- Linux and networking start together; Docker begins as soon as basic process/network concepts are understood.
- Kubernetes and CI/CD have early exposure and then depth, because practical work requires them soon.
- Security (identity, TLS, least privilege, supply chain) is integrated from week 1, not deferred.
- Cloud concepts before a single hands-on provider (AWS or Azure); use local emulation or free/low-cost resources when possible and clean up billable resources.
- Keep Java/Spring and basic SQL; no redundant full beginner programming course.
- Use ChatGPT as tutor throughout. AI side experiments are optional and outcome-driven.
- Weekly outcomes, not rigid daily deadlines. A failed checkpoint changes the plan.

## Current Week 1 schedule

Use the [30 Dec–5 Jan practice plan](01-linux/labs/revision-to-day3.md) for this week. Days 1–2 move into a single review block, followed by Day 3 processes and a short networking and HTTP introduction. Carry untested tasks forward.

## Core weeks
| Week | Linux / networking / platform focus | Practical project outcome | AI literacy (light parallel track) | English speaking outcome |
|---|---|---|---|---|
| 1 | Linux files, permissions, processes, services, logs; IP, TCP/UDP basics | Baseline diagnostic; run a local service, explain process and port | Tutor prompts, evidence and handovers | Introduce yourself and explain a process |
| 2 | Linux packages, Bash basics, filesystem/storage; subnetting, routes, DNS, HTTP | Trace a local request; explain a DNS result and failure | Ask for hints, lab rubric, feedback and compact notes | Explain DNS/request flow; present simple |
| 3 | Proxies, load balancing, NAT, firewalls, TLS/PKI; Docker images/containers | Local toy app behind NGINX; containerise it; explain traffic flow | Context windows, structured outputs, source checking | Contrast proxy and reverse proxy; articles/prepositions |
| 4 | Docker networks, volumes, image layers; Git and deployment basics | Reproducible two-container app, config and health check | Run a local model if interested; inputs, outputs, privacy | Describe steps in sequence |
| 5 | Kubernetes architecture, API, nodes, namespaces, workloads | Deploy a toy application in a local cluster | Model weights, tokens, inference and quantisation | Explain Pod vs Deployment |
| 6 | Services, DNS, endpoints, ingress; probes and resource requests | Expose and validate application; diagnose a safe service misconfiguration | Compare model outputs, latency and memory in a small experiment | Explain one incident in past tense |
| 7 | ConfigMaps, secrets, RBAC, persistent storage, Helm basics | Parameterised deployment; demonstrate authorised access and rollback | Tool calling and agent permissions | Describe configuration trade-offs |
| 8 | GitLab CI/CD stages, jobs, runners; artifacts and images | Build/test pipeline for a synthetic Java app | AI coding agent + shared API contract | Present pipeline in 2 minutes |
| 9 | Registry/JFrog concepts, immutable tags/digests, scans and gates | Publish toy image to approved personal registry; test and deploy | MCP concepts and one safe read-only example | Explain a security gate and release flow |
| 10 | Kubernetes operations, rollout, probes, events, capacity; safe rollback | Rehearse a failed release in local lab and recover | AI-assisted debugging with verification | Explain evidence and root cause |
| 11 | Cloud compute, network, IAM, storage, virtualisation, shared responsibility | Design a fictional VPC/VNet architecture; optional small deployment | Hosted vs local inference and cost | Compare two architecture options |
| 12 | Application/infra security: IAM, TLS, LDAP/OIDC concepts, secrets, baseline hardening | Secure a local toy service and verify expected access | RAG concepts and personal notes experiment if desired | Explain authentication vs authorisation |
| 13 | Observability: logs, metrics, traces, health and alerting | Build a basic dashboard or log/metric view for toy workload | Safe tool-based summarisation with fake data | Explain a troubleshooting sequence |
| 14 | Resilience: backups, restore, availability, RPO/RTO; DB/network failures | Restore synthetic data; document recovery and trade-offs | Fine-tuning/LoRA vs RAG; optional creative experiment | Present an availability design |
| 15 | Integrated architecture, supply-chain review, governance, incident response | Review design and security controls; repair selected safe lab issues | Optional personal agent or app feature; test it | Mock interview with follow-ups |
| 16 | Capstone, retrospective, certification and career checkpoint | Demonstrate independent deploy, explanation, validation, diagnosis and rollback | Review actual AI-assisted workflow improvements | 5-minute technical case study |

## Work-aligned fast lane (start during week 1 if needed)
Use personal synthetic labs; real workplace changes require separate approval and controls. Do not transplant real employer configs here.
1. Review container images, ports, environment config and health checks.
2. Create a minimal local Java example with dummy directory integration; use a local mock service, not real LDAP credentials.
3. Containerise, run, inspect logs, validate and document.
4. Deploy to local Kubernetes; Service, optional ingress, ConfigMap/Secret concepts, probes, rollback.
5. Build a small pipeline: test, package, image, registry, scan/report, approved dev deploy, verify, rollback.
6. Return to deeper Linux/networking/Kubernetes lessons. No credential commits; no external access to enterprise systems.

## Checkpoints
- End week 2: explain process, port, DNS, route, permission; demonstrate local service and network diagnostic.
- End week 4: explain and run containers; contrast image/container/VM, proxy and TLS; reproduce a toy request flow.
- End week 7: explain control plane vs worker, deployment vs service, endpoints, ingress, identity and storage. Deploy and recover a toy workload.
- End week 10: explain delivery stages, registry, scan and approval; demonstrate repeatable deployment and rollback.
- End week 16: independent capstone and a mock interview, plus a clean evidence record. If not met, repeat weak modules.

## Optional weeks 17–24 (choose by evidence)
- 17–18: deeper Kubernetes/cloud networking and administration in personal labs.
- 19–20: identity, secure architecture, observability and resilience; close gaps.
- 21–22: one specialization sampler: cloud/infra, defensive security or AI infrastructure/ML foundations.
- 23–24: compare official vacancy requirements, document relevant experience, choose next depth track and first certification if justified.

## Decision after foundation
Compare three tracks across recent official regular recruitment notices (exclude outlier campaigns in a sensitivity check), relevant experience, transferable knowledge, personal interest, salary/benefits and realistic eligibility. Dedicated AI/ML roles may require additional mathematics, statistics, data engineering, model training and evaluation; don't confuse using an LLM with ML engineering. Dedicated security roles may need formally documented security work. Cloud/DevSecOps roles need more than certificates and tool knowledge. Choose one primary depth track, one adjacent supporting track, and retain AI literacy. No fixed certification list until requirements and actual skills are checked. Keep the internal promotion route open, but detailed promotion preparation is deferred.
