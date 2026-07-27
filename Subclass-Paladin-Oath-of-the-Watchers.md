![Watchers](icons/class/300/done/Watchers.png)

## What Is the Oath of the Watchers?

The Oath of the Watchers is a **Paladin subclass** sworn to guard the mortal realms against extraplanar incursion. Where other oaths sharpen the Paladin against a moral enemy, the Watchers train against a specific set of creature types — Aberrations, Celestials, Elementals, Fey, and Fiends.

Level 3 gives you two Channel Oath options with opposite roles. Watcher's Will is a party-wide ward that hands out Advantage on the three mental saving throws. Abjure the Extraplanar is a Turn effect that scatters the creature types the oath is built to fight. Aura of the Sentinel at Level 7 gives you and nearby allies a standing initiative bonus.

## Class Features

### Progression Overview

| LEVEL | FEATURE |
|---|---|
| 3 | Tenets of the Watchers, Oath of the Watchers Spells, Watcher's Will, Abjure the Extraplanar |
| 7 | Aura of the Sentinel |

### Level 3

**Watcher's Will**
You expend one use of your Channel Oath to invest your presence with the warding power of your faith. You and a number of allies within 9m gain Advantage on Intelligence, Wisdom, and Charisma saving throws for 10 turns.

You are always warded yourself, and you do not take up one of the target slots. The number of allies you can pick scales with your Charisma score:

| CHARISMA | ALLIES |
|---|---|
| 13 or lower | 1 |
| 14–15 | 2 |
| 16–17 | 3 |
| 18–19 | 4 |
| 20–21 | 5 |
| 22+ | 6 |

Watcher's Will costs a Channel Oath use but no Action, the same as Conquering Presence and the other Channel Oath buffs in this mod.

**Abjure the Extraplanar**
As an Action, you expend one use of your Channel Oath to drive off otherworldly creatures. Each Aberration, Celestial, Elemental, Fey, or Fiend within 9m must succeed on a Wisdom saving throw against your spell save DC or be **Turned** for 10 turns. A Turned creature is forced to flee and cannot approach you.

The save follows the same rules as Turn Undead: already-Turned creatures roll at Advantage, and the Frightened condition shifts the odds on the applied status.

**Oath of the Watchers Spells**
The following spells are always prepared and don't count against your prepared spell limit.

*Level 3:* Protection from Evil and Good, Shield  
*Level 5:* Moonbeam, See Invisibility  
*Level 9:* Counterspell, Spirit Guardians

Protection from Evil and Good, Shield, and Spirit Guardians stand in for tabletop picks that don't exist in Baldur's Gate 3.

### Level 7

**Aura of the Sentinel**
You emit an aura of alertness in a 3m radius. You and allies inside it gain a **+3 bonus to Initiative**, rising to **+4 at character level 9**. The aura is a toggle and is on by default.

Each creature's bonus is calculated from its own level rather than yours, so an ally below level 9 gets +3 even when you're past it.

## Playstyle Notes

The Oath of the Watchers is the **anti-caster, anti-summon** Paladin. Both of its Level 3 features answer the same problem from different directions: enemy spellcasters that target your mind, and summoned or planar creatures that shouldn't be on the battlefield at all.

Watcher's Will is the standout. Advantage on Intelligence, Wisdom, and Charisma saves covers the save types that most disabling spells use — Hold Person, Fear, Dominate, Banishment — and it stacks on top of Aura of Protection at Level 6, which already adds your Charisma modifier to every save in range. A party sitting inside both auras is close to immune to save-or-lose effects. Since it costs no Action, you can put it up on the first turn and still attack.

Abjure the Extraplanar is narrower but hits hard where it applies. Its target list covers a lot of BG3's late-game roster, and Turned enemies can't close on you at all, which buys entire turns. Against an encounter with none of those creature types it does nothing, so treat it as a situational second option rather than a reliable Channel Oath sink.

Aura of the Sentinel is a small, permanent edge. A flat +3 initiative for the whole party more often than not decides who acts first, and going first is what makes Watcher's Will land before the enemy caster moves.

One implementation note: the oath reuses the Oath of Conquest dialogue tag, because the engine doesn't expose tags for new oaths. Conquest-flagged dialogue options will appear for a Watchers Paladin.
