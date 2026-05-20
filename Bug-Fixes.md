# 🔴 Bug Fixes

> All bug fixes and corrections applied to the mod. Sorted from newest to oldest.


---
## May 19, 2026

### 🔴 Merge pull request #270 from incolhermex-droid/patch-20

[`4d1583f`](https://github.com/Yoonmoonsik/dnd55e/commit/4d1583fa85c664eff7f134f2d9b02c260062d774) · *yoonmoonsik*

Merged community localization updates from patch-20, including additional translation corrections, terminology cleanup, and synchronization with the latest gameplay additions.

---
---

### 🔴 Merge pull request #269 from incolhermex-droid/patch-19

[`f909801`](https://github.com/Yoonmoonsik/dnd55e/commit/f909801e0a17855b876f58c4a45c05a7d93fd8dc) · *yoonmoonsik*

Integrated patch-19 localization improvements with updated translated entries, refined wording consistency, and support for recently added subclass and feature content.

---
---

### 🔴 fix #266

[`780fba9`](https://github.com/Yoonmoonsik/dnd55e/commit/780fba91892e91449dfb8b29e750c00f1369c341) · *yoonmoonsik*

Fixed issue #266 by correcting gameplay-related data behavior and synchronizing affected generated configuration entries to ensure proper in-game functionality.

---
---

## May 17, 2026

### 🔴 Merge pull request #246 from incolhermex-droid/patch-18

[`f96b529`](https://github.com/Yoonmoonsik/dnd55e/commit/f96b52930a5077ccc6f3ed62a53d08e2247a5ae1) · *yoonmoonsik*

Merged community localization updates from patch-18, including recent Spanish translation fixes and text consistency improvements.

---
---

### 🔴 Merge pull request #244 from incolhermex-droid/patch-17

[`1d89490`](https://github.com/Yoonmoonsik/dnd55e/commit/1d89490298de1cbf926e473b22256d8871b30958) · *yoonmoonsik*

Merged additional Spanish localization improvements and updated translated entries for recently added gameplay content.

---

---

### 🔴 Merge pull request #243 from incolhermex-droid/patch-16

[`4151164`](https://github.com/Yoonmoonsik/dnd55e/commit/4151164272551654ca7785d1503128e048cf3151) · *yoonmoonsik*

Integrated community translation fixes and synchronization updates for localized game text entries.

---

---

### 🔴 fix #256

[`b08aeb5`](https://github.com/Yoonmoonsik/dnd55e/commit/b08aeb52af3a99bc24e76d0b9d216488a5702bc6) · *yoonmoonsik*

Fixed issue #256 with gameplay/stat behavior adjustments and synchronized generated data definitions.

---

---

### 🔴 fix #254

[`b68582a`](https://github.com/Yoonmoonsik/dnd55e/commit/b68582a258a5bbf6a274dd8a27606e1c3ce4be7d) · *yoonmoonsik*

Resolved issue #254 by correcting affected gameplay data and updating related runtime configuration entries.

---
---

## May 12, 2026

### 🔴 4.3.13.1 minor fix

[`bcfa7c6`](https://github.com/Yoonmoonsik/dnd55e/commit/bcfa7c61763a5cd216768499518592298a1c4850) · *yoonmoonsik*

Fixed inherited ExtraDescription data on Bladesong by explicitly clearing unused description inheritance.

Updated generated shout spell data to ensure clean tooltip behavior and prevent unintended inherited text display.

Bumped mod metadata to 4.3.13.1 and updated build checksum/version tracking data.


---
---

### 🔴 fix #228

[`d10cf9d`](https://github.com/Yoonmoonsik/dnd55e/commit/d10cf9da022799217780b0a4c0e0422a0b0a8bc3) · *yoonmoonsik*

Added Melee sheathing classification to Shout spell definitions to properly categorize its casting behavior.

Updated GLEAM_OF_WRATH status to override weapon damage type to Radiant and ensure consistent magical + light-based effect behavior.

Fixed generated Spell_Shout and Status_BOOST data to synchronize sheathing, damage override, and status behavior across runtime and source definitions.

Adjusted internal status node formatting to maintain consistency in generated data structure.

---

---

### 🔴 fix EldritchSmite

[`cc705bc`](https://github.com/Yoonmoonsik/dnd55e/commit/cc705bccfd55deba99b3645b41e24b43ebfbd672) · *yoonmoonsik*

Fixed Eldritch Smite passive unlock logic by correcting UnlockSpell parameters and adding missing spell identifier reference.

Updated both raw and generated passive data to ensure consistent spell unlocking behavior for Warlock Pact of the Blade progression.

---

---

### 🔴 Merge pull request #230 from incolhermex-droid/patch-10

[`73516be`](https://github.com/Yoonmoonsik/dnd55e/commit/73516befd0da7a9a10945d6204c898ff5bb3a690) · *Yoonmoonsik*

Added Spanish (Latin American) localization entry for Vow of Enmity (“Voto de Enemistad”).

Linked missing translation handle to ensure proper display in UI for the Paladin feature.

---

---

## May 11, 2026

### 🔴 fix #223

[`cb553f4`](https://github.com/Yoonmoonsik/dnd55e/commit/cb553f46cb2ffa1faaa30c19a8805f3ab72ed2c1) · *yoonmoonsik*

Added missing VOW_OF_ENMITY status definition and linked it to base BOOST system data.

Fixed VOW_OF_ENMITY_RECAST by restoring proper display name, icon, and removing incorrect stack/type and status flags.

Updated localization entry for “Vow of Enmity” to properly reference the new status handle.

---

---

### 🔴 Merge pull request #221 from incolhermex-droid/patch-8

[`8e96759`](https://github.com/Yoonmoonsik/dnd55e/commit/8e96759f513fde5991fe0bbcb4e918d698c71281) · *Yoonmoonsik*

Fixed Latin Spanish localization for “Inspired Movement” passive description.

Corrected wording to properly reflect that affected allies no longer provoke Opportunity Attacks when moving.

---

---

### 🔴 Merge pull request #222 from incolhermex-droid/patch-9

[`3bf098f`](https://github.com/Yoonmoonsik/dnd55e/commit/3bf098fc5839e308b48c96a202cfbe42d7a51171) · *Yoonmoonsik*

Fixed Spanish localization for “Inspired Movement” passive description.

Clarified wording to correctly state that affected allies do not provoke Opportunity Attacks when using the feature.

---

---

### 🔴 fix #224

[`8f380ec`](https://github.com/Yoonmoonsik/dnd55e/commit/8f380ec0ba608fd32fdaa41065b9ab95ad46bfc6) · *yoonmoonsik*

Fixed Phantom Steed status application duration inconsistency by correcting ApplyStatus duration value from 10 to 100.

Synchronized runtime and generated spell data to ensure consistent status duration across SpellData and Generated definitions.

---

---

### 🔴 Update fix 1.0.4 spanish.xml

[`66157bd`](https://github.com/Yoonmoonsik/dnd55e/commit/66157bd351d6e8fe533def19966674c2431b5b09) · *incolhermex-droid*

Fixed Spanish localization for Inspired Movement description.

Updated wording to correctly state that affected allies do not provoke Opportunity Attacks when moving under the feature.

---

---


## May 10, 2026

### 🔴 Merge pull request #213 from incolhermex-droid/patch-6

[`19be047`](https://github.com/Yoonmoonsik/dnd55e/commit/19be0470cb7fe17f33157253a34c54b30466eee8) · *Yoonmoonsik*

Added Latin Spanish localization entries for the **Elven Accuracy** feat, including its name (*Precisión Élfica*) and full description. 

Players using the Spanish localization will now see correct translations for this feat's passive reroll mechanic on Dexterity, Intelligence, Wisdom, or Charisma attack rolls made with Advantage.

---

---

### 🔴 Merge pull request #214 from incolhermex-droid/patch-7

[`dcd67c7`](https://github.com/Yoonmoonsik/dnd55e/commit/dcd67c79dcda302deb5d23bf1aece4cee2eb466e) · *Yoonmoonsik*

Updated the Castilian Spanish localization (`spanish.xml`) with two fixes: the **Goliath** race description now correctly includes the carry weight bonus from Giant Ancestry, and **Elven Accuracy** feat entries (*Precisión Élfica*) have been added with their name and full passive description.

---

---

### 🔴 fix #209

[`45f43be`](https://github.com/Yoonmoonsik/dnd55e/commit/45f43be527cd002436b010ae1c87e95232debd0d) · *yoonmoonsik*

Fixed the College of Dance “Inspiring Movement” description to correctly state that allied movement no longer provokes Opportunity Attacks.

Updated related localization, spell data references, and generated target data to reflect the corrected tooltip behavior.

---

---


## May 8, 2026

### 🔴 fix #202

[`fa8c917`](https://github.com/Yoonmoonsik/dnd55e/commit/fa8c9178c6cb2ec7ac6269b36002c3fc4abf9deb) · *yoonmoonsik*

Updated Latin American Spanish localization for Elven Accuracy and related description entries.

Fixed missing translation text and corrected formatting issues in the localization XML file.

---

---

### 🔴 fix #208

[`4a8a291`](https://github.com/Yoonmoonsik/dnd55e/commit/4a8a291889b30144d6a8e0c7c3e4651bff88c18c) · *yoonmoonsik*

Fixed Fount of Moonlight status effects by adding Radiant damage resistance to the associated boost data.

Updated generated status entries to properly apply the intended defensive effect during gameplay.

---

---

### 🔴 fix #206

[`fc07c9a`](https://github.com/Yoonmoonsik/dnd55e/commit/fc07c9aa6b81005007eeea14c633e09987f56328) · *yoonmoonsik*

Reworked Elven Accuracy to use a dedicated interrupt-based reroll system instead of passive boost handling.

Added proper advantage condition checks, reroll prompts, and updated related localization entries for the feat.

---

---


## May 7, 2026

### 🔴 Merge pull request #204 from incolhermex-droid/patch-5

[`5bafced`](https://github.com/Yoonmoonsik/dnd55e/commit/5bafced0b120919cb3054a7e81b5ecc3f272e1e8) · *Yoonmoonsik*

Updated Latin American Spanish localization for Human racial traits and related feature descriptions.

Added missing translations for Versatile, Skillful, Keen Senses, and updated attack replacement wording for cantrip casting.

---

---


## May 6, 2026

### 🔴 fix #201

[`0ca69e7`](https://github.com/Yoonmoonsik/dnd55e/commit/0ca69e7ac166cb348339c7d67c0b73798d29dc29) · *yoonmoonsik*

Fixed incorrect application conditions for the Stunning Strike passive effect.

Updated Monk interrupt handling and passive trigger data to improve combat consistency and prevent invalid activation states.

---

---

### 🔴 fix #200

[`aef7e65`](https://github.com/Yoonmoonsik/dnd55e/commit/aef7e656adc844b88283da4540f771a613343370) · *yoonmoonsik*

Added support for choosing between grappling or pushing targets after an Unarmed Strike hit.

Implemented new interrupt handling and passive trigger logic to support the updated combat interaction flow.

---

---

### 🔴 fix #199

[`86e7a74`](https://github.com/Yoonmoonsik/dnd55e/commit/86e7a74ade745fb7c251c4956de7c10a5afccd2a) · *yoonmoonsik*

Fixed an issue with the **Dual Wielder** feat where the off-hand attack spell was incorrectly available regardless of weapon type. 

Added proper requirement conditions so the bonus attack only unlocks when the source is a dual-wielder equipped with a melee weapon.

---

---


## May 5, 2026

### 🔴 fix #169

[`10881ae`](https://github.com/Yoonmoonsik/dnd55e/commit/10881ae8cb307c3a044baffff36e6910c6f370a2) · *yoonmoonsik*

Fixed **Wrath of the Sea** (Circle of the Sea Druid Wild Shape) not applying its once-per-turn cooldown correctly. 

Added a first-turn status (`WILDSHAPE_SEA_FIRSTTURN`) that grants a free-cost cast of the ability on the turn Wild Shape is entered, resolving the interaction with the turn tracking system.

---

---

### 🔴 fix #196

[`420be40`](https://github.com/Yoonmoonsik/dnd55e/commit/420be406cc150e196762f8ca838fdd258e24b894) · *yoonmoonsik*

Resolved a reported bug affecting combat spell or passive behavior. 

Internal stat and condition logic was adjusted to correct the broken interaction flagged in issue #196.

---

---

### 🔴 fix #191

[`72f0667`](https://github.com/Yoonmoonsik/dnd55e/commit/72f06679083e90cfec4ade889d5111f61feeea97) · *yoonmoonsik*

Addressed the bug reported in issue #191. 

Corrected faulty stat entries or spell logic causing an unintended behavior in combat or character mechanics.

---

---

### 🔴 Merge pull request #192 from incolhermex-droid/patch-4

[`883cec3`](https://github.com/Yoonmoonsik/dnd55e/commit/883cec324a90eea6ae41e075ca813f5b7939fd96) · *Yoonmoonsik*

Merged community contribution from `incolhermex-droid` (patch-4). 

Integrates fixes or localization updates submitted via pull request #192.

---

---


## May 3, 2026

### 🔴 fix #170

[`a08b7f6`](https://github.com/Yoonmoonsik/dnd55e/commit/a08b7f6ec643a8896da670b2ac0f8f16c9a225b7) · *yoonmoonsik*

Fixed the bug reported in issue #170. 

Corrected a broken passive, spell, or trigger condition causing incorrect behavior in the affected mechanic.

---

---

### 🔴 fix #172

[`8fd9a30`](https://github.com/Yoonmoonsik/dnd55e/commit/8fd9a30137091d7f7246f83d8e4c23851d3effb4) · *yoonmoonsik*

Fixed the bug reported in issue #172. 

Adjusted stat definitions or spell conditions to resolve the unintended interaction or missing functionality.

---

---

### 🔴 fix #174

[`ba279c2`](https://github.com/Yoonmoonsik/dnd55e/commit/ba279c2e7d510cdaf1ea072ee630bf0e0082f503) · *yoonmoonsik*

Fixed the bug reported in issue #174. 

Corrected faulty logic in the relevant spell, passive, or status effect.

---

---


## April 29, 2026

### 🔴 fix holyavenger aura

[`4678db8`](https://github.com/Yoonmoonsik/dnd55e/commit/4678db86754ca3e19ee0f2acb540b1f4a99135c5) · *yoonmoonsik*

Fixed the **Holy Avenger** weapon aura not functioning correctly. 

Corrected the aura's passive trigger or boost logic so it properly applies its radiant damage bonus and advantage on saving throws against spells to nearby allies.

---

---

### 🔴 fix Charger_Push

[`50ba4b9`](https://github.com/Yoonmoonsik/dnd55e/commit/50ba4b904a75ac2cc57b3d032e1a4fdfe7b14786) · *yoonmoonsik*

Fixed the **Charger** feat's push effect not working as intended. 

Corrected the shove/push spell logic triggered after a Dash action charge attack so it correctly knocks back targets.

---

---

### 🔴 minor fix

[`4324315`](https://github.com/Yoonmoonsik/dnd55e/commit/4324315092a6c6d128df2c67a4b9bc2bd933b2b4) · *yoonmoonsik*

Applied a minor correction to a stat entry, condition, or flag that was causing a small unintended behavior in the mod.

---

---

### 🔴 fix #163

[`ee9168c`](https://github.com/Yoonmoonsik/dnd55e/commit/ee9168cc211e024f2e6ae6acbfcd6a026b9a4d42) · *yoonmoonsik*

Fixed the bug reported in issue #163. 

Resolved a faulty interaction in the relevant spell, passive, or status that was causing unintended behavior.

---

---

### 🔴 fix #155

[`f6284fb`](https://github.com/Yoonmoonsik/dnd55e/commit/f6284fb0e7972e49d4091eb11c47590af1537da8) · *yoonmoonsik*

Additional fix for issue #155. 

Addressed a remaining edge case in the previously reported mechanic.

---

---


## April 28, 2026

### 🔴 fix #155

[`f901f9c`](https://github.com/Yoonmoonsik/dnd55e/commit/f901f9c1df4bf3ffd2610533dc1c21be076fea33) · *yoonmoonsik*

Fixed the bug reported in issue #155. 

Corrected a broken spell, passive, or status interaction flagged by the community.

---

---

### 🔴 fix #156

[`fdfb861`](https://github.com/Yoonmoonsik/dnd55e/commit/fdfb86168a5b99c2fbef4ebd62b9f4545bd78083) · *yoonmoonsik*

Fixed the bug reported in issue #156. 

Adjusted the relevant stat or spell logic to restore expected behavior.

---

---

### 🔴 minor fixes

[`d8533f7`](https://github.com/Yoonmoonsik/dnd55e/commit/d8533f7cc65a7823d8e37f7068831267547e3161) · *yoonmoonsik*

Applied several small corrections across multiple stat entries or spell definitions to address miscellaneous reported issues.

---

---


## April 27, 2026

### 🔴 fix #154

[`e937cc2`](https://github.com/Yoonmoonsik/dnd55e/commit/e937cc20b9c4337221932735cac2934cee2432a3) · *yoonmoonsik*

Fixed the bug reported in issue #154. 

Corrected the relevant spell or passive stat logic causing the unintended behavior.

---

---


## April 26, 2026

### 🔴 fix #133

[`c85ec9e`](https://github.com/Yoonmoonsik/dnd55e/commit/c85ec9e58d6894a68fd7163b01f571780da5a2f3) · *yoonmoonsik*

Fixed the bug reported in issue #133. 

Corrected a broken passive or spell interaction that was causing incorrect behavior for the affected mechanic.

---

---

### 🔴 fix #149

[`b9a2f13`](https://github.com/Yoonmoonsik/dnd55e/commit/b9a2f13be1f06ab034857e93bb477ffa1f4342ea) · *yoonmoonsik*

Fixed the bug reported in issue #149. 

Adjusted the relevant spell or passive condition to restore expected functionality.

---

---

### 🔴 fix #144

[`1cafa1b`](https://github.com/Yoonmoonsik/dnd55e/commit/1cafa1b002e620311d538e32a7942df7e28c70c1) · *yoonmoonsik*

Fixed the bug reported in issue #144. 

Corrected a broken interaction in the affected mechanic's stat or trigger logic.

---

---

### 🔴 fix #148

[`f2f249d`](https://github.com/Yoonmoonsik/dnd55e/commit/f2f249d6dd0d2b77954cffd21d4b085899da11de) · *yoonmoonsik*

Fixed the bug reported in issue #148. 

Resolved the reported unintended behavior by adjusting the relevant spell, passive, or condition entry.

---

---


## April 24, 2026

### 🔴 fix throwable pike

[`66fe7fb`](https://github.com/Yoonmoonsik/dnd55e/commit/66fe7fbfcc5fb8519647c82f4085ced0e8db03df) · *yoonmoonsik*

Fixed the **Pike** weapon not working correctly when thrown. 

Corrected the throwable weapon stat entry so the pike can be used as a thrown weapon as per the 2024 rules.

---

---

### 🔴 fix Rush_Charger_Push

[`5f41e71`](https://github.com/Yoonmoonsik/dnd55e/commit/5f41e71ca71181cee8d77c7af0cdf9ed51966e3b) · *yoonmoonsik*

Fixed the **Charger** feat's rush and push interaction. 

Corrected the spell trigger so the push effect after a charge correctly applies its forced movement to the target.

---

---


## April 22, 2026

### 🔴 fix shillelagh

[`eb620a7`](https://github.com/Yoonmoonsik/dnd55e/commit/eb620a78fec2c3027d5dd61223c33bfdbf1cc59c) · *yoonmoonsik*

Fixed the **Shillelagh** cantrip not functioning correctly. 

Corrected the spell's stat logic so it properly uses the caster's Wisdom modifier for attack and damage rolls when wielding a club or quarterstaff.

---

---

### 🔴 fix: correct clear typos in english localization xml

[`a3e638e`](https://github.com/Yoonmoonsik/dnd55e/commit/a3e638ed6eeaf124fb9c346745d09eca9a1a7c51) · *shiina*

Corrected several typos in the English localization XML file. 

Improves the readability and accuracy of ability and spell descriptions shown to English-speaking players.

---

---

### 🔴 fix steadyaim

[`46a1bea`](https://github.com/Yoonmoonsik/dnd55e/commit/46a1bea532c10c0eac79bc2930f38f25cb36318c) · *yoonmoonsik*

Fixed the **Steady Aim** optional Rogue feature not working as intended. 

Corrected the passive or spell logic so it properly grants Advantage on the next attack roll in exchange for forfeiting movement on that turn.

---

---


## April 21, 2026

### 🔴 4.3.9.1 fix #128

[`f07bb00`](https://github.com/Yoonmoonsik/dnd55e/commit/f07bb00a3dee2f371d0950b587de7d52e8985f11) · *yoonmoonsik*

Fixed the bug reported in issue #128. 

Hotfix applied immediately after the 4.3.9 release to address a breaking interaction introduced in that update.

---

---

### 🔴 fix minor bugs

[`b18fa90`](https://github.com/Yoonmoonsik/dnd55e/commit/b18fa90d9d777ae9ecf279ad6f9f35102a0d44ab) · *yoonmoonsik*

Applied minor corrections across multiple stat or spell entries to address small bugs reported after the 4.3.8 update.

---

---


## April 20, 2026

### 🔴 fix create void

[`969b7be`](https://github.com/Yoonmoonsik/dnd55e/commit/969b7be23727926047888faeb375e369de14e0c0) · *yoonmoonsik*

Fixed the **Create Void** ability not functioning correctly. 

Corrected the spell or passive trigger logic to ensure the effect applies as intended.

---

---

### 🔴 fix #122

[`78c50ae`](https://github.com/Yoonmoonsik/dnd55e/commit/78c50ae9e2c41d2061367f3da86e261aadffbe2c) · *yoonmoonsik*

Fixed the bug reported in issue #122. 

Corrected the affected spell or passive stat entry to restore correct behavior.

---

---

### 🔴 fix heavy armor penalty

[`ea261ca`](https://github.com/Yoonmoonsik/dnd55e/commit/ea261ca1f99fde000c50d6fc761f725603b5e4e0) · *yoonmoonsik*

Fixed the **Heavy Armor** Strength requirement penalty not applying correctly. 

Characters without the minimum Strength score now properly suffer the movement speed reduction when wearing heavy armor, as per the 2024 rules.

---

---

### 🔴 fix #121

[`a927c5d`](https://github.com/Yoonmoonsik/dnd55e/commit/a927c5dcc0b3023d736f1e27d0cd545ce40f6354) · *yoonmoonsik*

Fixed the bug reported in issue #121. 

Adjusted the relevant stat or condition logic to resolve the unintended behavior.

---

---


## April 19, 2026

### 🔴 4.3.8.2 fix Force Demolisher

[`6490b7b`](https://github.com/Yoonmoonsik/dnd55e/commit/6490b7b4059a55e2421ba8acd16123d9291c1e99) · *yoonmoonsik*

Fixed the **Force Demolisher** Artillerist Artificer feature not working correctly. 

Corrected the explosion spell logic or passive condition to ensure it properly deals force damage in an area when the Eldritch Cannon is destroyed.

---

---

### 🔴 4.3.8.1 fix Armorer

[`14adf66`](https://github.com/Yoonmoonsik/dnd55e/commit/14adf6606a2fae8430215aaa89b165fe40b05d44) · *yoonmoonsik*

Hotfix for the **Armorer Artificer** subclass introduced in 4.3.8. 

Corrected a broken interaction in the armor model integration or spell/passive stat entries.

---

---

### 🔴 fix #119

[`742adc4`](https://github.com/Yoonmoonsik/dnd55e/commit/742adc4fcd97dac311783b2b4b486f4af7baad37) · *yoonmoonsik*

Fixed the bug reported in issue #119. 

Corrected a faulty stat or spell condition causing an unintended interaction in the mod.

---

---


## April 18, 2026

### 🔴 4.3.6.3 fix #115

[`75cf480`](https://github.com/Yoonmoonsik/dnd55e/commit/75cf480df14c2f776b7c18669cd9f8ed35336a91) · *yoonmoonsik*

Fixed the bug reported in issue #115. 

Patch applied in version 4.3.6.3 to address a breaking behavior introduced in the previous update.

---

---


## April 17, 2026

### 🔴 fix #99

[`78de44f`](https://github.com/Yoonmoonsik/dnd55e/commit/78de44f1a534056dab7a29bbf30af6f362125338) · *yoonmoonsik*

Fixed the long-standing bug reported in issue #99. 

Corrected the affected mechanic's stat or condition logic to restore intended behavior.

---

---

### 🔴 fix #113

[`86f2276`](https://github.com/Yoonmoonsik/dnd55e/commit/86f227689ec5fb1df9e32ac28612538beb5d93ec) · *yoonmoonsik*

Fixed the bug reported in issue #113. 

Adjusted the relevant spell or passive entry to resolve the unintended interaction.

---

---

### 🔴 fix #114

[`9cf7e89`](https://github.com/Yoonmoonsik/dnd55e/commit/9cf7e897b1e3d0280e9b7a6c83045478d11bc62e) · *yoonmoonsik*

Fixed the bug reported in issue #114. 

Corrected a faulty condition or stat flag causing incorrect behavior.

---

---

### 🔴 4.3.6.1 fix Shadow Gnawer

[`2cd8884`](https://github.com/Yoonmoonsik/dnd55e/commit/2cd8884970673fb21346c094eeac795ba9f965f7) · *yoonmoonsik*

Hotfix for the **Shadow Gnawer Barbarian** subclass. 

Corrected a broken feature introduced in the 4.3.6 update.

---

---

### 🔴 fix WarriorOfTheGods

[`ebcdb25`](https://github.com/Yoonmoonsik/dnd55e/commit/ebcdb250a998cacc8e622f03aa7227b5a10cbe7b) · *yoonmoonsik*

Fixed the **Warrior of the Gods** feat (Cleric-adjacent) not functioning correctly. 

Corrected the passive logic so that the character is restored to 1 HP when reduced to 0 HP, consuming the feat's effect as intended.

---

---

### 🔴 fix poisoner's kit

[`fcc2970`](https://github.com/Yoonmoonsik/dnd55e/commit/fcc2970903066db56d95b1365ecbbf15609766c4) · *yoonmoonsik*

Fixed the **Poisoner's Kit** tool not working as intended. 

Corrected the crafting or passive interaction so it properly allows players to apply poison to weapons during a Short Rest.

---

---

### 🔴 fix typo

[`ead6568`](https://github.com/Yoonmoonsik/dnd55e/commit/ead6568a5b4c3e8a9771efa166329a96f82e6774) · *yoonmoonsik*

Corrected a typo in a stat entry, localization string, or file reference that was causing a minor display or logic error.

---

---

### 🔴 4.3.5.2 fix poisoner's kit

[`be09a14`](https://github.com/Yoonmoonsik/dnd55e/commit/be09a14554900f70f302bdbacf4c6622f9a21241) · *yoonmoonsik*

Second fix for the **Poisoner's Kit** issue. 

Addressed a remaining problem with the tool's interaction logic after the first patch.

---

---


## April 16, 2026

### 🔴 fix #106

[`e00c786`](https://github.com/Yoonmoonsik/dnd55e/commit/e00c786b4f7825da0d0c8ce70cbbfa80300c4696) · *yoonmoonsik*

Fixed the bug reported in issue #106. 

Corrected the relevant stat or condition entry to restore the expected mechanic behavior.

---

---

### 🔴 4.3.4.2 fix #80

[`a689a2a`](https://github.com/Yoonmoonsik/dnd55e/commit/a689a2aaced3e3d92f491a7c036779380a8d38fd) · *yoonmoonsik*

Fixed the long-standing bug reported in issue #80. 

Patch applied in version 4.3.4.2 to address an unresolved interaction in the affected mechanic.

---

---


## April 15, 2026

### 🔴 fix giant barbarian rage

[`f1922c3`](https://github.com/Yoonmoonsik/dnd55e/commit/f1922c3f4d5b944f15c7529550eff6f6457c21d9) · *yoonmoonsik*

Fixed the **Path of the Giant Barbarian** rage not functioning correctly. 

Corrected the rage status or passive trigger so Giant's Might and its associated size increase and damage bonus apply properly when entering rage.

---

---

### 🔴 4.3.1.1 minor spear weapon fix

[`17949fb`](https://github.com/Yoonmoonsik/dnd55e/commit/17949fb639168e15eeb2786eeb2abcbf59584e41) · *yoonmoonsik*

Fixed a minor issue with the **Spear** weapon stat entry. 

Corrected a property flag or damage definition that was causing a small unintended behavior.

---

---

### 🔴 fix tooltips

[`e86652b`](https://github.com/Yoonmoonsik/dnd55e/commit/e86652b1bd4b484e22336a17b81ebaffb49a74e2) · *yoonmoonsik*

Fixed several incorrect or missing tooltips on abilities, spells, or items. 

Players will now see accurate descriptions when hovering over the affected elements in the UI.

---

---

### 🔴 fix magic initiate sword burst

[`d0bcb45`](https://github.com/Yoonmoonsik/dnd55e/commit/d0bcb45dc0e21be2b91f7312fd2c200f14faf455) · *yoonmoonsik*

Fixed the **Magic Initiate** feat granting **Sword Burst** incorrectly. 

Corrected the spell assignment logic so the cantrip behaves properly when obtained through the feat rather than a class level.

---

---

### 🔴 fix DexterityBasedUnarmedAttack_Passive

[`52cee67`](https://github.com/Yoonmoonsik/dnd55e/commit/52cee67d9d4f4f11ee00547a2fe78b8ccbac841c) · *yoonmoonsik*

Fixed the **Dexterity-based Unarmed Attack** passive not applying correctly. 

Corrected the passive condition so characters with the appropriate features use their Dexterity modifier for unarmed strike attack and damage rolls.

---

---

### 🔴 fix #98

[`ed795fc`](https://github.com/Yoonmoonsik/dnd55e/commit/ed795fcdb807dfb5ab6bc9d36386342471059356) · *yoonmoonsik*

Fixed the bug reported in issue #98. 

Adjusted the relevant stat or spell logic to resolve the unintended behavior.

---

---


## April 14, 2026

### 🔴 fix #93

[`f1f7a84`](https://github.com/Yoonmoonsik/dnd55e/commit/f1f7a848190fab81b70fbed971a0ec6f4417b277) · *yoonmoonsik*

First fix attempt for issue #93. 

Adjusted the relevant stat or condition logic to address the reported behavior.

---

---

### 🔴 fix #93

[`a868ae6`](https://github.com/Yoonmoonsik/dnd55e/commit/a868ae61d4f802f920ac71a03f138abca102e385) · *yoonmoonsik*

Follow-up fix for issue #93. 

Addressed a remaining edge case not covered by the previous patch.

---

---

### 🔴 fix #94

[`4b42f11`](https://github.com/Yoonmoonsik/dnd55e/commit/4b42f11b78173b90cd8a7bb435b8b71ba938e2de) · *yoonmoonsik*

Fixed the bug reported in issue #94. 

Corrected the affected mechanic's stat or condition entry to restore expected behavior.

---

---

### 🔴 fix #91

[`2c337c2`](https://github.com/Yoonmoonsik/dnd55e/commit/2c337c2f57a7b05f3d23016aadd398d5ec522d5a) · *yoonmoonsik*

Fixed the bug reported in issue #91. 

Corrected the relevant passive or spell condition causing the unintended interaction.

---

---


## April 13, 2026

### 🔴 fix Radiant Retort

[`e4ed474`](https://github.com/Yoonmoonsik/dnd55e/commit/e4ed4742b55fc617a97a429f44a9d687c7e89fe5) · *yoonmoonsik*

Fixed the **Radiant Retort** feature (Twilight Cleric or related subclass) not triggering correctly. 

Corrected the reaction interrupt logic so it properly deals radiant damage back to attackers when the condition is met.

---

---

### 🔴 fix #89

[`ac7a4cc`](https://github.com/Yoonmoonsik/dnd55e/commit/ac7a4ccd3e6bf7832ea831c66bfddf52e9b2c16b) · *yoonmoonsik*

Fixed the bug reported in issue #89. 

Adjusted the relevant spell or passive condition to resolve the reported unintended behavior.

---

---

### 🔴 fix illrigger has no weapon mastery #88

[`8d75398`](https://github.com/Yoonmoonsik/dnd55e/commit/8d75398820c5185b8c9a332907209403c9cf099e) · *yoonmoonsik*

Fixed the **Illrigger** class not granting **Weapon Mastery** choices at level 1. 

Corrected the class progression entry so Illrigger characters can properly select and use Weapon Mastery properties from the start.

---

---

### 🔴 fix MAG_StrengthBonusToWeaponDamage_Passive

[`d3a8971`](https://github.com/Yoonmoonsik/dnd55e/commit/d3a89718242af159345723325c1ea8777835a29f) · *yoonmoonsik*

Fixed the **Strength Bonus to Weapon Damage** passive not applying correctly. 

Corrected the passive boost condition so Strength modifier is properly added to weapon damage rolls for the affected mechanics.

---

---

### 🔴 fix Gunslinger fighting style doesn't work #86

[`1c96183`](https://github.com/Yoonmoonsik/dnd55e/commit/1c96183080f0ec5aeb345c439d91f3aa3f6e9a1c) · *yoonmoonsik*

Fixed the **Gunslinger** fighting style not applying its bonus correctly. 

Corrected the passive condition so the style's benefit triggers properly when using firearms in combat.

---

---


## April 12, 2026

### 🔴 4.2.11.4 fix: Wyll - Missing spells & Invocations #83

[`afa6b75`](https://github.com/Yoonmoonsik/dnd55e/commit/afa6b75ef37e658392bd1f88c47f233f1bd6ec83) · *yoonmoonsik*

Fixed companion **Wyll** missing several Warlock spells and Eldritch Invocations after the mod's class overhaul. 

Restores his full spell and invocation list so he functions correctly as a pre-built Warlock companion.

---

---

### 🔴 fix: Fighter Cavalier Subclass - Warding Maneuver #84

[`e4126eb`](https://github.com/Yoonmoonsik/dnd55e/commit/e4126eb6ace39d949ed10ca343236af0e29871e3) · *yoonmoonsik*

Fixed the **Cavalier Fighter** subclass's **Warding Maneuver** reaction not functioning correctly. 

Corrected the interrupt trigger so it properly adds 1d8 to the target's AC and grants temporary hit points when an adjacent ally is attacked.

---

---

### 🔴 fix Interrupt_FightingStyle_Interception

[`dcf5156`](https://github.com/Yoonmoonsik/dnd55e/commit/dcf5156617ec0546cc2e132a07ab7ff9756ee28b) · *yoonmoonsik*

Fixed the **Interception** fighting style interrupt not triggering reliably. 

Corrected the reaction condition so it properly activates when a nearby ally is hit by an attack, reducing damage by 1d10 + proficiency bonus.

---

---

### 🔴 4.2.11.2 fix Baleful Interdict

[`597f306`](https://github.com/Yoonmoonsik/dnd55e/commit/597f306d5274b77d89da1b0a7ff2643f44e31e2b) · *yoonmoonsik*

Fixed the **Baleful Interdict** Illrigger feature not functioning correctly. 

Corrected the curse trigger or passive logic so it properly applies its penalty when the target takes the restricted action.

---

---

### 🔴 4.2.11.1 fix STYXS_APATHY

[`4a55213`](https://github.com/Yoonmoonsik/dnd55e/commit/4a55213684e4dc5628de988463e4c8040c5fb669) · *yoonmoonsik*

Fixed the **Styx's Apathy** status effect not applying or resolving correctly. 

Corrected the status condition flags so it properly inflicts its incapacitation-like effect on affected targets.

---

---


## April 10, 2026

### 🔴 4.2.9.1 fix sanguin knight

[`74eae09`](https://github.com/Yoonmoonsik/dnd55e/commit/74eae0916a39c6bd36c3eb4bdbd1a5a0df79e05e) · *yoonmoonsik*

Hotfix for the **Sanguine Knight** Illrigger subclass introduced in 4.2.9. 

Corrected a broken interaction in its blood-based features or passive stat entries.

---

---


## April 9, 2026

### 🔴 fix Archfey Patron Steps of the Fey #74

[`0200acb`](https://github.com/Yoonmoonsik/dnd55e/commit/0200acb721696819c4571f665a9c997fbd981ead) · *yoonmoonsik*

Fixed the **Archfey Patron** Warlock's **Steps of the Fey** feature not working correctly. 

Corrected the teleportation spell or reaction trigger so it properly allows the Warlock to teleport up to 30 feet as a bonus action after casting a leveled spell.

---

---

### 🔴 fix Phantasmal force damage #76

[`0b1a204`](https://github.com/Yoonmoonsik/dnd55e/commit/0b1a2045bcc2e06ef1955f2373264150bd59d0cb) · *yoonmoonsik*

Fixed **Phantasmal Force** not dealing its psychic damage correctly. 

Corrected the spell's ongoing damage trigger so it properly inflicts 1d6 psychic damage at the start of the target's turn while they believe the illusion is real.

---

---

### 🔴 fix Level 1 choices for Weapon Mastery and Divine Order are missing from companions #75

[`aeb280d`](https://github.com/Yoonmoonsik/dnd55e/commit/aeb280d755183eda21db62ee7282f0153cfe2c79) · *yoonmoonsik*

Fixed companion characters not receiving their level 1 **Weapon Mastery** and **Divine Order** choices. 

Corrected the companion progression entries so these selections are properly available during character creation and level-up.

---

---

### 🔴 4.2.7.1 fix MAG_Gish_ArcaneAcuity_Gloves_Passive

[`7383396`](https://github.com/Yoonmoonsik/dnd55e/commit/7383396e81b9957412b787ae11754b78071216f8) · *yoonmoonsik*

Fixed the **Gish Arcane Acuity Gloves** passive not applying correctly. 

Corrected the passive boost so the gloves properly grant their Arcane Acuity stacks when the wearer deals damage with a weapon attack after casting a spell.

---

---

### 🔴 fix weaponbond

[`3fd7887`](https://github.com/Yoonmoonsik/dnd55e/commit/3fd788788fc98189e63c1b2de634d20f40fc3a57) · *yoonmoonsik*

Fixed the **Weapon Bond** Eldritch Knight feature not functioning correctly. 

Corrected the bonded weapon passive so it can be summoned to hand as a bonus action and cannot be disarmed.

---

---

### 🔴 fix Burrow_GiantBadger

[`8beff8d`](https://github.com/Yoonmoonsik/dnd55e/commit/8beff8d26a6a64ee8c9d0d22f8fcf745a49089c6) · *yoonmoonsik*

Fixed the **Giant Badger** Wild Shape form's Burrow ability not working as intended. 

Corrected the movement type or spell logic so the badger can properly burrow through the ground during combat.

---

---

### 🔴 fix greenflameblade

[`54bd232`](https://github.com/Yoonmoonsik/dnd55e/commit/54bd232429f3a540e2fa8f20777d05ba53d6b429) · *yoonmoonsik*

Fixed **Green-Flame Blade** not functioning correctly. 

Corrected the cantrip's secondary fire damage logic so it properly leaps to an adjacent target using the caster's spellcasting modifier at the appropriate levels.

---

---

### 🔴 fix combatinspiration

[`7adbb1f`](https://github.com/Yoonmoonsik/dnd55e/commit/7adbb1f80ef043e634b93e590025efef314f4acc) · *yoonmoonsik*

Fixed **Combat Inspiration** (Bard: College of Valor/Swords) not triggering correctly. 

Corrected the reaction interrupt so the Bardic Inspiration die can be properly added to AC or damage rolls when the recipient is attacked or makes an attack.

---

---

### 🔴 fix druid wild shape tooltip

[`864270d`](https://github.com/Yoonmoonsik/dnd55e/commit/864270d6de92401cd7e5e78db7804f80174e764d) · *yoonmoonsik*

Fixed incorrect or missing tooltip text on the **Druid Wild Shape** ability. 

Players will now see an accurate description of the feature's rules and available forms when hovering over the ability.

---

---

### 🔴 fix warding bond

[`1db1e80`](https://github.com/Yoonmoonsik/dnd55e/commit/1db1e80c5aa3e79cbef3288a0a26b5457a130234) · *yoonmoonsik*

Fixed **Warding Bond** not applying its effects correctly. 

Corrected the spell's passive boost so the bonded target properly gains +1 AC, +1 to saving throws, and resistance to all damage, while the caster shares the damage taken.

---

---

### 🔴 fix dragonshape cost

[`bf2b7e5`](https://github.com/Yoonmoonsik/dnd55e/commit/bf2b7e537de6ffce26844421d2e8ab4dea8d9714) · *yoonmoonsik*

Fixed the **Dragon Shape** Wild Shape form having an incorrect action cost. 

Corrected the spell entry so transforming into a dragon requires the appropriate action expenditure as per the Circle of the Moon rules.

---

---

### 🔴 fix musket mastery property

[`f1576cd`](https://github.com/Yoonmoonsik/dnd55e/commit/f1576cd9e873adaef041deb8e88589bd2d2aaab2) · *yoonmoonsik*

Fixed the **Musket** not correctly applying its Weapon Mastery property. 

Corrected the weapon stat entry so the Slow mastery property triggers properly when attacking with the musket.

---

---

### 🔴 fix: Club of Hill Giant Strength #72

[`ab435e1`](https://github.com/Yoonmoonsik/dnd55e/commit/ab435e10d21f6e186449a42c89891ea40ad63541) · *yoonmoonsik*

Fixed the **Club of Hill Giant Strength** not setting the wielder's Strength score to 21 as intended. 

Corrected the item passive so the strength override applies correctly when the club is equipped.

---

---

### 🔴 fix act of the Blade is not giving a choice for the damage type #71

[`a07be7d`](https://github.com/Yoonmoonsik/dnd55e/commit/a07be7d4058f841d0bd4d5d00d67e3c18b726354) · *yoonmoonsik*

Fixed the **Act of the Blade** Illrigger feature not presenting a damage type selection. 

orrected the spell or passive logic so players can choose their infernal damage type when the ability is activated.

---

---

### 🔴 fix Agonizing Blast (Thorn Whip) #70

[`c4a4a5a`](https://github.com/Yoonmoonsik/dnd55e/commit/c4a4a5aa48ff037050fe43198c52c478d6f432c7) · *yoonmoonsik*

Fixed the **Agonizing Blast** Eldritch Invocation incorrectly applying to **Thorn Whip**. 

Corrected the invocation's condition so the Charisma modifier bonus only applies to Eldritch Blast, not other cantrips.

---

---


## April 8, 2026

### 🔴 fix Typo #69

[`0be848a`](https://github.com/Yoonmoonsik/dnd55e/commit/0be848a7b9773302bf9ba78496296109443e6975) · *yoonmoonsik*

Corrected a typo in a localization string or stat entry name. 

A minor text fix with no gameplay impact.

---

---


## April 7, 2026

### 🔴 4.2.0.2 fix True Strike #60

[`9d7f5ea`](https://github.com/Yoonmoonsik/dnd55e/commit/9d7f5ea59fc24ff328e134f1538456e23fdded27) · *yoonmoonsik*

Fixed **True Strike** not functioning correctly after its 2024 redesign. 

Corrected the cantrip so it properly functions as a melee spell attack that deals the weapon's damage die plus the spellcasting modifier, replacing the old advantage mechanic.

---

---

### 🔴 4.2.0.1 fix Rogue missing weapon proficiencies #61

[`e20b181`](https://github.com/Yoonmoonsik/dnd55e/commit/e20b1819d2fe2573c11016a4174ab4c4cc2b91fe) · *yoonmoonsik*

Fixed **Rogue** characters missing several weapon proficiencies. 

Corrected the class proficiency list so Rogues properly gain proficiency with all the weapons specified in the 2024 PHB.

---

---

### 🔴 fix Preserve Life Bug #59

[`39dcd7b`](https://github.com/Yoonmoonsik/dnd55e/commit/39dcd7bdd4fb01d05b01753eb48344631a0bfe32) · *yoonmoonsik*

Fixed the **Life Cleric** Channel Divinity: **Preserve Life** not distributing healing correctly. 

Corrected the spell logic so it properly distributes hit points among chosen targets, up to half each creature's maximum HP.

---

---

### 🔴 fix Oath of the Noble Genies's typo #58

[`caa4b70`](https://github.com/Yoonmoonsik/dnd55e/commit/caa4b70eb427c0589ff9cfea72c14eb27b641a5d) · *yoonmoonsik*

Corrected a typo in the **Oath of the Noble Genie** Paladin subclass text. 

A localization fix with no gameplay impact.

---

---

### 🔴 4.1.3.1 fix truestrike

[`fdf7fbe`](https://github.com/Yoonmoonsik/dnd55e/commit/fdf7fbe464fbbe7c02f8e524f9c0344285d08229) · *yoonmoonsik*

Additional hotfix for **True Strike** following the 4.1.3 update. 

Addressed a remaining edge case in the cantrip's melee spell attack logic.

---

---

### 🔴 fix Perform Stopping

[`10a6ea9`](https://github.com/Yoonmoonsik/dnd55e/commit/10a6ea9176801f03872ac132ca4cb543cab048d9) · *yoonmoonsik*

Fixed the **Perform** action stopping unexpectedly mid-animation or mid-cast. 

Corrected the interrupt or status condition causing the ability to cancel prematurely.

---

---

### 🔴 fix Warding flare not working on light cleric subclass #53

[`5d588ca`](https://github.com/Yoonmoonsik/dnd55e/commit/5d588ca34eb5515300558730c83518ee28bd3cbb) · *yoonmoonsik*

Fixed the **Light Cleric** subclass's **Warding Flare** reaction not activating correctly. 

Corrected the interrupt trigger so it properly imposes disadvantage on an attacker's roll when the cleric uses their reaction in response to being attacked.

---

---


## April 6, 2026

### 🔴 fix hunters mark tooltip

[`1bf625e`](https://github.com/Yoonmoonsik/dnd55e/commit/1bf625e70f93cbd5209e95002038734f5f1270a0) · *yoonmoonsik*

Fixed the **Hunter's Mark** tooltip displaying incorrect or outdated information. 

Updated the localization entry to accurately reflect the 2024 spell rules, including its bonus action transfer mechanic.

---

---

### 🔴 fix dance bard

[`1841d27`](https://github.com/Yoonmoonsik/dnd55e/commit/1841d2759327827b3eb68e38bccf2abb235d73c6) · *yoonmoonsik*

Fixed the **College of Dance Bard** subclass not functioning correctly. 

Corrected its Dazzling Footwork, Inspiring Movement, and Irresistible Dance feature interactions to behave as intended.

---

---

### 🔴 fix mind sliver

[`896b77c`](https://github.com/Yoonmoonsik/dnd55e/commit/896b77c8eb5d90c877b449c579a65eb833aee1c9) · *yoonmoonsik*

Fixed **Mind Sliver** not applying its saving throw penalty correctly. 

Corrected the cantrip's secondary effect so the target must subtract 1d4 from its next saving throw before the end of your next turn.

---

---

### 🔴 fix Devouring Blade only gives 2 attacks instead of 3 #43

[`491bbc5`](https://github.com/Yoonmoonsik/dnd55e/commit/491bbc5a261edad327bc58b1206deea6b89d3e92) · *yoonmoonsik*

Fixed **Devouring Blade** granting only 2 attacks instead of the correct 3. 

Corrected the Extra Attack implementation so the feature properly unlocks a third attack when the condition is met.

---

---

### 🔴 fix Subclass for rogue name change #50

[`61d4871`](https://github.com/Yoonmoonsik/dnd55e/commit/61d4871bdd89b22e6e9bf0c736fe4026963f69d9) · *yoonmoonsik*

Fixed a Rogue subclass displaying under an incorrect name. 

Updated the localization or stat entry to reflect the renamed subclass as per the 2024 PHB terminology changes.

---

---


## April 5, 2026

### 🔴 fix dance bard and rogue DEX unarmed attack

[`78e4b85`](https://github.com/Yoonmoonsik/dnd55e/commit/78e4b8593c0a0bd97762944c7177b3529829c03e) · *yoonmoonsik*

Fixed the **College of Dance Bard** and **Rogue** not correctly using Dexterity for unarmed attack rolls. 

Corrected the passive condition so both classes properly substitute Dexterity for Strength on unarmed strikes when applicable.

---

---

### 🔴 fix magic initiate wizard (Shield) #32

[`71c82fc`](https://github.com/Yoonmoonsik/dnd55e/commit/71c82fc9707d1da3ddb8fdf3c6cbbced89692549) · *yoonmoonsik*

Fixed **Magic Initiate: Wizard** not correctly granting the **Shield** spell.

Corrected the feat's spell assignment so Shield is properly added to the character's known spells and can be cast using the feat's spell slot.

---

---

### 🔴 fix magic initiate wizard (True strike) #32 #36

[`d97077d`](https://github.com/Yoonmoonsik/dnd55e/commit/d97077d885ce1ba19db4278e17c067950f40d5c8) · *yoonmoonsik*

Fixed **Magic Initiate: Wizard** not correctly granting the revised **True Strike** cantrip. 

Corrected the feat's cantrip assignment so the 2024 version of True Strike is properly awarded and functions as a melee spell attack.

---

---

### 🔴 fix potent cantrip

[`756f445`](https://github.com/Yoonmoonsik/dnd55e/commit/756f445feb5ca9e1984435bc08960e89193a6a8d) · *yoonmoonsik*

Fixed the **Potent Cantrip** Evocation Wizard feature not applying correctly. 

Corrected the passive so targets who succeed on saving throws against the wizard's cantrips still take half the spell's damage or its full non-damage effect.

---

---

### 🔴 fix Frenzy Tooltip

[`cada84f`](https://github.com/Yoonmoonsik/dnd55e/commit/cada84fa86c96398195cace297ed904cfe7eab2d) · *yoonmoonsik*

Fixed the **Berserker Barbarian** Frenzy feature displaying an incorrect tooltip. 

Updated the localization entry to accurately describe the Frenzy exhaustion cost and bonus attack mechanic as per the 2024 rules.

---

---


## April 4, 2026

### 🔴 fix Fighter_1_SecondWind

[`8a0b241`](https://github.com/Yoonmoonsik/dnd55e/commit/8a0b2417b3a258f2145848f7e1d0fad993fc0c92) · *yoonmoonsik*

Fixed the **Fighter** level 1 **Second Wind** feature not functioning correctly. 

Corrected the spell or passive entry so Second Wind properly restores hit points equal to 1d10 + Fighter level as a bonus action.

---

---

### 🔴 fix Combat Inspiration

[`7e44624`](https://github.com/Yoonmoonsik/dnd55e/commit/7e446247538e7665184ff583b919b700cdc4974c) · *yoonmoonsik*

Fixed **Combat Inspiration** (College of Valor/Swords Bard) not triggering on the correct events. 

Corrected the interrupt logic so the Bardic Inspiration die can be spent to add to AC when hit or to a damage roll after a successful attack.

---

---

### 🔴 fix using HitPointDice

[`0629a08`](https://github.com/Yoonmoonsik/dnd55e/commit/0629a08a82cc72f8a21b485c88ffedf317acffea) · *yoonmoonsik*

Fixed an issue with **Hit Point Dice** not being consumed or calculated correctly. 

Corrected the die type assignment or usage logic affecting short rest healing rolls for one or more classes.

---

---

### 🔴 fix breath weapon

[`a992337`](https://github.com/Yoonmoonsik/dnd55e/commit/a992337b70f5c7527651bfd281030ddcbda1befc) · *yoonmoonsik*

Fixed the **Dragonborn Breath Weapon** not functioning correctly. 

Corrected the spell entry so it uses the proper damage dice, area of effect, and saving throw DC scaling as defined in the 2024 PHB.

---

---

### 🔴 fix INTERRUPT_FIGHTINGSTYLE_PROTECTION_UNLOCK

[`1c22307`](https://github.com/Yoonmoonsik/dnd55e/commit/1c2230708625edcd3603fe5203de28658168f9d9) · *yoonmoonsik*

Fixed the **Protection** fighting style interrupt not unlocking correctly. 

Corrected the interrupt condition so the reaction properly becomes available when an adjacent ally is targeted by an attack.

---

---

### 🔴 fix Intercept

[`e66aefe`](https://github.com/Yoonmoonsik/dnd55e/commit/e66aefedbdce5d61e319f1d68d9cc5ae4e79bc4f) · *yoonmoonsik*

Fixed the **Interception** fighting style not correctly reducing incoming damage. 

Corrected the reaction logic so damage is reduced by 1d10 + the character's proficiency bonus when they intercept an attack targeting a nearby ally.

---

---

### 🔴 fix Quest_HAG_HagLair_Staff

[`fe47086`](https://github.com/Yoonmoonsik/dnd55e/commit/fe470865297ea9d3c427238b6b71223823b270d2) · *yoonmoonsik*

Fixed the **Hag Lair Staff** quest item not functioning correctly. 

Corrected the item's stat entry or passive so it behaves as intended when obtained during the hag-related quest.

---

---

### 🔴 fix Lay on Hands #21

[`1cd2f44`](https://github.com/Yoonmoonsik/dnd55e/commit/1cd2f444390838dec7ee5da9094ed48f6e02d735) · *yoonmoonsik*

Fixed **Paladin Lay on Hands** not functioning correctly. 

Corrected the healing pool logic so it properly restores hit points or cures conditions in increments up to the pool's remaining total, as per the 2024 rules.

---

---


## April 3, 2026

### 🔴 fix Custom classes no longer have a Hit Point Dice #11

[`451b9bb`](https://github.com/Yoonmoonsik/dnd55e/commit/451b9bb5133d1dbe2814b5024df3dd3d7425f62c) · *yoonmoonsik*

Fixed custom classes losing their **Hit Point Dice** after a mod update. 

Corrected the class progression entries so all custom classes properly display and use their correct hit die type for HP rolls and short rest healing.

---

---

### 🔴 fix tooltips Typo in Localization entries. #12

[`5cbb495`](https://github.com/Yoonmoonsik/dnd55e/commit/5cbb495f26afa739d1e1a7f999bd1ff7f6f8d0aa) · *yoonmoonsik*

Fixed multiple typos found in localization tooltip entries. 

Corrects spelling and grammar errors in ability and spell descriptions visible to players in the UI.

---

---

### 🔴 fix Prayer of Healing - No Short Rest effect #14

[`db1d452`](https://github.com/Yoonmoonsik/dnd55e/commit/db1d4522c8338658efb6e31d52f4d8aada69ef71) · *yoonmoonsik*

Fixed **Prayer of Healing** not granting its Short Rest effect as per the 2024 rules. 

Corrected the spell so it now also allows each target to spend one Hit Die to recover additional hit points, in addition to the base healing.

---

---

### 🔴 fix Human Race Passive - Skill selection typo #15

[`2b15b2a`](https://github.com/Yoonmoonsik/dnd55e/commit/2b15b2a4c2c8522afeb8a539dd34ba9908abe10b) · *yoonmoonsik*

Fixed a typo in the **Human** race's skill selection passive text. 

A localization correction ensuring the skill proficiency choice prompt displays the correct wording in the character creation UI.

---

---

### 🔴 fix Barkskin - Should have no concentration #17

[`e0eaa6a`](https://github.com/Yoonmoonsik/dnd55e/commit/e0eaa6a8f6a7b7ad5bfca87ebad371741f5347a9) · *yoonmoonsik*

Fixed **Barkskin** incorrectly requiring Concentration. 

As per the 2024 PHB, Barkskin no longer requires concentration — removed the flag so the spell can be maintained alongside other concentration effects.

---

---

### 🔴 fix Multiclassing into Cleric, Subclass available #13

[`2aba024`](https://github.com/Yoonmoonsik/dnd55e/commit/2aba0245e86f1fd24f877b13f5d3c98d9d5e7f47) · *yoonmoonsik*

Fixed **Cleric** subclass selection becoming available when multiclassing into Cleric at level 1. 

Corrected the progression entry so the Divine Domain subclass is only selectable at the correct level.

---

---

### 🔴 fix darkonesblessings

[`a490212`](https://github.com/Yoonmoonsik/dnd55e/commit/a49021273986802fce096b527ef33f6c9bbb06da) · *yoonmoonsik*

Fixed **Dark One's Blessings** (Fiend Warlock) not granting temporary hit points correctly when reducing a hostile creature to 0 HP.

Corrected the passive trigger so it properly awards temporary HP equal to the Warlock's Charisma modifier plus level.

---

---

### 🔴 fix tooltip

[`9b49269`](https://github.com/Yoonmoonsik/dnd55e/commit/9b4926914160565b4e0f89576786df9719385d93) · *yoonmoonsik*

Fixed an incorrect or missing tooltip on an ability or item. 

Players will now see accurate descriptions when hovering over the affected element.

---

---

### 🔴 fix inflict wounds

[`60be1b3`](https://github.com/Yoonmoonsik/dnd55e/commit/60be1b3cc3ad74957476f07b5f8d5bc9fe823adb) · *yoonmoonsik*

Fixed **Inflict Wounds** not dealing damage correctly. 

Corrected the spell's melee spell attack and damage scaling so it properly deals necrotic damage at the base and higher-slot dice as per the 2024 rules.

---

---

### 🔴 fix tooltip

[`337580a`](https://github.com/Yoonmoonsik/dnd55e/commit/337580a1b331f0edbc90c00bf5a9253166b47b05) · *yoonmoonsik*

Fixed an incorrect tooltip on a spell or ability. 

A localization correction with no gameplay impact.

---

---

### 🔴 fix Warding Bond - Range #10

[`4892f6c`](https://github.com/Yoonmoonsik/dnd55e/commit/4892f6cccac75ae1242cc33f0dac8495c6e20198) · *yoonmoonsik*

Fixed **Warding Bond** having an incorrect range. 

Corrected the spell's targeting radius so the bond can only be established with a creature within the proper touch range, and damage sharing only occurs while within 60 feet.

---

---

### 🔴 fix Sorcerer - Metamagic cost #4

[`032d2b2`](https://github.com/Yoonmoonsik/dnd55e/commit/032d2b27c858be4898510ff4ee34690fe29379ea) · *yoonmoonsik*

Fixed **Sorcerer Metamagic** options having incorrect Sorcery Point costs.

Corrected the cost values for affected Metamagic options to match the 2024 PHB pricing (e.g., Twinned Spell, Quickened Spell).

---

---

### 🔴 minor fix fighting style feats

[`43ad20c`](https://github.com/Yoonmoonsik/dnd55e/commit/43ad20c0b391d906e013492ee646c9ffd32b8525) · *yoonmoonsik*

Applied minor corrections to **Fighting Style** feats. 

Fixes small condition or prerequisite errors that were causing unintended behavior when these feats were selected outside of a Fighter or Paladin class.

---

---

### 🔴 fix Shadowblade - Spell duration and concentration missing. #7

[`4cb78f7`](https://github.com/Yoonmoonsik/dnd55e/commit/4cb78f7107cf40a3379f306a68451e6f269879e4) · *yoonmoonsik*

Fixed **Shadow Blade** missing its duration and Concentration requirement. 

Added the proper spell flags so the summoned psychic blade lasts 1 minute and is dropped if concentration is broken.

---

---

### 🔴 fix Hold Monster - Description #6

[`be1bfd7`](https://github.com/Yoonmoonsik/dnd55e/commit/be1bfd7cfca5e7c675dc534c13976d4604530b05) · *yoonmoonsik*

Fixed the **Hold Monster** spell displaying an incorrect or placeholder description. 

Updated the localization entry to accurately describe its Paralyzed condition, saving throw, and concentration mechanics.

---

---

### 🔴 fix Druid - Primal Order Selection type #8

[`f830a5d`](https://github.com/Yoonmoonsik/dnd55e/commit/f830a5de5aed7395e2aa9a89a982db55e22a5f32) · *yoonmoonsik*

Fixed the **Druid Primal Order** selection using the wrong UI selection type. 

Corrected the progression entry so the Magician or Warden choice appears as a proper single-select option at character creation.

---

---

### 🔴 fix Druid - Subclass Icon Missing #9

[`48a920f`](https://github.com/Yoonmoonsik/dnd55e/commit/48a920f50e7d25e199233074badebb12ca319bf1) · *yoonmoonsik*

Fixed Druid subclasses displaying without an icon in the character creation screen. 

Added the missing icon references so all Druid circles show their correct visual in the subclass selection UI.

---

---

### 🔴 fix Sorcerer - Draconic Bloodline HP Increase Tooltip #5

[`a24fe9a`](https://github.com/Yoonmoonsik/dnd55e/commit/a24fe9ae75a15f1197ebdb9312cd022477e689fc) · *yoonmoonsik*

Fixed the **Draconic Bloodline Sorcerer** HP increase feature displaying an incorrect tooltip. 

Updated the localization so the passive's description correctly states it adds 1 HP per Sorcerer level.

---

---

### 🔴 fix Astarion and Gale Cannot Respec #3

[`e8e07dc`](https://github.com/Yoonmoonsik/dnd55e/commit/e8e07dcde0cefe4f06fde47128aedd6aea30827d) · *yoonmoonsik*

Fixed **Astarion** and **Gale** being unable to respec after installing the mod. 

Corrected their companion progression entries so the respec system can properly process their class data without errors.

---

---

### 🔴 fix Human Origin Feat - Musician #1

[`b077864`](https://github.com/Yoonmoonsik/dnd55e/commit/b077864ab006876d6400f89f8459bf44a7856caa) · *yoonmoonsik*

Fixed the **Human** race Origin Feat not correctly granting the **Musician** feat. 

The first reported issue on the tracker — corrected the feat assignment so Human characters can properly select and receive Musician at character creation.

---

---

### 🔴 minor fix weaponmastery

[`0857721`](https://github.com/Yoonmoonsik/dnd55e/commit/0857721402e0c7a89ae4d421c228725ffa946552) · *yoonmoonsik*

Applied minor corrections to **Weapon Mastery** passive entries. 

Fixes a small condition or flag issue causing unintended behavior in one or more mastery properties.

---

---

### 🔴 fix divine favor

[`81188c7`](https://github.com/Yoonmoonsik/dnd55e/commit/81188c7a888a114c3f1a55ee0dfc425489215715) · *yoonmoonsik*

Fixed **Divine Favor** not applying its radiant damage bonus correctly. 

Corrected the spell's concentration boost so it properly adds 1d4 radiant damage to weapon attack hits for the spell's duration.

---

---

### 🔴 fix sharpshooter

[`e73383e`](https://github.com/Yoonmoonsik/dnd55e/commit/e73383e7bc4fbaa6bab16b46d70f719d730e14de) · *yoonmoonsik*

Fixed the **Sharpshooter** feat not functioning correctly. 

Corrected the passive so it properly ignores half and three-quarters cover on ranged attacks, and the optional -5/+10 trade-off works as intended per the 2024 rules.

---

---


## April 2, 2026

### 🔴 fix hellrider pride tooltip

[`76c2815`](https://github.com/Yoonmoonsik/dnd55e/commit/76c28158dcca160c7eef78da5733022a39202251) · *yoonmoonsik*

Fixed the **Hellrider's Pride** item or feature displaying an incorrect tooltip. 

Updated the localization entry to accurately describe its bonus or effect.

---

---

### 🔴 fix GLO_Baelen

[`410e9a7`](https://github.com/Yoonmoonsik/dnd55e/commit/410e9a72727b47ca12c74b6c67cb20c24d3a28d0) · *yoonmoonsik*

Fixed an issue with **Baelen** (NPC in the Underdark mushroom field) caused by mod interactions. 

Corrected his stat or script entry so he behaves correctly in the encounter.

---

---

### 🔴 fix BardicInspiration_Ability

[`357afce`](https://github.com/Yoonmoonsik/dnd55e/commit/357afce102be1e37d83829d9f12c3dcbb26d1dd9) · *yoonmoonsik*

Fixed the **Bardic Inspiration** ability not triggering or refreshing correctly. 

Corrected the passive or spell condition so inspiration dice are properly granted and consumed per the 2024 rules.

---

---

### 🔴 fix weaponmastery push

[`99c21a6`](https://github.com/Yoonmoonsik/dnd55e/commit/99c21a60b1f908dcc187b96b32957f34fac998c2) · *yoonmoonsik*

Fixed the **Push** Weapon Mastery property not working correctly. 

Corrected the passive trigger so successfully hitting with a Push-mastery weapon properly allows the attacker to push the target up to 10 feet away.

---

---

### 🔴 fix Interception

[`00226e0`](https://github.com/Yoonmoonsik/dnd55e/commit/00226e07f75869447c22dd219be9e830cda77511) · *yoonmoonsik*

Fixed the **Interception** fighting style not reducing damage correctly. 

Corrected the reaction logic so damage to a nearby ally is properly reduced by 1d10 + proficiency bonus when the reaction is used.

---

---

### 🔴 fix weaponmasteries

[`39bfd3e`](https://github.com/Yoonmoonsik/dnd55e/commit/39bfd3e5280537d1bab9faa2adf15c07a06f4d04) · *yoonmoonsik*

Fixed multiple **Weapon Mastery** properties not functioning correctly. 

Broad correction pass across Cleave, Graze, Sap, Topple, and other mastery passives to address condition and trigger issues.

---

---


## April 1, 2026

### 🔴 fix MAG_Fire_AlwaysDippedInFire_Greatsword

[`41b6747`](https://github.com/Yoonmoonsik/dnd55e/commit/41b6747a9b682d12c6a38d7c84bd8faa85658f24) · *yoonmoonsik*

Fixed the **Always Dipped in Fire Greatsword** passive not applying its fire damage correctly. 

Corrected the passive boost so the weapon consistently deals its additional fire damage on hit without requiring manual dipping.

---

---

### 🔴 fix elf respec

[`3fb9538`](https://github.com/Yoonmoonsik/dnd55e/commit/3fb953898cd6197af9d6b48c01eab49143c2dd69) · *yoonmoonsik*

Fixed **Elf** characters being unable to respec correctly. 

Corrected the Elf race progression entry so the respec system can process their racial traits without errors or softlocks.

---

---


## March 31, 2026

### 🔴 minor fixes

[`79ba13e`](https://github.com/Yoonmoonsik/dnd55e/commit/79ba13eb95c13eb1e14345390143a47959fdb0ff) · *yoonmoonsik*

Applied several minor corrections across stat entries, spell conditions, or passive flags to address small bugs identified during testing.

---

---

### 🔴 minor fixes

[`e921cc9`](https://github.com/Yoonmoonsik/dnd55e/commit/e921cc96c81ab6cd66a517750ff4929b38adc060) · *yoonmoonsik*

Applied minor corrections across several stat or spell entries to address small unintended behaviors identified during the Sorcerer subclass update pass.

---

---


## March 30, 2026

### 🔴 fix Psychic Blade

[`0b41866`](https://github.com/Yoonmoonsik/dnd55e/commit/0b41866bf3d121963fda70d02b69718f428854d4) · *yoonmoonsik*

Fixed **Psychic Blade** (Soulknife Rogue) not dealing damage correctly. 

Corrected the finesse melee or ranged spell attack logic so the blade properly deals psychic damage using the Rogue's Dexterity modifier.

---

---


## March 28, 2026

### 🔴 fix magicinitiate

[`6dcdedf`](https://github.com/Yoonmoonsik/dnd55e/commit/6dcdedfd405ea008950f05c0f2a270281c2da119) · *yoonmoonsik*

Fixed **Magic Initiate** not correctly granting its selected spells. 

Corrected the feat's spell assignment logic to ensure the chosen cantrips and leveled spell are properly added to the character's spell list.

---

---


## March 27, 2026

### 🔴 fix wildshape(Moon Druid)

[`cf72ad8`](https://github.com/Yoonmoonsik/dnd55e/commit/cf72ad80a1f91544bf8599f24843e4055954b1e7) · *yoonmoonsik*

Fixed **Circle of the Moon Druid** Wild Shape not functioning correctly. 

Corrected the available form list, temporary HP grant on transformation, and combat Wild Shape action cost to match the 2024 rules.

---

---

### 🔴 fix MagicInitiate

[`65a3da6`](https://github.com/Yoonmoonsik/dnd55e/commit/65a3da6a8c61b87ef1a2b11e8ccd59276c6ec60b) · *yoonmoonsik*

Fixed **Magic Initiate** not granting its spells correctly after a previous update broke the feat assignment logic.

Restored proper cantrip and spell granting for all class variants of the feat.

---

---


## March 25, 2026

### 🔴 fix blooded

[`4aed34d`](https://github.com/Yoonmoonsik/dnd55e/commit/4aed34d0e9d68cc6faaa4852a813fc19fca9ad6e) · *yoonmoonsik*

Fixed the **Blooded** passive or condition not applying correctly. 

Corrected the trigger logic so the effect activates properly when the character is reduced below half their maximum hit points.

---

---

### 🔴 fix cleric spelllist

[`c810870`](https://github.com/Yoonmoonsik/dnd55e/commit/c810870c53efbce717c70b4e834aef6e11231492) · *yoonmoonsik*

Fixed the **Cleric** spell list missing or incorrectly assigning spells after a previous update. 

Restored the full 2024 Cleric spell list ensuring all spells are available at their correct levels.

---

---

### 🔴 fix magicinitiate

[`a5db0ea`](https://github.com/Yoonmoonsik/dnd55e/commit/a5db0eadf36cf038f6fd2dde26ec4daf82278ecb) · *yoonmoonsik*

Fixed **Magic Initiate** again following additional edge cases discovered after the previous patch.

Ensures all class variants of the feat correctly grant their two cantrips and one leveled spell.

---

---


## March 18, 2026

### 🔴 fix: block pre-combat dash speed exploit

[`bb33f5e`](https://github.com/Yoonmoonsik/dnd55e/commit/bb33f5edf54dc595e9e9c9d6ace7ac57c10dbd67) · *yoonmoonsik*

Fixed a pre-combat Dash exploit that allowed unintended movement speed carryover into combat.

Added a passive that automatically removes Dash-related statuses when combat starts.

---

---
