# The Arcane Smithing Table

The Arcane Smithing Table is the central workstation of Ancestral Arcane. It starts at **table level 1** and handles grimoire inscription, rune inscription, rune upgrades, wand binding, wand unbinding, and forgotten-book recovery.

## Interface

The table uses:

- **Input 1:** Base item
- **Input 2:** Secondary item
- **Input 3:** Material or catalyst
- **Output:** Result item or upgrade confirmation

## Table Level Upgrades

Each placed table tracks its own level from **1 to 5**.

- **Level 1 -> 2:** `2 Amethyst Shards + 4 Copper Ingots`
- **Level 2 -> 3:** `2 Echo Shards + 4 Iron Ingots`
- **Level 3 -> 4:** `1 Chorus Flower + 4 Gold Ingots`
- **Level 4 -> 5:** `2 Netherite Scrap + 2 Echo Shards`

When the recipe is valid, the output slot shows a confirmation item. Taking it applies the upgrade.

## Supported Operations

### 1. Scroll -> Spell Grimoire

Place an **Empty Grimoire** and a **Scroll** in the first two input slots.

- The resulting spell grimoire keeps the empty grimoire's tier.
- A newly created spell grimoire starts with `tier * 2` uses.

### 2. Spell Grimoire -> Inscribed Rune

Place an **Empty Rune** and a **Spell Grimoire** in the first two input slots.

- Crude runes do not work here; the rune must already be purified.
- The rune tier must be **greater than or equal to** the grimoire tier.
- The output rune stores the spell from the grimoire.
- The inscribed rune starts with:
  - spell level = grimoire tier
  - `charges = tier * 10`
  - `dirty = 0`
- Each inscription consumes **1 use** from the grimoire.

### 3. Upgrade an Empty Rune

Place an **Empty Rune** in Input 1 and a catalyst in Input 3.

Supported catalysts:

- `Blaze Powder`
- `Quartz`
- `Ghast Tear`

Rules:

- Only empty, non-crude runes can be upgraded.
- A rune can only keep **one upgrade family** at a time.
- Upgrade level is capped at `min(3, rune tier)`.

### 4. Bind a Rune to a Wand

Place a **Wand** in Input 1 and an **Inscribed Rune** in Input 2.

- The wand must not already contain a rune.
- The result is the wand with the rune stored inside it.

### 5. Unbind a Wand

Place only a **Wand** in Input 1.

- The output is the wand with no bound rune.
- The stored rune is returned to the player inventory or dropped if the inventory is full.

### 6. Recover a Forgotten Magic Book

Place a **Forgotten Magic Book** in Input 1 and **Glowstone Dust** in Input 3.

- Tier I costs `8 Glowstone Dust`
- Tier II+ costs `tier * 16 Glowstone Dust`

Current implementation note:

- The output is an **empty grimoire shell** of the stored tier.

## Current Behavior Notes

- Tier II+ grimoires degrade into a **Forgotten Magic Book** one tier lower when they reach `0` uses.
- Tier I grimoires currently break down into `8 Glowstone Dust` instead of creating a forgotten book.
- Table level is stored on the block entity, so different placed tables can be at different levels.

## See Also

- [Crafting Recipes](Crafting-Recipes)
- [Runes & Grimoires](Runes-and-Grimoires)
- [Wands & Casting](Wands-and-Casting)
