# Cybersecurity learning roadmap — flexible 16-week foundation

Version 1.1 | Career focus: regular PSU, public-sector bank and government cybersecurity technical roles | Updated 2026-12-22

## Outcome
Develop working intermediate foundations for defensive security engineering, IAM, cloud security, security operations and assurance. Build one fictional enterprise service, harden it, measure control effectiveness, troubleshoot faults and document audit-ready evidence. The roadmap supports relevant professional growth, not a promise of mastery, eligibility or employment in sixteen weeks.

## Principles
- Linux and networking first, security concepts integrated from day one. Week 1 is the pending seven-day Linux security sprint (PR #3); if its checkpoint fails, repeat weak labs before moving forward.
- Prefer defensive engineering, investigation, architecture, access control and risk-based decisions to tool memorisation. Only practice on synthetic personal lab systems.
- Study one cloud provider after vendor-neutral principles. Containers, Kubernetes and CI/CD are supporting security disciplines, not the primary career objective.
- Governance and regulatory literacy are continuous; verify official current applicability and requirements rather than assuming every organisation follows the same rules.
- Use Hermes for isolated lab setup and evidence collection, ChatGPT or Hermes for guided learning, Hindsight for curated memory. The learner owns reasoning. Retain existing skill IDs; new skills are unassessed.
- Weekly outcomes rather than fixed deadlines; preserve a 20–25-hour sustainable budget and English practice.

## Current Week 1 schedule

Use the [30 Dec–5 Jan practice plan](01-linux/labs/revision-to-day3.md) for this week. Days 1–2 move into a single review block, followed by Day 3 processes and a short networking and HTTP introduction. Carry untested tasks forward.

## Core weeks
| Week | Primary focus / skills | Practical outcome | Interview / assurance focus |
|---|---|---|---|
| 1 | Linux filesystem, users, access, processes, logs, shell, resources, SSH (L01–L05) | Disposable app server: ownership, least privilege, service, logs, backup, guarded private access; fault/recovery | Explain permissions, process vs service, evidence and root cause |
| 2 | IP, CIDR, routing, TCP/UDP, DNS, HTTP (N01–N03) | Trace synthetic traffic; diagnose DNS, route and port faults | Describe end-to-end packet/request flow |
| 3 | NAT, reverse proxy, firewall, segmentation, TLS/PKI (N03–N05, S01) | Private network and TLS-enabled synthetic service; verify allowed/denied access and trust failures | DMZ, WAF vs firewall, certificate chain, least exposure |
| 4 | CIA, threat models, cryptography, IAM, MFA, RBAC, OIDC/LDAP, secrets (S01–S02) | Dedicated identities and synthetic identity provider; positive/negative access tests | Authentication vs authorisation, privilege, key lifecycle |
| 5 | Host hardening and vulnerability lifecycle (L05, S03) | Baseline/patch/permission review, prioritised sample findings, remediation and retest | Risk, CVE/CVSS limitations, exception tracking |
| 6 | Logging, SIEM concepts, alert triage and incident response (O01, S04) | Generate synthetic security events, correlate evidence, triage and document an incident | Detection, escalation, containment decisions and reporting |
| 7 | Cloud fundamentals: compute, networks, storage, IAM, shared responsibility (C01–C02) | Design fictional VPC/VNet with least-privilege access; optional bounded cloud lab | Shared responsibilities, availability, cost and risk |
| 8 | Cloud security (S05, C01–C02) | Review IAM/storage/network configurations, encryption/keys, logs, exposure; document and retest fixes | Cloud misconfiguration and control ownership |
| 9 | Containers and Kubernetes basics (D01–D02, K01–K02) | Run synthetic app; observe workload identity, listening ports, images, network | Container vs VM, image trust, namespace boundaries |
| 10 | Kubernetes security and operations (K03–K04) | RBAC, non-root workload, secrets, network policy and safe rollback | Verify least privilege and recover a failed deployment |
| 11 | Secure delivery and software supply chain (P01–P03) | Build/test/scan synthetic Java artifact and image; gated approval, immutable version and rollback | SAST/SCA, secret scanning, registry trust, false positives |
| 12 | Application and API security (S06, S01) | Threat model synthetic app, inspect auth, input validation and logging; remediate a safe lab finding | OWASP categories, security testing scope and risk |
| 13 | Vulnerability assessment and remediation (S03, S06) | Interpret synthetic VAPT report, validate in owned lab, prioritise, remediate and retest | Distinguish scan result, impact, exploitability, false positive and compensating control |
| 14 | Resilience and recovery (O02, C02) | Backup and restore synthetic service, verify data, measure restoration and discuss RPO/RTO | BCP/DR, change management, recovery evidence |
| 15 | Governance, risk, information systems audit (S02, S07) | Map fictional controls to objectives, evidence, gap severity, remediation owner and closure criteria | Research relevant official RBI/CERT-In obligations and ISO/NIST concepts; distinguish law, guidance, standard and internal policy |
| 16 | Integrated defensive capstone and recruitment checkpoint (X01) | Secure, monitor, assess and recover fictional service; show independent reasoning, evidence, remediation and executive summary | Technical mock interview and official vacancy/experience gap review |

## Work-aligned fast lane
If an approved work-related learning priority arises, practise the relevant concept in a separate synthetic lab: containerise a dummy application, use local mock identity, deploy to lab Kubernetes, build a secure pipeline, verify and roll back. Return to any missed foundations. Never copy real employer configuration, data or endpoints into the learning repo or personal AI.

## Checkpoints
- Week 2: verify Linux permissions, service diagnostics, basic access and network troubleshooting.
- Week 4: demonstrate trust, authentication, authorisation, segmentation and negative access tests.
- Week 6: show defensible vulnerability triage, verified remediation and an incident evidence trail.
- Week 8: explain cloud security controls, responsibility boundaries and configuration failures.
- Week 11: independently review secure workloads and delivery controls; show recovery.
- Week 16: demonstrate integrated defensive controls, practical diagnosis, audit evidence, delayed recall and interview readiness. Repeat unverified skills rather than marking automatic completion.

## Optional weeks 17–24
17–18: deeper host/network/cloud security, IAM or secure platform engineering according to skill gaps.
19–20: SIEM/log analysis and incident response or vulnerability-management depth.
21–22: governance/audit, control testing or security architecture; select one relevant primary depth track and adjacent track.
23–24: compare recent official regular recruitment notices, build truthful professional-experience evidence and choose certifications only if useful against actual requirements.

## Career decision
Cybersecurity is the primary direction; the eventual specialism (security engineering/IAM, cloud security/DevSecOps, SOC/vulnerability management, or information security audit/GRC) depends on verified interest, skill evidence and official role requirements. Record regular vs contractual status, role duties, minimum recognised experience, degrees, certifications, age/category rules, compensation and service conditions; do not infer eligibility or assume vacancies. Keep internal promotion as a backup. AI literacy remains a useful tool, not a separate job target.
