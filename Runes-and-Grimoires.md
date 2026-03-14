# Runes & Grimoires

Magic in Ancestral Arcane moves through two core item families:

- **Runes**, which store the spell you will cast
- **Grimoires**, which store the spell pattern used to inscribe a rune

## Rune Progression

### 1. Crude Runes

Crude Runes are the first stage of rune crafting. They exist from **Tier I to Tier V**.

- Craft them in a normal Crafting Table.
- Smelt them in a **Blast Furnace**.
- The output is an **Empty Rune** of the same tier.

### 2. Empty Runes

Empty Runes are the blank stones used by the Arcane Smithing Table.

- An Empty Rune can be inscribed with any spell grimoire.
- The rune tier must be **greater than or equal to** the grimoire tier.
- A newly inscribed rune starts with `level * 10` charges.

### 3. Upgraded Runes

Before inscription, an Empty Rune can be upgraded in the Arcane Smithing Table.

Supported upgrade materials:

- `Blaze Powder`
- `Quartz`
- `Ghast Tear`

Upgrade rules:

- Only empty, non-crude runes can be upgraded.
- A rune can only keep **one upgrade family** at a time.
- Upgrade level is capped at `min(3, rune tier)`.

Matching upgrades currently reduce cast time:

- `blaze` upgrades reduce **Fire** cast time by `10%`, `20%`, or `30%`
- `quartz` upgrades reduce **Storm** cast time by `10%`, `20%`, or `30%`
- `tear` upgrades reduce **Mend** cast time by `10%`, `20%`, or `30%`

## Grimoire Progression

### 1. Empty Grimoires

Empty Grimoires exist from **Tier I to Tier V**.

- Their tier is determined when crafted.
- That same tier is kept when the grimoire becomes a spell grimoire.

### 2. Spell Grimoires

To create a spell grimoire, combine:

- an **Empty Grimoire**
- a **Scroll**

This is done in the **Arcane Smithing Table**.

Spell grimoire rules:

- The resulting spell grimoire keeps the empty grimoire's tier.
- A new spell grimoire starts with `tier * 2` uses.
- Every rune inscription consumes **1 use**.

### 3. Forgotten Magic Books

When a spell grimoire runs out of uses, the current implementation behaves like this:

- **Tier II+ grimoires** become a **Forgotten Magic Book** one tier lower
- **Tier I grimoires** currently break down into `8 Glowstone Dust`

Forgotten books can be processed in the Arcane Smithing Table with Glowstone Dust:

- Tier I costs `8 Glowstone Dust`
- Tier II+ costs `tier * 16 Glowstone Dust`

Current implementation note:

- The recovery output is an **empty grimoire shell** of the stored tier

## Recommended Loop

1. Craft a **Crude Rune**
2. Smelt it into an **Empty Rune**
3. Craft an **Empty Grimoire**
4. Use the Arcane Smithing Table to turn **Scroll + Empty Grimoire** into a **Spell Grimoire**
5. Use the Arcane Smithing Table again to turn **Spell Grimoire + Empty Rune** into an **Inscribed Rune**
6. Bind the inscribed rune to a wand

## See Also

- [Crafting Recipes](Crafting-Recipes)
- [The Arcane Smithing Table](Arcane-Smithing-Table)
- [Wands & Casting](Wands-and-Casting)
