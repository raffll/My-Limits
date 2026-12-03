# Code Style

## camelCase Everywhere

Applies to the mod's code and assets only — not to tooling/meta files under `.kiro/` (skills, specs, steering).

All identifiers use camelCase — internal Lua names, external string keys, folder names, and file references:

- Folder names: `scripts/sptLimits/`, `l10n/sptLimits/`
- Require paths: `require("scripts.sptLimits.config")`, `require("scripts.sptLimits.exclusions")`
- L10n namespace: `core.l10n("sptLimits")`
- Interface name: `"sptLimits"`
- Event names: `"sptLimitsStateUpdate"`, `"sptLimitsShowMessage"`, `"sptLimitsExcludePotion"`, `"sptLimitsIncludePotion"`
- Storage section: `"sptLimitsState"`
- Storage field keys: `"drinkCount"`, `"countdown"`
- Event data fields: `data.knockedOut`, `data.drinkOverdose`
- L10n message keys: `"trainLimitReached"`, `"overdoseDeath"`, `"cantDrinkNow"`
- Local variables: `drinkCount`, `potionEffectCount`, `lastSent`
- Functions: `initState`, `handleDrinkDetected`, `checkAttributes`
- Config keys: `potionLimitEnabled`, `attributeCap`, `excludeSunsDusk`

## No snake_case

Do NOT use snake_case for any identifier in this project. The only underscores allowed are in OpenMW engine record IDs (e.g. `"sc_icarianflight_en"`) which are dictated by the game data.

## No Comments

Do NOT add code comments to any file. The code should be self-explanatory through clear naming and structure.

If existing comments are encountered during edits, remove them.

## File Extensions

- Never use `.omwscripts.json` as a file extension. Use plain `.json` instead.
- `.omwscripts.esp` is a special extension used by Mod Organizer 2's OpenMW plugin — it tells MO2 to treat the file as an omwscripts content entry rather than a regular ESP. Do NOT rename or delete these files.
