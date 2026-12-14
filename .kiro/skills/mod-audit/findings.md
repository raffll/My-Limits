# Audit Findings

De-duplication ledger for the mod-audit skill. Keep entries to one line.
Only record items a future audit is likely to re-flag AND that can be re-verified by reading the code. Re-verify before trusting an entry; drop it if the code has moved.

## Open bugs

(none)

## Open dead code / minor
- player.lua: dead `if training then` guards (training is always a module).
- Unused exports: potionSlots.isOverflowOccupied/getOccupiedNormalCount, potionCounter.resetLastSent, settings.l10n/definitions.
- Changing potionSlotCount or potionTrackingMode while stat-capped clears knockedOut and re-shows the limit message next frame.
- Ingredient list still blocks powder-like ids (caputmortuum, coal, six t_ingdye_*): design decision pending.
## Confirmed by-design (do not re-report)

- Apparatus/Repair/Miscellaneous blocks fire while knocked out from potion overdose even when statLimitEnabled is false (guard is `not statLimitEnabled and not potionLimitEnabled`). Knocked-out = no crafting regardless of cause.
- Potion record IDs in config (PascalCase_with_underscores) are game data IDs, exempt from camelCase.

## False positives (do not re-report)

- global.lua counter-mode `cantDrinkMore` is reachable and correct; fires at the limit via drinkOverdose.
- potionSlots.sendStateEvent sends `allSlotsFull` but global.lua never reads it — harmless dead payload field, not a bug.
- Counter and slot branches each declare their own correctly-scoped `local excludeSunsDusk = settings.get("excludeSunsDusk")`.
- README "Stat Cap" recovery text is correct: knockout lifts when no stat exceeds the cap (fortify effect expiring); "waiting 1 game-hour" means outlasting the buff. Not a bug.
