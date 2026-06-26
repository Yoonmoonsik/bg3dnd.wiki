#  Spell Scroll Restrictions

> *In the 2024 Player's Handbook, a spell scroll can only be used by a class that has that spell on its list. This mod enforces that rule — completely.*

Before this system, any character could use any scroll. A Barbarian could pull a Fireball scroll out of a chest and cast it without a second thought. That's not how scrolls work in 5.5e — and now, it's not how they work in BG3 either.

---

##  How It Works

The system operates on a simple but powerful logic:

**Rule 1** — If a spell is **not listed** in the restriction map, it can be used freely by any character.

**Rule 2** — If a spell **is listed**, it can only be used by characters who have that spell on their class list.

**Rule 3** — Certain martial subclasses that dip into arcane magic are treated as **Wizard proxies** — they gain access to Wizard-list scrolls once they reach the required level.

---

##  Wizard-List Proxies

These subclasses access the Wizard scroll list at **Level 3+**, representing their arcane training:

| SUBCLASS | CLASS | CONDITION |
|---|---|---|
| **Arcane Trickster** | [[Rogue]] | Level 3+ |
| **Eldritch Knight** | [[Fighter]] | Level 3+ |
| **Spellslinger** | [[Gunslinger]] | Level 3+ |
| **Architect of Ruin** | [[Illrigger]] | Level 3+ |
| **Carver Guild** | [[Monster Hunter]] | Level 3+ |

---

##  Full Spell Restriction List

### Evocation & Projectiles

| SPELL | ALLOWED CLASSES |
|---|---|
| Chain Lightning | [[Sorcerer]] , [[Wizard]] |
| Disintegrate | [[Sorcerer]] , [[Wizard]] |
| Fireball | [[Sorcerer]] , [[Wizard]] |
| Lightning Bolt | [[Sorcerer]] , [[Wizard]] |
| Cone of Cold | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Wall of Fire | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Wall of Ice | [[Wizard]] |
| Wall of Stone | [[Druid]] , [[Sorcerer]] , [[Wizard]] , [[Artificer]] |

### Abjuration & Protection

| SPELL | ALLOWED CLASSES |
|---|---|
| Globe of Invulnerability | [[Sorcerer]] , [[Wizard]] |
| Protection from Energy | [[Cleric]] , [[Druid]] , [[Ranger]] , [[Sorcerer]] , [[Wizard]] , [[Artificer]] |
| Resilient Sphere | [[Wizard]] , [[Artificer]] |
| Stoneskin | [[Druid]] , [[Ranger]] , [[Sorcerer]] , [[Wizard]] , [[Artificer]] |
| Glyph of Warding | [[Bard]] , [[Cleric]] , [[Wizard]] , [[Artificer]] |

### Transmutation & Utility

| SPELL | ALLOWED CLASSES |
|---|---|
| Blink | [[Sorcerer]] , [[Wizard]] , [[Artificer]] |
| Dimension Door | [[Bard]] , [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Fly | [[Sorcerer]] , [[Warlock]] , [[Wizard]] , [[Artificer]] |
| Gaseous Form | [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Haste | [[Sorcerer]] , [[Wizard]] , [[Artificer]] |
| Slow | [[Bard]] , [[Sorcerer]] , [[Wizard]] |
| Telekinesis | [[Sorcerer]] , [[Wizard]] |

### Illusion & Enchantment

| SPELL | ALLOWED CLASSES |
|---|---|
| Mirror Image | [[Bard]] , [[Sorcerer]] , [[Wizard]] |
| Hypnotic Pattern | [[Bard]] , [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Greater Invisibility | [[Bard]] , [[Sorcerer]] , [[Wizard]] |
| Irresistible Dance | [[Bard]] , [[Wizard]] |
| Phantasmal Killer | [[Bard]] , [[Wizard]] |
| Dominate Person | [[Bard]] , [[Sorcerer]] , [[Wizard]] |
| Seeming | [[Bard]] , [[Sorcerer]] , [[Wizard]] |

### Necromancy

| SPELL | ALLOWED CLASSES |
|---|---|
| Blight | [[Druid]] , [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Circle of Death | [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Vampiric Touch | [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Eyebite | [[Bard]] , [[Sorcerer]] , [[Warlock]] , [[Wizard]] |

### Conjuration

| SPELL | ALLOWED CLASSES |
|---|---|
| Cloudkill | [[Sorcerer]] , [[Wizard]] |
| Conjure Elemental | [[Druid]] , [[Wizard]] |
| Conjure Minor Elemental | [[Druid]] , [[Wizard]] |
| Stinking Cloud | [[Bard]] , [[Sorcerer]] , [[Wizard]] |

### Divination & Other

| SPELL | ALLOWED CLASSES |
|---|---|
| Confusion | [[Bard]] , [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Fear | [[Bard]] , [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Flesh to Stone | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Feign Death | [[Bard]] , [[Cleric]] , [[Druid]] , [[Wizard]] |
| Frenzy (Hold Monster) | [[Bard]] , [[Sorcerer]] , [[Warlock]] , [[Wizard]] |
| Ice Storm | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Planar Binding | [[Bard]] , [[Cleric]] , [[Druid]] , [[Warlock]] , [[Wizard]] |
| Polymorph | [[Bard]] , [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Sleet Storm | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Sunbeam | [[Cleric]] , [[Druid]] , [[Sorcerer]] , [[Wizard]] |

### Fire Shield

| SPELL | ALLOWED CLASSES |
|---|---|
| Fire Shield | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Fire Shield (Warm) | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Fire Shield (Chill) | [[Druid]] , [[Sorcerer]] , [[Wizard]] |
| Flame Blade | [[Druid]] , [[Sorcerer]] |

---

##  Technical Implementation

This system was built entirely in script — no hardcoded item changes, no individual scroll edits. A single `SpellScroll.khn` file handles the entire restriction logic:

```
CanUseSpellScroll(spell, entity)
  → Check if spell is in restriction map
  → If not listed: always allowed
  → If listed: verify entity's class levels
  → Check Wizard proxy tags for martial subclasses
  → Return ConditionResult(true/false)
```

This means the system is **forward compatible** — new scrolls added in future updates will automatically follow the same rules without requiring individual edits.

---

##  Why This Matters

This isn't just a rules-accuracy change — it's a fundamental shift in how loot works.

Finding a high-level scroll used to mean "free spell, whoever picks it up." Now it means something. A **Fireball scroll** in the hands of your Sorcerer is a powerful resource. In the hands of your Barbarian, it's trade goods.

Scrolls have weight again. Plan accordingly.

---

*For related mechanics, see [[Core Rules]] and [[Spells and Items]].*

← [[Core Rules]] , [[Classes]] →
