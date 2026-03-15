# List of Spells

This page reflects the **current in-code behavior** of the spell system.

Important note:

- The current implementation does **not** enforce spell-specific minimum tiers.
- A spell uses the tier of the grimoire used during inscription, and that value becomes the rune's spell level.

## Current Scroll-Based Spells

- **Fire:** Targets an entity up to `12 blocks` away for `level * 2 * powerMultiplier` fire damage and adds `level * 40` fire ticks. If you target a block face instead, it places fire on the adjacent block.
- **Fire Friend:** Grants the caster **Fire Resistance** for `level * 30 seconds`.
- **Storm:** Targets an entity up to `12 blocks` away for `level * 2 * powerMultiplier` magic damage. At level `3+`, it also summons lightning if the target can see the sky. At level `3`, that lightning is visual-only; from level `4` onward, it is a real strike.
- **Frost:** Targets an entity up to `12 blocks` away for freeze damage, adds `level * 60` frozen ticks, and applies **Slowness** for `level * 3 seconds` with amplifier `level - 1`.
- **Frost Walker:** Currently a placeholder. The cast succeeds, but no world effect is applied yet. ✓ This is not in the mod in its final form yet, but I plan to add it soon.
- **Heal:** Restores the caster for `level * 2 * powerMultiplier` health.
- **Mend:** Repairs the first damaged armor piece found on the caster by `level * 100 * powerMultiplier` durability.
- **Stabilize:** Grants the caster **Damage Resistance** for `level * 10 seconds`.
- **Cleanse:** Removes all status effects from the caster.
- **Breathe:** Grants the caster **Water Breathing** for `level * 30 seconds`.
- **Fertilize:** Targets a block up to `6 blocks` away, consumes `1 Bone Meal` from the player's inventory, and applies a bonemeal growth effect.
- **Light:** Grants the caster **Night Vision** for `level * 30 seconds`.
- **Breaker:** Breaks the targeted block up to `6 blocks` away if the block is normally breakable, and drops its loot.
- **Ward:** Grants the caster **Absorption** for `level * 30 seconds` with amplifier `level - 1`.
- **Stonebind:** Converts the targeted **lava** block up to `12 blocks` away into **Obsidian**.
- **Reach:** Teleports the caster to the looked-at hit position up to `20 blocks` away, landing `1 block` above the hit point.
- **Silence:** Applies **Weakness** to a targeted living entity up to `12 blocks` away for `level * 10 seconds` with amplifier `level - 1`.

## Internal Spell Types Not Yet Exposed by Scrolls

The codebase also contains spell types for:

- **Heartstone**
- **Wolves**

They exist in the spell executor, but they are not currently wired to the normal scroll and grimoire item flow documented in this wiki.
