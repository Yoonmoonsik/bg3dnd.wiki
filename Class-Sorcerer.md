## Subclasses

Your Subclass is chosen at **Level 3** and defines the magical heritage that shaped your power.

- [Aberrant Sorcery](Subclass-Sorcerer-Aberrant-Sorcery) — Psionic Spells, Psionic Sorcery, Psychic Defenses
- [Clockwork Sorcery](Subclass-Sorcerer-Clockwork-Sorcery) — Clockwork Spells, Restore Balance, Bastion of Law
- [Divine Soul](Subclass-Sorcerer-Divine-Soul) — Divine Magic, Favored by the Gods, Empowered Healing
- [Draconic Sorcery](Subclass-Sorcerer-Draconic-Sorcery) — Draconic Resilience, Elemental Affinity, Dragon Wings
- [Frost Sorcery](Subclass-Sorcerer-Frost-Sorcery) — Create Ice, Frozen Body, Cold-Hearted
- [Heroic Sorcery](Subclass-Sorcerer-Heroic-Sorcery) — Heroic Spells, Martial Sorcery, War Magic
- [Shadow Magic](Subclass-Sorcerer-Shadow-Magic) — Shadow Spells, Power of Shadow, Beasts of Ill Omen
- [Spellfire Sorcery](Subclass-Sorcerer-Spellfire-Sorcery) — Spellfire Burst, Spellfire Spells, Absorb Spells
- [Storm Sorcery](Subclass-Sorcerer-Storm-Sorcery) — Tempestuous Magic, Heart of the Storm, Storm's Fury
- [Wild Magic Sorcery](Subclass-Sorcerer-Wild-Magic-Sorcery) — Wild Magic Surge, Tides of Chaos, Bend Luck, Controlled Chaos

## Core Sorcerer Traits

| TRAIT | DETAIL |
|---|---|
| **Primary Ability** | Charisma |
| **Hit Point Die** | ![D6](icons/action/4_Readme_48/HitPointDice06.png) D6 per Sorcerer level |
| **Saving Throw Proficiencies** | Constitution and Charisma |
| **Skill Proficiencies** | *Choose 2:* Arcana, Deception, Insight, Intimidation, Persuasion, or Religion |
| **Weapon Proficiencies** | Simple weapons |
| **Armor Training** | None |

## Class Features

### Progression Overview

| LEVEL | FEATURE |
|---|---|
| 1 | Innate Sorcery, Spellcasting |
| 2 | Font of Magic, Metamagic |
| 3 | Subclass |
| 5 | Sorcerous Restoration |
| 7 | Sorcery Incarnate |

### Level 1

**Innate Sorcery**
As a Bonus Action, you can activate Innate Sorcery. For 1 minute, the spell save DC of your Sorcerer spells increases by 1, and you have Advantage on the attack rolls of Sorcerer spells you cast.

You can use this feature twice, and you regain all expended uses of it when you finish a Long Rest.

**Spellcasting**
You cast spells using Charisma as your spellcasting ability. You know a fixed number of Sorcerer spells and can cast them with spell slots that increase with your level.

### Level 2

**Font of Magic**
You have Sorcery Points equal to your Sorcerer level. You can use Sorcery Points to create spell slots, and you can convert spell slots into Sorcery Points.

*Creating a spell slot costs: 2 Points (Lv1), 3 (Lv2), 5 (Lv3). Converting a spell slot gives: 1 Point (Lv1), 2 (Lv2), 3 (Lv3).*

**Metamagic**
You gain two Metamagic options. You gain additional options as you level.

| METAMAGIC | COST | EFFECT |
|---|---|---|
| **Careful** | 1 SP | Chosen creatures automatically succeed on spell saves |
| **Distant** | 1 SP | Double a spell's range |
| **Empowered** | 1 SP | Reroll damage dice up to Cha mod times |
| **Extended** | 1 SP | Double the duration of a concentration spell |
| **Heightened** | 2 SP | Target has Disadvantage on saves against the spell (initial save and, for a set of covered spells, repeat saves to escape the effect) |
| **Quickened** | 2 SP | Cast a spell that normally uses an Action with a Bonus Action |
| **Seeking** | 1 SP | Reroll a missed spell attack roll |
| **Subtle** | 1 SP | Cast without Verbal or Somatic components |
| **Twinned** | 1 SP | Target a second creature with a single-target spell |

### Level 3

**Subclass**
At Level 3, you choose a Subclass, which defines your bonus spell list and passive features. See **Subclasses** below.

### Level 5

**Sorcerous Restoration**
*Not currently implemented.* Tabletop 5e grants partial Sorcery Point recovery on a Short Rest at this level, but Sorcery Points in this mod use the "Rest" (Long Rest only) replenish type with no Short Rest recovery mechanism anywhere in the data — there is no Level 5 passive granting this feature.

### Level 7

**Sorcery Incarnate**
If you have no uses of Innate Sorcery left, you can use it if you spend 2 Sorcery Points when you take the Bonus Action to activate it.

## Playstyle Notes

The Sorcerer's defining advantage is **Metamagic** — Quickened (Bonus Action cast), Twinned (second target), Heightened (Disadvantage on saves), Empowered (reroll damage dice) — each reshaping a spell's output at Sorcery Point cost. Innate Sorcery's +1 DC and attack Advantage run for a full minute per activation; the key window is Heightened save-or-suck spells like Hold Person, where DC+1 plus Disadvantage compounds into near-guaranteed control. For a set of covered save-or-suck spells (Hold Person, Hold Monster, Sleep, Slow, Dominate Person/Beast, Confusion, Phantasmal Force, and others), the Disadvantage also carries over to the target's repeat saves to escape the effect on later turns, not just the initial save.

Sorcery Points only recover on a Long Rest in this mod — Sorcerous Restoration's Short Rest partial recovery from tabletop 5e isn't implemented, so plan Metamagic and slot conversion spending around a single daily pool rather than expecting a mid-day top-up.

Subclass defines the secondary identity:
- **Draconic** — Natural armor without a shield; elemental affinity adds Cha mod to matching damage
- **Wild Magic** — Controlled chaos; Tides of Chaos gives guaranteed Advantage once per rest
- **Clockwork** — Balanced defensive/control; Restore Balance denies Advantage/Disadvantage
- **Aberrant** — Psionic spells cast without Verbal/Somatic for zero-cost Sorcery Point cost
- **Shadow** — Dark-themed spell list + death resistance + Hound of Ill Omen
- **Spellfire** — Metamagic-triggered damage bonus; regain Sorcery Points from Counterspell
- **Frost** — Cold-identity subclass; Cold damage bonus + Resistance + icy terrain control
- **Storm** — Lightning/Thunder identity with mobility and reactive damage
- **Heroic** — Martial-caster; Martial weapon/Medium Armor training, Charisma-based weapon attacks, War Magic cantrip-plus-attack combo
- **Divine Soul** — Support-caster; Cleric spell picks at Levels 3/5/7/9, bonus healing, a 2d4 reroll safety net on a Short Rest
