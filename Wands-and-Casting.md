# Wands & Casting

This page describes the planned wand identity and balancing direction for the wiki. The crafting side is documented separately in [Crafting Recipes](Crafting-Recipes).
✓ Part of this behavior is not in the mod in its final form yet, but I plan to add it soon.

## How to Read This Page

- This page mixes rules already recognizable in the mod with the final intended wand direction.
- Whenever a part still depends on future implementation, it is marked with `✓`.
- When the wiki talks about modular variants or rapid swapping, read that as design target rather than fully finalized current code behavior.

## Wand Tiers

Wands are defined by their catalyst material.

The material defines:

- channeling efficiency
- magical affinity
- impurity tolerance (`reuse`)
- cast stability

## Tier Table

| Tier | Wand | Channeling | Reuse | Affinity |
|:---:|:---|:---:|:---:|:---|
| I | `flint_wand` | `70%` | `5` | fire |
| II | `copper_wand` | `80%` | `4` | electricity |
| III | `iron_wand` | `85%` | `3` | neutral |
| IV | `golden_wand` | `95%` | `3` | neutral |
| V | `diamond_wand` | `100%` | `1` | block breaker |
| V | `emerald_wand` | `100%` | `1` | heal |
| V | `netherite_wand` | `100%` | `1` | electricity |

Diamond, Emerald, and Netherite are treated as the three high-level wand paths: same top-tier channeling, different specializations.

## What Each Attribute Means

### Channeling

Channeling is the multiplier applied to the rune output.

Example:

```text
rune damage = 10

flint (70%)
-> real damage = 7

netherite (100%)
-> real damage = 10
```

### Reuse

Reuse is how much dirty a rune can tolerate before it loses level.

| Material | Dirty limit |
|:---|:---:|
| flint | `5` |
| copper | `4` |
| iron | `3` |
| gold | `3` |
| diamond | `1` |
| emerald | `1` |
| netherite | `1` |

Rune wear is also affected by the gap between rune tier and wand tier:

- wand `2+` tiers above the rune: `0.5` wear per cast
- wand at the same tier, or `+1`: `1` wear per cast
- wand below the rune tier: `2` wear per cast

Planned durability target:

- Tier I rune: `3` uses
- Tier II rune: `6` uses
- Tier III rune: `9` uses
- Tier IV rune: `12` uses
- Tier V rune: `15` uses

✓ This final wear formula is not in the mod in its final form yet, but I plan to add it soon.

### Affinity

Some wands are intended to perform better with certain spell families.

| Wand | Bonus focus |
|:---|:---|
| flint | fire spells |
| copper | storm spells |
| diamond | breaker |
| emerald | heal |
| netherite | storm |

This can reduce:

- cast cost
- cast time
- dirty gain

## Leather Grip Upgrade

Each base wand can also have:

`_wand_leather_grip`

This represents:

- better ergonomics
- more stable casting

Suggested effect:

- `-10%` cast time
- `+1` reuse
✓ This final bonus is not in the mod in its final form yet, but I plan to add it soon.

## Wand Variants

Wands now follow a clearer variant line.

### 1. Standard wand

- has one active rune
- follows the simplest version of the system
- rune swapping is more rigid and less practical

This is the base variant for players who only want a straightforward spell conduit.

### 2. Leather Wand

- this is the first modular variant
- the leather grip represents better ergonomics and arcane maintenance
- rune swapping becomes a central operation of the Arcane Smithing Table

Design reading:

- common wand = more fixed tool
- leather wand = more adaptable tool

### 3. Leather Wand + Fragment of All Knowledge

- this is the rapid-swap variant
- the `Fragment of All Knowledge` removes the wand's total dependence on the table for rune swapping
- the table still remains the station where this variant is prepared

This is the version intended for field use, exploration, and quick response.
✓ This is not in the mod in its final form yet, but I plan to add it soon.

### 4. Advanced modular wand

This is the future high-capacity wand line.

Planned direction:

- it still remains rune-based
- it does not replace runes with grimoires
- it should allow expanded capacity and more advanced configuration

Planned rule for socketed grimoires:

- the advanced modular wand may receive up to `3` **Tier V Empty Grimoires**
- those grimoires do not enchant the wand by themselves
- they act as an internal capacity expansion for the wand
- as a result, the wand can support up to `3` equipped runes at once

Active rune selection:

- the wand still uses only `1` active rune at a time
- the player changes the active slot manually
- the exact selector input is still open, but the current direction is a fast active-slot selector during regular use

Practical reading:

- empty grimoires = capacity
- runes = actually equipped spells
- wand = conduit that chooses which active rune is used for the cast

✓ This variant is not in the mod in its final form yet, but I plan to add it soon.

## Cast Charge Visuals

The wand sprites also communicate charge buildup to the player during casting.

*Example: Diamond Wand cast states*

| Idle | A | B | C | D |
|:---:|:---:|:---:|:---:|:---:|
| <img src="imgs/wands/diamond_wand.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_a.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_b.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_c.png" width="32"> | <img src="imgs/wands/diamond_wand_cast_d.png" width="32"> |

- `A`: early charge
- `B`: growing charge
- `C`: high charge
- `D`: peak charge / release-ready

The same visual logic exists for the other wand materials, helping the player read when the cast is still charging.

## Cast Hold Limit

After reaching the final charge stage, the cast should not wait forever.

Planned behavior:

- the wand can be held briefly at maximum charge
- after that holding window, the spell should be forced to release or collapse
- this prevents infinite safe pre-charge before the cast
- `Heartstone` and other special return spells may use that final holding window as a valid trigger instead of collapsing

In practice, this means the player reads `D` as both "fully charged" and "release soon".
✓ This limit is not in the mod in its final form yet, but I plan to add it soon.

## Relationship with the Arcane Table

The Arcane Smithing Table is the main station for:

- inserting runes into wands
- removing runes from wands
- maintaining leather wands
- preparing the `Fragment of All Knowledge` variant

So:

- the common wand still works as a simpler conduit
- the leather wand depends on the table for maintenance
- the fragment variant is born at the table, then gains more autonomy
- the advanced modular wand uses the table to receive and organize its internal rune slots

## Simple Reading

| Tier | Philosophy |
|:---|:---|
| Flint | primitive magic |
| Copper | electric discovery |
| Iron | stable magic |
| Gold | refined channeling |
| Diamond | precision |
| Emerald | life |
| Netherite | absolute magic |

## Current Code Note

The current codebase does not yet enforce all of the tier behavior above. This page is the intended balancing target for the next implementation pass.
✓ The remaining parts of this direction are not in the mod in their final form yet, but I plan to add them soon.

## State Summary

- **Already recognizable in the mod:** wand materials, cast-state visuals, and rune binding
- **Still being consolidated as design:** final tier-based wear, leather wand behavior, fragment-based rapid swapping, and the advanced modular wand

## See Also

- [Crafting Recipes](Crafting-Recipes)
- [The Arcane Smithing Table](Arcane-Smithing-Table)
- [List of Spells](List-of-Spells)
