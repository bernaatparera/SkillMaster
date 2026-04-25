---
name: skill-factory
description: Create, refine, and validate new Agent Skills from a capability request. Use when you need to build reusable skills with strong trigger wording, clear procedures, and portable structure.
when_to_use: Use for requests like "create a new skill", "turn this workflow into a skill", or "improve an existing SKILL.md".
argument-hint: "[skill-name] [capability]"
arguments:
  - skill_name
  - capability
disable-model-invocation: true
allowed-tools:
  - Read
  - Write
  - Edit
  - MultiEdit
  - Glob
  - Grep
  - Bash(mkdir *)
  - Bash(find *)
  - Bash(ls *)
  - Bash(python *)
---

# Skill Factory

Build production-ready skills quickly, with predictable quality.

## Goal

Generate or upgrade a skill at `./.claude/skills/$skill_name/` (or equivalent requested location), including:

1. A valid `SKILL.md`
2. Supporting templates, references, and scripts as needed
3. Invocation examples
4. A quality pass using the [rubric](./references/quality-rubric.md) and [checklist](./assets/new-skill-checklist.md)

## Inputs

- `skill_name`: kebab-case name for folder and frontmatter `name`
- `capability`: what the skill should accomplish and when it should be used
- Optional constraints: target tools, portability requirements, manual-only vs auto-invocation

If arguments are missing, ask for them before writing files.

## Workflow

1. **Clarify scope and side effects**
   - Classify the target as reference-only, workflow, or side-effecting automation.
   - If side effects exist (for example deploy/commit/notify), keep `disable-model-invocation: true` unless the user explicitly requests automatic invocation.

2. **Choose compatibility profile**
   - Start with Agent Skills core fields (`name`, `description`).
   - Add platform-specific fields only when they are justified by the task.
   - Keep instructions portable by default.

3. **Scaffold the directory**
   - Create `SKILL.md` first.
   - Add `assets/`, `references/`, and `scripts/` only when they improve reuse or reliability.

4. **Write discovery-first frontmatter**
   - `name` must match the folder name exactly.
   - `description` must include both:
     - what the skill does
     - "Use when ..." trigger wording that mirrors user language
   - Keep description concrete and keyword-rich.

5. **Write executable instructions**
   - Include "When to use", "Inputs", procedure steps, and expected output.
   - Prefer deterministic checks over vague guidance.
   - Include safety boundaries for risky actions.

6. **Wire supporting files**
   - Reference all support files with relative paths (`./assets/...`, `./references/...`, `./scripts/...`).
   - Move long details out of `SKILL.md` to preserve progressive loading.

7. **Run quality gate**
   - Score with the [quality rubric](./references/quality-rubric.md).
   - Complete the [new-skill checklist](./assets/new-skill-checklist.md).
   - If score is below 9/12, revise before finalizing.

8. **Deliver**
   - Return created/updated paths.
   - Provide at least one invocation example (`/$skill_name ...`).
   - Explicitly note any non-portable fields and why they were used.

## Output contract

Do not finish until all conditions are true:

- Frontmatter is valid YAML
- `name` equals folder name
- `description` includes "Use when ..."
- Every referenced file exists
- Instructions contain concrete steps and expected output
- Side-effecting skills default to manual invocation

## Example invocations

- `/skill-factory release-notes "Generate release notes from merged PRs and conventional commits"`
- `/skill-factory sql-migration-review "Review SQL migrations for safety, rollback coverage, and lock risk"`

## Resources

- [Skill template](./assets/SKILL-template.md)
- [New skill checklist](./assets/new-skill-checklist.md)
- [Quality rubric](./references/quality-rubric.md)
- [Validator script](./scripts/validate-skill.ps1)
