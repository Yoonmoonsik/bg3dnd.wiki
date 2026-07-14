Changes to monster stat blocks made by this mod, listed against vanilla BG3. Values not mentioned are unchanged from vanilla.

## Bugbear

Applies to `Bugbear`, `DEN_BugbearNinja`, `DEN_BugbearRaider`, `FOR_Bugbear_Demo`.

- Removed **Brute** and **Darkvision**; added **Multiattack** (extra attack) — reflects the 2024 Monster Manual's revised Bugbear, which traded Brute/Darkvision for Multiattack.
- Elite variant HP increased: `DEN_BugbearNinja`/`DEN_BugbearRaider`/`FOR_Bugbear_Demo` 27 → 33, `MOO_BugbearMerchant` 46 → 65.

## Displacer Beast

- **Spellcasting Ability** on both `DisplacerBeast` and `DisplacerBeast_Illusion` explicitly set to **Strength**.
- `DisplacerBeast_Illusion`: **AC** 18 → **13**.

## Giant Eagle

- Added **Necrotic Resistance** and **Radiant Resistance**

## Hyena

- Added **Darkvision**.
- `PLA_DyingHyena_Healthy`: removed **Alert** and its own WIS override, now inheriting the base's WIS 12.

## Spectator

- **Speed** 12m → **9m** (40 ft → 30 ft).
- **Unarmed/ranged attack ability** Strength → **Dexterity**.
- **Spellcasting Ability** set to **Dexterity**.

## Spectator (Beholder)

`Spectator_Strong` reworked to reflect the true Beholder's stat block, instead of just a bigger Spectator.

- **STR** 14 → 16, **CON** 14 → 18, **INT** 13 → 17, **WIS** 14 → 15, **CHA** 11 → 17
- **AC** 12 → 16, **HP** 136 → 190
- **Eye rays**: 2 → 3 bonus eye stalk actions per turn

## Wolf

Applies to `Wolf`, `Wolf_Dire`, `Wolf_Wildshape`, `Wolf_Dire_Wildshape` (and its `_4`/`_6`/`_8`/`_10`/`_12` tiers), `Companion_Wolf` (base/`_5`/`_7`/`_8`/`_11`), `CRE_Githyanki_Captain_Wolf`, `LOW_BasiliskGate_Companion_Wolf_11`, `LOW_CazadorPalace_Ritual_Werewolf`, `LOW_CazadorPalace_Ritual_Wolf_Dire`.

- Added **Wolf Bite**: on a bite hit, a Medium or smaller target is knocked Prone.
- **Speed** explicitly set to 12m (40 ft) on most variants.

## Worg

Applies to `Worg`, `Worg_Cruel`, `Worg_Lesser`, `Companion_Worg`, `DEN_Worg`.

- **Speed** 12m → **15m** (40 ft → 50 ft).
- Added **Worg Bite**: on a bite hit, the target's next attack roll against it gains Advantage until the start of the worg's next turn.
