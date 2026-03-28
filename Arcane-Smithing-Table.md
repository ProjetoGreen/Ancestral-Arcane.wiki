# The Arcane Smithing Table

The Arcane Smithing Table is the central workstation of Ancestral Arcane. It starts at **table level 1** and handles grimoire inscription, rune inscription, rune upgrades, wand binding, wand unbinding, forgotten-book recovery, and future modular wand interactions.

## Interface

![Arcane Smithing Table interface example](imgs/gui/arcane_table_gui_exemple.png)

The table uses:

## Table Level Upgrades

Each placed table tracks its own level from **1 to 5**.

- **Level 1 -> 2:** `2 Amethyst Shards + 4 Copper Ingots`
- **Level 2 -> 3:** `2 Echo Shards + 4 Iron Ingots`
- **Level 3 -> 4:** `1 Chorus Flower + 4 Gold Ingots`
- **Level 4 -> 5:** `2 Netherite Scrap + 2 Echo Shards`

When the recipe is valid, the output slot shows a confirmation item. Taking it applies the upgrade.

Items installed in those upgrade slots unlock higher complexity operations, higher tiers, and advanced wand interactions.

Slots `5 / 6 / 7`:

- unlock higher-tier table operations
- support advanced wand manipulation
- act as structural capacity, not as the main recipe input

## Supported Operations

### 1. Scroll -> Spell Grimoire

Place an **Empty Grimoire** and a **Scroll** in the first two input slots.

- The resulting spell grimoire keeps the empty grimoire's tier.
- A newly created spell grimoire starts with uses based on its tier:
  - Tier I: `3`
  - Tier II: `6`
  - Tier III: `9`
  - Tier IV: `12`
  - Tier V: `15`
- Each rune inscription consumes **1 use**.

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

### 6. Leather Wand Operations

Wands with a leather grip are treated as modular wands.

#### Standard leather wand

- rune swapping remains centered on the table
- the table is the safe place to remove the current rune and insert another
- this separates the leather wand from the common wand, which stays more rigid

Basic flow:

- **Input 1:** leather wand
- **Input 2:** new inscribed rune, if a swap is being made
- **Output 4:** updated wand

#### Leather Wand with Fragment of All Knowledge

- the `Fragment of All Knowledge` turns the wand into a rapid-swap variant
- after that upgrade, rune swapping no longer depends only on the table
- the table still remains the preparation and upgrade station for that wand

Planned upgrade flow:

- **Input 1:** leather wand
- **Input 2:** `Fragment of All Knowledge`
- **Output 4:** leather wand with rapid swapping

This is the layer where the table handles sophisticated wand variants:

- a common wand keeps only one rune
- a leather wand gains practical arcane maintenance
- the `Fragment of All Knowledge` version allows rune swapping outside the table
- the table's `5 / 6 / 7` slots act as support for these rarer operations
- the advanced modular wand can receive up to `3` **Tier V Empty Grimoires**
- each socketed grimoire represents one internal rune slot
- the final result is a wand with up to `3` equipped runes, but only `1` active at a time

At this point, the table transforms from a conversion bench into an arcane configuration station.

### 8. Recover a Forgotten Magic Book

Place a **Forgotten Magic Book** in Input 1 and **Glowstone Dust** in Input 3.

- Tier I costs `8 Glowstone Dust`
- Tier II+ costs `tier * 16 Glowstone Dust`

Current implementation note:

- The output is an **empty grimoire shell** of the stored tier.

- Tier II+ grimoires degrade into a **Forgotten Magic Book** one tier lower when they reach `0` uses.
- Tier I grimoires break down into `8 Glowstone Dust`.
- Table level is stored on the block entity, so different placed tables can be at different levels.

## See Also

- [Crafting Recipes](Crafting-Recipes)
- [Runes & Grimoires](Runes-and-Grimoires)
- [Wands & Casting](Wands-and-Casting)
