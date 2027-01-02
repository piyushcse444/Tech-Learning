# Progress — authoritative current state

Last assessed 2027-01-02 · Week 1 · Labs A and B complete

Status codes: U unassessed; C concept; G guided practice; I independent; V verified; R revision required. Prior self-reported exposure is not independently tested.

## Starting context
- User reports Java/Spring Boot experience, some Linux and networking familiarity, exposure to enterprise container platforms, deployment, identity and troubleshooting.
- Primary career target is defensive cybersecurity for regular PSU, public-sector bank and government technical posts; specific depth track and eligibility remain evidence-based.
- Upcoming work-aligned learning priorities: Java service migration to containers/Kubernetes, CI/CD and artifact repository concepts.
- ChatGPT or Hermes tutor mode; Hermes for isolated lab execution, Hindsight for curated session memory; one question at a time in voice study. English: grammar + technical speaking.
- Written predictions reviewed. Independent terminal evidence for links recorded.

## Current focus

- [x] Days 1–2 theory covered by learner report on 2026-12-30. L01 remains R pending evidence.
- [x] Reviewed links, FDs, permissions, SUID, SGID, sticky and umask in conversation on 2027-01-01.
- [x] [Lab A evidence](01-linux/labs/revision-to-day3.md#lab-a-evidence--2027-01-01)
- [x] [Lab B investigation](01-linux/labs/revision-to-day3.md#lab-b-evidence)
- [ ] Practice C and delayed recall.
- [x] Read the study rules.
- [x] Discuss filesystem/inodes, links, hierarchy and ordinary rwx permissions.
- [ ] Recheck known-name metadata, directory inheritance, sticky deletion, inode exhaustion and disk accounting.
- [ ] Capture special-bit lab evidence.
- [ ] Complete Linux baseline (L01–L04).
- [ ] Complete networking baseline (N01–N03).
- [ ] Create a disposable local lab plan and take a baseline snapshot where applicable.
- [ ] Record a 60-second English technical explanation.
- [ ] Schedule next session after actual results.

## Skill registry
| ID | Skill | Status | Evidence link / date | Next review |
|---|---|---|---|---|
| L01 | Filesystem, permissions, users | R | [Partial concept assessment, 2026-12-12](01-linux/notes/week1-day1-filesystem-permissions.md#11-checkpoint) and [Lab B](01-linux/labs/revision-to-day3.md#lab-b-evidence) | 2027-01-03 |
| L02 | Processes, signals, services, logs | U | — | — |
| L03 | Shell, redirection, scripting | U | — | — |
| L04 | Packages, storage, resource diagnostics | U | — | — |
| L05 | SSH principles and Linux troubleshooting | U | — | — |
| N01 | IP, subnetting, routes | U | — | — |
| N02 | TCP/UDP, ports, DNS, HTTP | U | — | — |
| N03 | NAT, proxies, load balancing | U | — | — |
| N04 | TLS, PKI, certificate trust, SNI | U | — | — |
| N05 | Firewalls, segmentation, network troubleshooting | U | — | — |
| D01 | Images, containers, networks, volumes | U | — | — |
| D02 | Builds, registries and image lifecycle | U | — | — |
| K01 | Cluster architecture and workloads | U | — | — |
| K02 | Services, DNS, ingress, endpoints | U | — | — |
| K03 | Config, identity, RBAC, storage | U | — | — |
| K04 | Helm, probes, rollouts, troubleshooting | U | — | — |
| P01 | Git, CI jobs/stages/runners | U | — | — |
| P02 | Artifacts, registry and supply chain | U | — | — |
| P03 | Deployment, approvals, verification, rollback | U | — | — |
| C01 | Cloud compute/network/storage/IAM | U | — | — |
| C02 | Availability, resilience and cost | U | — | — |
| S01 | Identity, TLS, secure configuration | U | — | — |
| S02 | Defensive security, governance, risk | U | — | — |
| S03 | Host hardening, vulnerability assessment and remediation | U | — | — |
| S04 | Defensive security monitoring, triage and incident response | U | — | — |
| S05 | Cloud security controls, misconfiguration and assurance | U | — | — |
| S06 | Application/API security and safe findings validation | U | — | — |
| S07 | Information systems audit, governance and control testing | U | — | — |
| O01 | Logs, metrics, traces and incidents | U | — | — |
| O02 | Backups, restore and DR | U | — | — |
| A01 | ChatGPT tutor and prompting | U | — | — |
| A02 | Local model inference and memory | U | — | — |
| A03 | Agents, tools, MCP | U | — | — |
| A04 | RAG, fine-tuning and creative workflows | U | — | — |
| E01 | Grammar and vocabulary | U | — | — |
| E02 | Spoken technical clarity | U | — | — |
| E03 | Interview/incident explanation | U | — | — |
| X01 | Integrated capstone | U | — | — |

## Revision queue
Dates below are proposed retrieval checks based on the conversation checkpoint; practical results remain pending.
| Skill ID | Last checked | Due | Question or gap | Result |
|---|---|---|---|---|
| L01 | 2026-12-12 | 2026-12-13 | Hard vs symbolic link after unlink/recreate; directory x vs file permissions | Link predictions correct by Jan 1. Directory lookup inconsistent. |
| L01 | 2026-12-12 | 2026-12-15 | Explain inode allocation/exhaustion and independently run links lab | Links demonstrated Jan 1. Inode exhaustion pending. |
| L01 / L02 / L04 | 2026-12-12 | 2026-12-19 | Explain deleted-open files, fd vs RAM, df vs du; demonstrate safe example | FD lifetime predicted correctly. Disk comparison and demonstration pending. Previously reversed df and du. |
| L01 | 2026-12-12 | 2026-12-26 | Mixed retrieval: hierarchy, octal mode, least privilege | Pending |
| L01 | 2026-12-12 | 2027-01-11 | Delayed recall and practical recheck | Pending |
| L01 | 2027-01-01 | 2027-01-02 | Predict complete child modes and sticky restrictions, then compare with [lab evidence](01-linux/labs/revision-to-day3.md) | Planned |
| L01 | 2027-01-01 | 2027-01-04 | [Mixed recall](01-linux/revision/questions.md#mixed-permissions) without hints | Planned |
| L01 | 2027-01-02 | 2027-01-03 | Explain owner selection and file write versus parent write, then verify SGID and sticky in C | B demonstrated, C pending |

## Decisions pending
Cloud practice provider; personal lab environment; specific defensive security specialism and certifications (after foundation); regular recruitment eligibility and documented relevant professional experience (verify using official notices). New S03–S07 are planned/unassessed.
