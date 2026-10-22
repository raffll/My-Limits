# Design Rules

## Frame Tolerance

One-frame visual glitches or state inconsistencies are acceptable. Do NOT add workarounds or extra logic to prevent single-frame artifacts unless the user explicitly reports a visible flicker or problem.

## Training Block

- Block training via the ESP's `sptTrainBlocked` MWScript global variable plus the Service Refusal mechanism (Choice == 4 filter). The player script sends `sptLimitsTrainBlock` to the global script, which sets `mwscriptGlobals.sptTrainBlocked`.
- Do NOT block training via `interfaces.UI.registerWindow`.
- Do NOT use `ui._setWindowDisabled`.

## Potion Limit

- Keep the two-layer defense: `ItemUsage` blocks normal UI drinks at the limit; hotkey bypass past the limit triggers overdose collapse via active-spell detection. Do NOT treat the limit-vs-collapse offset as an off-by-one bug.
- Keep the death branch at `potionLimit + 2` as a defensive safeguard. Do NOT remove it, and do NOT treat it as active gameplay logic.
- Do NOT "fix" the frame-perfect edge case in `activeSpellId` drink detection.
- Do NOT inline the exclusion logic (`scripts/sptLimits/shared/exclusions.lua`) back into individual scripts. Do NOT remove the player→global exclusion event sync (`sptLimitsExcludePotion` / `sptLimitsIncludePotion`).
- Do NOT remove the potion-tracking reset (`potionSpellIdsInitialized = false`, clear `knownPotionSpellIds`) that runs when `potionLimitEnabled` is toggled on.

## Knockout & Fatigue

- In `handleKnockoutRecovery`, restore fatigue base from `.modified` attributes (Str + Wil + Agi + End). Do NOT switch to `.base`.
- In the maintain-knockout branch, set `fatigue.current = 0` (with `base = 0`). Do NOT change it to `-1`.
- Do NOT reorder `handleDrinkDetected` and `handleKnockoutRecovery` or add early-return guards around the overdose collapse sequence.

## Per-Frame Logic

- Do NOT throttle or debounce the main `onUpdate` logic in `player.lua`.
- Do NOT add a flag or throttle to the stat-limit `ui.showMessage`.

## Settings & Config

- Always use `settings.get(key)` for current toggle/limit values. Do NOT read `config.X` directly at runtime for any value that has a settings definition — `config.lua` provides defaults only.
- Save all user-configurable values in `onSave` under `data.settings` and restore them in `onLoad` via `settings.loadAll(data.settings)`. On load: restore when `data.settings` is present; reset to `config.lua` defaults when `data` is `nil`; leave storage as-is when `data` exists without `data.settings`. Do NOT remove `data.settings` from `onSave`. Do NOT rely solely on `storage.playerSection` for per-save persistence.

## Interface

- Keep the `interface` block in `player.lua` at `version = 1` unless explicitly told otherwise. Do NOT bump the interface version.

## Global Script

- Do NOT add `onSave`/`onLoad` to the global script to persist `playerState`.

## Slot Mode

- Only `validateSlots` frees a slot. Do NOT re-add slot-freeing logic to `tickSlots` (it decrements the display countdown only).

## HUD

- Do NOT add destroy/cleanup logic for the HUD elements created by `counterHud.lua` and `slotsHud.lua`.

## Sun's Dusk Exclusion

- Do NOT add deferred checks, retries, or "interface not yet available" guards for `interfaces.SunsDusk`.
