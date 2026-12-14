# Requirements Document

## Introduction

The player cannot eat ingredients that are not edible in real life: minerals, gems, ores and metal scraps. Trying to eat one shows a message and the item stays in the inventory. These ingredients still work in alchemy. The player can turn the feature off in the settings. Other mods can add or remove blocked ingredients at runtime through the mod's Lua interface.

## Glossary

- **Uneatable** - An ingredient on the block list: the fixed default list (see Requirement 1, criterion 6) plus any ingredient added through the Lua interface, minus any ingredient removed through it.
- **Eating** - Using an ingredient from the inventory through the inventory window to apply its effects directly, outside the alchemy window.

## Requirements

### Requirement 1: Block Eating of Uneatable Ingredients

**User Story:** As a player, I want to be unable to eat minerals, gems, ores and metal scraps, so that ingredient use feels grounded in reality without losing their use in alchemy.

#### Acceptance Criteria

1. WHILE the ingredient block setting is on, WHEN the player tries to eat an Uneatable from the inventory window, THE mod SHALL prevent the eating, SHALL keep the ingredient in the inventory, and SHALL show the HUD message "This is not edible." once for that attempt.
2. WHILE the ingredient block setting is on, WHEN the player tries to eat an ingredient that is not an Uneatable, THE mod SHALL let the eating happen as in the base game with no message.
3. WHEN the player uses an Uneatable as a component in the alchemy window, THE mod SHALL allow it whether the setting is on or off.
4. THE mod SHALL provide an on/off setting for the feature in a new settings group "Ingredients", shown as a checkbox, on by default.
5. WHILE the setting is off, THE mod SHALL let the player eat every ingredient with no message. WHEN the player changes the setting during a session, THE mod SHALL apply it immediately without a restart or reload, and SHALL keep it per save game like the other settings.
6. THE default block list SHALL be a fixed list of explicit ingredient IDs stored in lowercase in `scripts/sptLimits/shared/config.lua`, with no user-editable allow list and no wildcard patterns. The list SHALL contain these IDs, each verified to exist as an ingredient in the master exports:
   - Morrowind: `ingred_diamond_01`, `ingred_ruby_01`, `ingred_pearl_01`, `ingred_raw_ebony_01`, `ingred_raw_glass_01`, `ingred_raw_glass_tinos`, `ingred_scrap_metal_01`, `ingred_dae_cursed_diamond_01`, `ingred_dae_cursed_raw_ebony_01`, `ingred_dae_cursed_emerald_01`, `ingred_dae_cursed_ruby_01`, `ingred_dae_cursed_pearl_01`
   - Tribunal: `ingred_adamantium_ore_01`
   - Bloodmoon: `ingred_emerald_01`, `ingred_raw_stalhrim_01`, `ingred_emerald_pinetear`
   - Tamriel Data: 86 `T_IngMine_*` ingredients (gems, pearls, ores, quartz, agate and similar) written out as explicit IDs, which are all 95 `T_IngMine_*` ingredients except `T_IngMine_Salt_01`, `T_IngMine_Chalk_01`, `T_IngMine_Charcoal_01`, `T_IngMine_IceCrystal_01`, `T_IngMine_Potash_01`, `T_IngMine_OreSulfur_01`, `T_IngMine_Arsenic_01`, `T_IngMine_LunarCaustic_01` and `T_IngMine_Flashgrit_01`
   - Tamriel Rebuilds and Tamriel Data quest items: 25 `tr_*` quest gems, pearls and stones, `tr_m3_q_garyx_rubber` and the six `T_IngDye_*` dyes
7. THE ingredients not on the list SHALL stay edible, including potash, sulphur, raw arsenic, lunar caustic, flashgrit, scales, the salts (`ingred_ash_salts_01`, `ingred_fire_salts_01`, `ingred_frost_salts_01`, `ingred_void_salts_01`, `T_IngSpiceAka_Salt_01`, `T_IngMine_Salt_01`), bonemeal, grave dust, vampire dust and dreugh wax.
8. THE mod SHALL match ingredient IDs case-insensitively, because the master files mix cases (`ingred_Dae_cursed_diamond_01`, `ingred_raw_Stalhrim_01`).
9. WHEN the Tamriel Data records are not loaded, THE mod SHALL still work for the vanilla, Tribunal and Bloodmoon entries.
10. THE mod SHALL expose Lua interface functions in the `sptLimits` interface to add an ingredient to the block list and remove one from it at runtime, shaped like the existing `excludePotion` and `includePotion` functions, with the same player-to-global event sync so the global script sees the change. THE interface version SHALL stay 1.
11. THE mod SHALL NOT block eating through quick keys, mwscripts or AI use, because OpenMW's `ItemUsage` handlers do not intercept them. THE README SHALL state this as a limitation and SHALL state that alchemy still works.
