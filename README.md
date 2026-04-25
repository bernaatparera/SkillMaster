# Skills Repository

Portable Agent Skills for Claude Code and GitHub Copilot-compatible agents.

## Repository layout

```text
skills/
  <skill-name>/
    SKILL.md
    assets/
    references/
    scripts/
```

## Included skills

- `skill-factory`: Creates and improves other skills with a quality rubric and checklist.

## Install a skill

Copy a skill folder from `skills/<name>/` into one of these locations.

### Claude Code

- Personal: `~/.claude/skills/<name>/`
- Project: `.claude/skills/<name>/`

### GitHub Copilot (VS Code/CLI compatible Agent Skills paths)

- Personal: `~/.copilot/skills/<name>/`
- Project: `.github/skills/<name>/`

## Usage example

After installing `skill-factory`:

```text
/skill-factory api-contract-review "Create a skill to validate API contract changes and breaking diffs"
```

## Validate skills

Use the validator script:

```powershell
pwsh -File .\skills\skill-factory\scripts\validate-skill.ps1 .\skills\skill-factory
```

CI also validates all skill directories in `skills/*` on every push and pull request.
