# List of Spells

Ancestral Arcane focuses on **Deterministic Spells**. These are spells that do something concrete in the world, ranging from elemental effects to block manipulation.

Scrolls themselves **cannot be cast directly**. They must be inscribed into a **Grimoire** and bound to a **Wand** through an **Empty Rune**.

Each spell scroll requires a specific Tier of Rune to hold it. 

### 🔥 Elemental & Utility Spells

1. **Fire Spell**
   * *Effect:* Shoots a fireball that ignites targets or targets a block to set it ablaze.
   * *Minimum Tier Required:* 1
   * *Tier Scaling:* Each tier increases the direct fire damage calculation (`Level * 2`) and the amount of ticks the target will remain burning (`Level * 40` ticks).

2. **Fire Friend Spell**
   * *Effect:* Grants Temporary Fire Resistance to the caster or a friendly target.
   * *Minimum Tier Required:* 2
   * *Tier Scaling:* Each tier increases the buff duration (`Level * 30 seconds`).

3. **Storm Spell**
   * *Effect:* Summons a lightning strike at the targeted location.
   * *Minimum Tier Required:* 3
   * *Tier Scaling:* Direct magic damage is multiplied by the tier (`Level * 2`). At Tier 3+, lightning strikes the target if exposed to the sky.

4. **Frost Spell**
   * *Effect:* Unleashes a freezing wave, damaging and applying a slowness effect to enemies.
   * *Minimum Tier Required:* 2
   * *Tier Scaling:* Freeze damage increases per tier. Adds (`Level * 3 seconds`) of Freeze time. Slowness level (amplifier) scales actively as `Tier - 1`, and the duration is (`Level * 3 seconds`).

5. **Frost Walker Spell**
   * *Effect:* Grants the Frost Walker enchantment effect temporarily, allowing you to walk on water.
   * *Minimum Tier Required:* 3
   * *Tier Scaling:* Higher tiers increase the radius and duration of the ice block formation.

6. **Heal Spell**
   * *Effect:* Restores the caster's health and provides a brief regeneration effect.
   * *Minimum Tier Required:* 2
   * *Tier Scaling:* Heals the caster for `Tier * 2` points of health (1 full heart per tier).

7. **Mend Spell**
   * *Effect:* Repairs the durability of the item currently held in the off-hand using ARC (magical energy/durability) from the wand.
   * *Minimum Tier Required:* 4
   * *Tier Scaling:* Repairs `Tier * 100` durability points per cast.

8. **Cleanse Spell**
   * *Effect:* Removes all negative status effects (like Poison, Wither, Slowness) from the caster.
   * *Minimum Tier Required:* 2
   * *Tier Scaling:* Cleanse is absolute, but higher tiers reduce the wand charge consumption.

### 🌍 World Manipulation Spells

9.  **Stabilize Spell**
    * *Effect:* Creates a temporary safe zone or stabilizes a block entity/ritual.
    * *Minimum Tier Required:* 4
    * *Tier Scaling:* Grants Damage Resistance for `Tier * 10 seconds`.

10. **Breathe Spell**
    * *Effect:* Grants Water Breathing to allow deep underwater exploration.
    * *Minimum Tier Required:* 2
    * *Tier Scaling:* Grants Water Breathing for `Tier * 30 seconds` per cast.

11. **Fertilize Spell**
    * *Effect:* Rapidly grows crops and saplings in an area around the caster, similar to mass-Bone Meal.
    * *Minimum Tier Required:* 1
    * *Tier Scaling:* Higher tiers expand the bonemeal effect radius and potency.

12. **Light Spell**
    * *Effect:* Spawns a floating magical light source at the targeted location.
    * *Minimum Tier Required:* 1
    * *Tier Scaling:* Grants exact Night Vision directly to the user for `Tier * 30 seconds`.

13. **Breaker Spell**
    * *Effect:* Instantly breaks a targeted block (up to a certain hardness) and drops its item. Useful for quick mining.
    * *Minimum Tier Required:* 3
    * *Tier Scaling:* Higher tiers bypass stronger block hardness requirements.

14. **Ward Spell**
    * *Effect:* Pushes away hostile entities in a small radius around the caster, acting as a magical shield.
    * *Minimum Tier Required:* 4
    * *Tier Scaling:* Provides the Absorption effect. The buff lasts for `Tier * 30 seconds` and the amplifier is `Tier - 1` (providing 2 extra golden hearts per tier above 1).

15. **Stonebind Spell**
    * *Effect:* Temporarily turns nearby lava into obsidian or hardens softer materials.
    * *Minimum Tier Required:* 3
    * *Tier Scaling:* Higher tiers increase the area of effect for the lava-to-obsidian conversion.

16. **Reach Spell**
    * *Effect:* Extends the player's interaction range for a short period, allowing you to place or break blocks from further away. Cast teleportation directly onto the block.
    * *Minimum Tier Required:* 2
    * *Tier Scaling:* Scales the active teleportation interaction distance.

17. **Silence Spell**
    * *Effect:* Muffles sound and prevents wardens or sculk sensors from detecting the player's movements.
    * *Minimum Tier Required:* 4
    * *Tier Scaling:* Inflicts Weakness to the target for `Tier * 10 seconds` with a `Tier - 1` amplifier.

---
*Note: The tiers listed here represent the minimum Crude/Empty Rune tier required to successfully inscribe the Grimoire in the Arcane Smithing Table.*
