---
name: mod-audit
description: Read-only audit of the SPT Limits OpenMW mod for bugs, dead code, save/load issues, settings switching, naming, exclusions, and documentation accuracy. Use when asked to review, audit, or analyze the mod without making code changes.
---

# Mod Audit

Stats, Potions, and Training Limits enforces configurable caps on attributes, skills, potion consumption, and per-level training in OpenMW. Potions are tracked in Counter mode (shared cooldown timer) or Slots mode (each drink occupies an individual slot that frees when its effect expires).

## Rules

- Do NOT write or change code during an audit. Report findings only.
- Read before claiming. Verify every finding against the actual files, not against memory or prior reports.

## What to check

- Bugs and logic errors
- Dead code — unused functions, variables, exports
- Save/load correctness — `onSave`/`onLoad`, per-save persistence
- Settings switching mid-session — mode switches, toggles, subscribe handlers
- Code quality
- Exclusion logic — potions, attributes, skills
- Function and variable names against the camelCase convention
- `README.md` accuracy versus the actual code
- In-game GUI / settings descriptions (`l10n/sptLimits/en.yaml`) accuracy
- The ESP plugin

## Findings log

This skill tracks its own findings in `findings.md`, next to this file.

At the START of every audit:
- Read `findings.md`. Treat its "Confirmed by-design" and "False positives" sections as settled — do NOT re-report those items.

At the END of every audit:
- Update `findings.md`: record new confirmed bugs, dead code, and any items the user confirms as by-design or false positive.
- Keep entries short, one line each. This is a de-duplication ledger, not a design document.
- When a recorded bug is later fixed, remove its entry rather than annotating it.
