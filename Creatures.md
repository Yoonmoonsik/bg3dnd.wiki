Changes to monster stat blocks made by this mod, listed against vanilla BG3. Values not mentioned are unchanged from vanilla. This page tracks the ongoing RAW pass discussed in [Discussion #297](https://github.com/Yoonmoonsik/dnd55e/discussions/297).

## Bugbear

Applies to `Bugbear`, `DEN_BugbearNinja`, `DEN_BugbearRaider`, `FOR_Bugbear_Demo`.

- Removed **Brute** (bonus 1d8 melee damage) and **Darkvision**; added **Multiattack** (extra attack) — reflects the 2024 Monster Manual's revised Bugbear, which traded Brute/Darkvision for Multiattack.
- Elite variant HP increased: `DEN_BugbearNinja`/`DEN_BugbearRaider`/`FOR_Bugbear_Demo` 27 → 33, `MOO_BugbearMerchant` 46 → 65.

## Displacer Beast

Restored from BG3's unused dev data (`SharedDev`), not present in the shipped vanilla game, replacing the Cloaker.

- Added explicit **Spellcasting Ability: Strength** on both `DisplacerBeast` and `DisplacerBeast_Illusion` (not set in the cut source data).
- `DisplacerBeast_Illusion` also gets **AC 13** (unset in the cut source data).

## Spectator

- **Speed** 12m → **9m** (40 ft → 30 ft; matches the Spectator's actual RAW hover speed).
- **Unarmed/ranged attack ability** Strength → **Dexterity**.
- Added explicit **Spellcasting Ability: Dexterity** (previously unset).

## Spectator (Beholder)

`Spectator_Strong` reworked to reflect the true Beholder's stat block, instead of just a bigger Spectator.

- **STR** 14 → 16, **CON** 14 → 18, **INT** 13 → 17, **WIS** 14 → 15, **CHA** 11 → 17
- **AC** 12 → 16, **HP** 136 → 190
- **Eye rays**: 2 → 3 bonus eye stalk actions per turn

## Wolf

Applies to `Wolf`, `Wolf_Dire`, `Wolf_Wildshape`, `Wolf_Dire_Wildshape` (and its `_4`/`_6`/`_8`/`_10`/`_12` tiers), `Companion_Wolf` (base/`_5`/`_7`/`_8`/`_11`), `CRE_Githyanki_Captain_Wolf`, `LOW_BasiliskGate_Companion_Wolf_11`, `LOW_CazadorPalace_Ritual_Werewolf`, `LOW_CazadorPalace_Ritual_Wolf_Dire`.

- Added **Wolf Bite**: on a bite hit, a Medium or smaller target is knocked Prone (RAW Wolf trait, previously missing — vanilla bite only dealt damage).
- **Speed** explicitly set to 12m (40 ft, RAW) on most variants that previously had no override.

## Worg

Applies to `Worg`, `Worg_Cruel`, `Worg_Lesser`, `Companion_Worg`, `DEN_Worg`.

- **Speed** 12m → **15m** (40 ft → 50 ft, matching RAW).
- Added **Worg Bite**: on a bite hit, the target's next attack roll against it gains Advantage until the start of the worg's next turn (RAW Worg trait, previously missing).
