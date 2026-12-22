# Hermes cybersecurity profile kit
These are sanitised templates, not live configuration. The project targets defensive cybersecurity for regular PSU, public-sector bank and government technical roles. Use existing dedicated Hermes profile and configured Hindsight bank when available; create a new profile only when needed. Do not overwrite working local files or expose secrets. Consult the installed Hermes version and current official documentation for exact config keys.

| Template in this folder | Actual destination in selected HERMES_HOME |
|---|---|
| SOUL.md | SOUL.md |
| memories/USER.md | memories/USER.md (merge durable private preferences; preserve existing relevant entries) |
| memories/MEMORY.md | memories/MEMORY.md (merge useful stable facts; not daily session history) |
| config.yaml.example | Review key-by-key in config.yaml; preserve model, endpoint, tool and authentication settings |
| .env.example | Reference only; existing local .env contains secrets, never publish it |
| hindsight/config.json.example | Review partial settings with existing Hindsight config and actual target bank |
| skills/cybersecurity/*/SKILL.md | Copy selected skills into profile skills directory; validate discovery |
The root AGENTS.md is shared project policy; set the profile's working directory to a local clone of Tech-Learning and launch from the repository root. It already supports ChatGPT tutor/Hermes lab mode or Hermes tutor mode. Do not duplicate it in competing project instructions.
## Installation/verification
1. Inspect current profile/version, backup its files privately, and identify current Hindsight bank and provider; do not change inference settings unnecessarily.
2. Selectively merge these templates. Keep actual secrets, SSH identity and host/bank-specific configuration private. Resolve placeholders locally.
3. Start a fresh session in the repo root and check that Hermes reads AGENTS.md and the intended SOUL; verify skill discovery and memory provider status using installed version's commands.
4. Test with a synthetic session ID. Check Hindsight recall/retain and whether auto-retention/mirroring is configured as intended; verify ingestion once without exposing contents or duplicating records. Preserve any separate Hindsight daemon configuration.
5. Verify lab scope, isolation, resource headroom and explicit approval for disruptive or privileged changes. Profile separation is not OS-level sandboxing.
## Notes
Never write live config, .env, personal identifiers, bank-specific details, private memory or real logs into this public repo. If the learner wants curated summaries only, consider disabling normal auto-retain/mirroring only after verifying local plugin support. Keep built-in memory short. Git and PROGRESS.md remain the evidence authority.
