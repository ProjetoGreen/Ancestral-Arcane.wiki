# Wands & Casting

This page describes the planned wand identity and balancing direction for the wiki. The crafting side is documented separately in [Crafting Recipes](Crafting-Recipes).
✓ Part of this behavior is not in the mod in its final form yet, but I plan to add it soon.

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

In practice, this means the player reads `D` as both "fully charged" and "release soon".
✓ This limit is not in the mod in its final form yet, but I plan to add it soon.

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

## See Also

- [Crafting Recipes](Crafting-Recipes)
- [The Arcane Smithing Table](Arcane-Smithing-Table)
- [List of Spells](List-of-Spells)
