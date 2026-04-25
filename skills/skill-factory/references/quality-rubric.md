# Skill Quality Rubric (0-12)

Score each category from 0 to 2.

| Category | 0 | 1 | 2 |
|---|---|---|---|
| Discovery quality | Description is vague and lacks triggers | Mentions capability but weak trigger language | Clear capability plus "Use when" phrases users actually say |
| Instruction clarity | High-level advice only | Some actionable steps | Deterministic, ordered steps with clear completion criteria |
| Progressive loading | Monolithic SKILL.md | Partial separation of details | Lean SKILL.md with well-linked references/assets |
| Safety and control | Risky behavior not constrained | Some safeguards | Explicit boundaries and correct invocation mode |
| Portability | Hard-coupled to one client without reason | Mostly portable with minor lock-in | Core format portable; client-specific fields justified |
| Reuse readiness | Single-use and brittle | Reusable with manual edits | Parameterized, template-backed, ready for repeated use |

## Interpretation

- **10-12**: Production-ready
- **7-9**: Good, but revise weak categories
- **0-6**: Rework required before publishing
