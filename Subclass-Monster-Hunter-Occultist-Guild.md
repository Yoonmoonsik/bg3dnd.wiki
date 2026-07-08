![OccultistGuild](icons/class/300/done/OccultistGuild.png)

## What Is the Occultist Guild?

The Occultist Guild is a **Monster Hunter subclass** that specializes in hunting spellcasters. At Level 3, it gains limited arcane spellcasting alongside **Arcane Interference** — extending Studied Response to trigger on spellcasts, not just attacks. Mage Hunter at Level 7 grants Advantage on saving throws against spells and **automatically breaks a Concentrating target's Concentration** (no save) whenever you deal it damage. Occult Knowledge at Level 10 expands your spell list from a shared Bard/Cleric/Druid/Wizard "Magical Secrets" pool.

## Class Features

### Progression Overview

| LEVEL | FEATURE |
|---|---|
| 3 | Acolyte of the Occult, Spellcasting, Arcane Interference |
| 7 | Mage Hunter |
| 10 | Occult Knowledge |

### Level 3

**Acolyte of the Occult**
You gain proficiency in the Arcana skill.

**Spellcasting**
You gain the ability to cast spells. You learn spells from the Wizard list and gain 2 first-level spell slots at Level 3. Your spell slots scale as you gain Occultist Guild levels. You're treated as having Wizard spellcasting ability for this purpose.

> Spellcasting ability: **Intelligence** — the same stat that powers Studied Response and Expert Strike.

**Arcane Interference**
When an enemy you can see casts any spell (regardless of who or what it targets), you can use Studied Response against that caster before the spell resolves. As with base Studied Response, the range depends on which weapon you counter with: up to 60 feet if you retaliate with a ranged weapon, but only your own melee reach (~6–7 feet) if you retaliate with a melee weapon.

### Level 7

**Mage Hunter**
You have Advantage on saving throws against spells. Additionally, **whenever you deal any damage to a creature that is Concentrating, its Concentration breaks automatically — no saving throw involved.** This is stronger than the "Disadvantage on the Concentration save" framing might suggest: `BreakConcentration()` fires unconditionally on damage, guaranteeing the break rather than just making the target's own save harder.

### Level 10

**Occult Knowledge**
You learn two spells of your choice. This selector actually draws from the mod's shared "Magical Secrets" spell pool, which includes **Bard, Cleric, Druid, and Wizard** spells (all levels and cantrips) — one class wider than just Cleric/Druid/Wizard.

## Playstyle Notes

The Occultist Guild is the **anti-caster specialist** of the three guilds. Arcane Interference is the defining feature — it extends Studied Response beyond physical attacks to cover all spellcasting. Any spellcaster who tries to cast now triggers your Reaction counter before the spell resolves (subject to Studied Response's usual melee-vs-ranged range rules). Combined with Mage Hunter's automatic Concentration break, a single melee or ranged hit from an Occultist can both interrupt the current spell and unconditionally end the enemy caster's ongoing Concentration effect.

Mage Hunter at Level 7 also gives personal resilience: Advantage on all spell saving throws makes the Occultist notably durable against magical enemies. The limited spellcasting (Intelligence-based, drawn from the Wizard list) provides utility and defense while staying true to the martial identity.
