# List of Spells

This page records the intended **design direction** for the mod's spells.
When the current code still lags behind that target, it is marked explicitly.

## Spell Structure

Before listing spells one by one, spell progression is divided like this:

- **Simple elemental spells:** available from `Tier I`
- **Complex spells:** available from `Tier II`
- **Composite spells:** available from `Tier III`
- **Summons:** available from `Tier III`
- **Return spells:** available from `Tier III` and require **full charge**

Planned general rules:

- Spells below their minimum tier **cannot** be inscribed into grimoires or runes.
- Return spells may target the caster if the cast completes by timeout.
- Higher spell tiers should change behavior, not only raise numbers.

✓ The current code does not enforce all of these final restrictions and progressions yet, but I plan to add them soon.

## 1. Simple Elemental Spells

### Fire
**Minimum tier:** `I`

- `I`: a simple fire strike with light burning
- `II`: stronger ignition with a better burn pulse
- `III`: heavier impact with more stable burning on target or block
- `IV`: strong ignition with more consistent residual fire
- `V`: refined fire burst with aggressive lingering burn

### Storm
**Minimum tier:** `I`

- `I`: one weak shock, comparable to a stone sword hit
- `II`: two shocks, comparable to an iron sword, with `X%` bonus damage chance based on the wand
- `III`: one stronger shock, comparable to an iron sword critical hit, with `2 * X%` bonus damage chance
- `IV`: if the sky is open, real lightning strikes the target; moderate residual shocks may remain
- `V`: `1 to 3` lightning strikes may land, and lingering weakness plus shock effects persist

### Frost
**Minimum tier:** `I`

- `I`: light frost impact with mild freezing
- `II`: longer freeze buildup and visible slowing
- `III`: stronger frost impact with reliable slow
- `IV`: heavy freezing and harsher movement control
- `V`: severe freezing with lingering slow and control effects

### Frost Walker
**Minimum tier:** `II`

- `II`: starts allowing short traversal over water
- `III`: larger and more stable freezing area
- `IV`: faster ice creation under the caster
- `V`: refined traversal with better consistency

✓ This is not in the mod in its final form yet, but I plan to add it soon.

## 2. Complex Spells

### Fire Friend
**Minimum tier:** `II`

- `II`: basic fire resistance
- `III`: better duration and steadier protection
- `IV`: strong fire and lava protection for longer
- `V`: long-lasting fire protection tuned for aggressive exploration

### Heal
**Minimum tier:** `II`

- `II`: short immediate healing
- `III`: medium healing with better channeling payoff
- `IV`: strong combat healing
- `V`: maximum healing among the basic life spells

### Mend
**Minimum tier:** `II`

- `II`: repairs a small amount on one damaged item
- `III`: moderate repair
- `IV`: strong repair for important gear
- `V`: heavy repair efficiency for expensive equipment

### Stabilize
**Minimum tier:** `II`

- `II`: short resistance
- `III`: longer resistance window
- `IV`: stronger mitigation
- `V`: maximum stability among the basic defensive spells

### Cleanse
**Minimum tier:** `II`

- `II`: removes simple negative effects
- `III`: more reliable cleansing in combat
- `IV`: strong purification for heavier status pressure
- `V`: fast full cleanse

### Breathe
**Minimum tier:** `II`

- `II`: short water breathing
- `III`: real underwater exploration duration
- `IV`: comfortable duration for combat or gathering
- `V`: long-lasting underwater traversal

### Fertilize
**Minimum tier:** `II`

- `II`: a simple growth pulse
- `III`: better growth efficiency
- `IV`: stable small-area fertilization
- `V`: advanced agricultural use with higher consistency

### Light
**Minimum tier:** `II`

- `II`: reinforced low-light vision
- `III`: stable duration
- `IV`: long-duration vision support
- `V`: refined exploration-grade version

### Ward
**Minimum tier:** `II`

- `II`: light absorption
- `III`: moderate shield
- `IV`: strong absorption for direct fights
- `V`: short but powerful barrier

### Silence
**Minimum tier:** `II`

- `II`: light weakening
- `III`: more noticeable penalty on the target
- `IV`: strong weakness with longer uptime
- `V`: lingering suppression effect for control play

## 3. Composite Spells

### Breaker
**Minimum tier:** `III`

- `III`: breaks common blocks directly
- `IV`: better reliability and working range
- `V`: becomes the main magical route for focused mining

### Stonebind
**Minimum tier:** `III`

- `III`: stabilizes lava into obsidian
- `IV`: safer and faster use in hostile terrain
- `V`: refined geological control with better field response

### Reach
**Minimum tier:** `III`

- `III`: short teleport to the looked-at point
- `IV`: safer and more stable range
- `V`: refined repositioning with better precision

## 4. Summons

### Summon Wolves
**Minimum tier:** `III`

- `III`: summons `3` wolves for `3 minutes`
- `IV`: summons `4` wolves for `4 minutes`
- `V`: summons `5` wolves for `5 minutes`

Planned cost:

- normally consumes `1` charge per wolf summoned
- if the player is holding **raw beef**, it only consumes `1` total charge regardless of tier

✓ This is not wired to the normal scroll and grimoire flow yet, but I plan to add it soon.

## 5. Return Spells

### Heartstone
**Minimum tier:** `III`
**Requires:** **full charge**

- `III`: returns the caster to a bound point
- `IV`: safer and more consistent return
- `V`: refined tactical return spell

Planned special rules:

- it may target the caster if the cast fully completes
- it only consumes `0.5` wear regardless of tier
- it is meant to function as arcane transport, so it breaks the normal cost pattern of other spells

✓ This is not wired to the normal scroll and grimoire flow yet, but I plan to add it soon.

## Current Code Status

Today the code is still simpler than this design target:

- it does not enforce every minimum tier by category
- several spells still behave more linearly
- `Heartstone` and `Wolves` exist internally, but are not exposed in their final form
- `Frost Walker` is still a placeholder
