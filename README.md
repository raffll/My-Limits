# Stats, Potions, and Training Limits (OpenMW)

Introduces configurable limits on attributes, skills, potion consumption, and training sessions. OpenMW only, rewritten from scratch.

## Installation

Requires OpenMW 0.49+. Copy `SPT Limits.omwscripts`, `SPT Limits.esp`, the `scripts/` folder, and the `l10n/` folder into your data path. Add to `openmw.cfg`:

```
content=SPT Limits.omwscripts
content=SPT Limits.esp
```

## Configuration

All settings are configurable in-game via the OpenMW settings menu under **SPT Limits**. Changes take effect immediately and are saved per-save. Defaults come from `scripts/sptLimits/shared/config.lua`.

**Potions Group:**
- `Potion Limit` — enable the potion drinking limit (default: on)
- `Tracking Mode` — choose between Counter (shared cooldown) and Slots (individual per-potion tracking) (default: Counter)
- `HUD Display` — Full (timer, limit, icons), Icons (icons only), Text (timer and limit only), or Hidden (default: Full)
- `HUD Position` — Bottom Right, Bottom Left, Top Right, or Top Left corner; top corners stack downward, bottom corners stack upward (default: Bottom Right)
- `Exclude Sun's Dusk Potions` — potions from the Sun's Dusk mod do not count toward the limit (default: on)
- `Counter Mode`:
  - `Max Potions` — maximum number of potions allowed before the cooldown resets (default: `3`)
  - `Potion Cooldown` — game-time seconds before the potion counter resets (default: `20`)
- `Slots Mode`:
  - `Potion Slots` — number of potion slots available (default: `4`, max: `10`)

**Stats Group:**
- `Stat Limit` — enable attribute and skill caps (default: on)
- `Attribute Cap` — maximum value for any attribute (default: `300`)
- `Skill Cap` — maximum value for any skill (default: `150`)

**Ingredients Group:**
- `Block Inedible Ingredients` — gems, pearls, ores, metals, stones, pigments, dyes, rubber and scrap metal cannot be eaten (default: on)

**Training Group:**
- `Training Limit` — enable the per-level training session limit (default: on)
- `Max Training Sessions` — maximum training sessions allowed per level (default: `5`)
- `Auto-Disable Training Limit` — lift the training limit once your level reaches the Auto-Disable Level (default: on)
- `Auto-Disable Level` — level at which the training limit is lifted (default: `50`, min: `2`, max: `100`)

**Config-file only (edit `scripts/sptLimits/shared/config.lua` directly):**
- `ingredients` — fixed list of lowercase ingredient record IDs that cannot be eaten (gems, pearls, ores, metals, stones, pigments, dyes, rubber). Matching is case-insensitive
- `potions` — potion record IDs that bypass the limit. Supports Lua patterns (e.g. `"^sd_.*"`)
- `attributes` — per-attribute spell IDs that bypass the cap while active
- `skills` — per-skill spell IDs that bypass the cap while active (e.g. Scroll of Icarian Flight for Acrobatics)

## Stat Cap

If any attribute exceeds the Attribute Cap or any skill exceeds the Skill Cap, your character collapses (fatigue drops to 0). To recover, wait for the fortify effect to expire or dispel it.

- While collapsed, you can't create potions, enchant, or repair.
- For most vanilla items, waiting 1 game-hour is enough.
- Keep in mind that you cannot wait while levitating.
- After recovery, your fatigue bar starts at 0.

## Potion Limit — Counter Mode

- Each potion drunk starts a cooldown timer (default: 20 game-seconds).
- Drinking another potion during cooldown increments the counter and resets the timer.
- At the limit (default: 3), the inventory UI blocks further drinks.
- Waiting or sleeping at least 1 game-hour clears the cooldown immediately.
- HUD shows countdown, limit, and one icon per drink consumed — stacked vertically from the anchor corner.
- **Exception:** Hotkeys bypass the inventory block. Drinking via hotkey past the limit causes overdose collapse.

## Potion Limit — Slots Mode

- Each potion drink occupies one slot. Slots track individual potion durations independently.
- When all normal slots are full, the inventory UI blocks further drinks.
- Drinking via hotkey when all slots are full fills the overflow slot and causes overdose collapse.
- Slots free up when their potion effect expires or is dispelled.
- HUD shows each occupied slot with its remaining duration and effect icon.
- The overflow slot is displayed in red.

## Training Limit

You can train 5 times per level (configurable). The counter resets on level up. Once reached, trainers refuse service with a dialogue message.
- With Auto-Disable Training Limit on, the limit is not enforced while your level is at or above the Auto-Disable Level.
- Turning Auto-Disable Training Limit off applies the limit again and keeps the sessions already counted for the current level.
- Auto-Disable has no effect while Training Limit is off.

## Inedible Ingredients
- With Block Inedible Ingredients on, eating a listed ingredient from the inventory is refused with the message "This is not edible." and the ingredient stays in the inventory.
- The list covers gems, pearls, ores, metals, raw ebony, raw glass, scrap metal, stones, pigments, dyes, rubber and most Tamriel Data `T_IngMine_*` minerals, including quest gems and pearls. Potash, sulphur, raw arsenic, lunar caustic, flashgrit and scales stay edible together with salts, bonemeal, grave dust, vampire dust and dreugh wax.
- Alchemy still works: listed ingredients can be used as potion components whether the setting is on or off.
- **Limitation:** Quick keys, mwscripts and AI use bypass the block, because OpenMW does not route them through the inventory use handlers.
## Lua Interface

Other mods can use `require('openmw.interfaces').sptLimits`:

- `isKnockedOut()` — returns whether the player is collapsed
- `excludePotion(id)` / `includePotion(id)` — manage potion exclusions at runtime
- `blockIngredient(id)` / `allowIngredient(id)` — add or remove an inedible ingredient at runtime
- `skipAttribute(name)` / `unskipAttribute(name)` — temporarily bypass an attribute cap
- `skipSkill(name)` / `unskipSkill(name)` — temporarily bypass a skill cap

Runtime changes made through the interface (potion exclusions and ingredient blocks) are not saved and must be applied again after each load

## Compatibility

- Incompatible with mods that override fatigue calculation (uses Str + Wil + Agi + End).
- Should be compatible with Potion Thrower as long as Potion Thrower is loaded after this mod.
- Other mods can use the Lua interface to exclude their potions/food items.

## Permissions

Do whatever you want. Just credit me.

## Changelog

```
2.3
- Added the Block Inedible Ingredients setting (default: on). Gems, pearls, ores, metals, stones, pigments, dyes, rubber and scrap metal can no longer be eaten and show "This is not edible." instead. They still work in alchemy.
- Added Auto-Disable Training Limit and Auto-Disable Level settings. The training limit is lifted once your level reaches the set level (default: on, level 50).
- Fixed settings being reset to defaults when loading some older saves.
- Fixed "permission denied" when copying, moving or deleting the mod's files on Linux after unpacking.

2.2
- Fixed Lua warnings that appeared when loading a game.

2.1
- Sulphur Pool potions (Tamriel Rebuilt) no longer count toward the potion limit or cause overdose death.
- Rune Bow and Helm potions (Tamriel Rebuilt) no longer count toward the potion limit.
- Added Text HUD display mode showing the timer and count without icons.
- HUD Position now offers four corners (bottom-right, bottom-left, top-right, top-left).

2.0beta
- Training limit now uses Service Refusal dialogue instead of closing the Training window.
- Added ESP plugin with a global variable for training blocking.

2.0alpha5
- Fixed training limit blocking.

2.0alpha4
- Added HUD Display setting (full/minimal/hidden) replacing the old toggle.
- Added HUD Position setting (bottom/top).
- Added per-drink icons to Counter mode HUD.

2.0alpha3
- Added in-game settings page (Potions, Stats, Training groups).
- Added Slots tracking mode as an alternative to the Counter mode.
- Bug fixes.

2.0alpha2
- HUD counter can be toggled off via hudCounterEnabled.

2.0alpha
- Complete rewrite to OpenMW Lua.
- Configuration moved to config.lua.
- Progressive limits for stats and potions removed.
- Counter now works while in real time menu.
- Option to exclude Sun's Dusk potions.
- Option to exclude any potion.
- Option to disable stat limit while spell active.
```
