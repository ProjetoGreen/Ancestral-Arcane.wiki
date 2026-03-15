# Runes & Grimoires

Magic in Ancestral Arcane moves through two core item families:

- **Runes**, which store the spell you will cast
- **Grimoires**, which store the spell pattern used to inscribe a rune

## How to Read This Page

- Anything described without a special note is part of the base flow the wiki wants the player to learn.
- Whenever a rule is still a balancing target or not fully locked in code yet, it is marked with `✓`.
- **Current behavior** notes are kept separate at the end of the relevant sections.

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

### 2.1 Rune Reuse and Decay

Runes are reusable, but not permanent.

- Each inscribed rune has a limited number of uses before it decays by one tier.
- Planned baseline durability is tied to rune tier.

| Rune Tier | Planned uses before decay |
|:---:|:---:|
| I | `3` |
| II | `6` |
| III | `9` |
| IV | `12` |
| V | `15` |

Wear per cast is determined by the difference between **rune tier** and **wand tier**:

- If the wand tier is **2 or more tiers above** the rune, the cast only adds `0.5` wear.
- If the wand tier is the **same tier**, or only `1` tier above, the cast adds `1` wear.
- If the wand tier is **below** the rune tier, the cast adds `2` wear.

This is the intended balancing target for the next implementation pass.
✓ This final durability rule is not in the mod in its final form yet, but I plan to add it soon.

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

Current-behavior note:

- the wiki already treats these upgrade families as the stable intended direction, but fine balance may still move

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
- Planned use target:
  - Tier I = `3`
  - Tier II = `6`
  - Tier III = `9`
  - Tier IV = `12`
  - Tier V = `15`
- Every rune inscription consumes **1 use**.
- Simple elemental spells start at `Tier I`.
- Complex spells start at `Tier II`.
- Composite spells, summons, and return spells start at `Tier III`.
- If the spell is below its minimum tier, inscription should fail.

Balance reading:

- more expensive grimoires need to return more inscriptions
- the higher cost of Tiers IV and V makes more sense with a larger use reserve

✓ This final use-count and minimum-tier rule by spell category is not in the mod in its final form yet, but I plan to add it soon.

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

## State Summary

- **Already in the current flow:** crude runes, empty runes, empty grimoires, basic inscription, and forgotten-grimoire recovery
- **Still design-facing:** final wear by tier, final grimoire use counts, and spell minimum-tier locking

## See Also

- [Crafting Recipes](Crafting-Recipes)
- [The Arcane Smithing Table](Arcane-Smithing-Table)
- [Wands & Casting](Wands-and-Casting)
