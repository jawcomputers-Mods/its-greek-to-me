# It's Greek To Me

A Greek mythology expansion for **Balatro**, built for [Steamodded](https://github.com/Steamodded/smods).

**Author:** Prince_Tormar
**Mod ID:** `its_greek_to_me`
**Version:** 0.1.0

---

## What's in it

### 14 Olympian Jokers

| Joker | Rarity | Cost | Effect |
|---|---|---|---|
| **Zeus** | Rare | $8 | Shuffles all Jokers and gives X2 Mult |
| **Hera** | Uncommon | $6 | X3 Mult if the hand holds a King and a Queen. A Queen with a Jack but no King destroys this Joker |
| **Poseidon** | Common | $5 | Red cards give +3 Mult |
| **Demeter** | Uncommon | $6 | Raises one random played card's rank by 1 — $10 if it becomes an Ace |
| **Apollo** | Uncommon | $6 | X2 Chips |
| **Artemis** | Uncommon | $6 | Draws 2 extra cards when a hand is played — if either is a 2, destroy both and gain $5 |
| **Ares** | Uncommon | $7 | All cards held in hand gain +2 Chips and +1 Mult permanently |
| **Aphrodite** | Uncommon | $6 | Hearts give X2 Mult, all other suits +2 Mult |
| **Hephaestus** | Uncommon | $6 | Spades give X2 Mult, all other suits +2 Mult |
| **Hermes** | Uncommon | $6 | Diamonds give X2 Mult, all other suits +2 Mult |
| **Hades** | Uncommon | $6 | Clubs give X2 Mult, all other suits +2 Mult |
| **Dionysus** | Uncommon | $5 | Random Mult between −5 and 20. Roll a 0 and he says "I'm not that drunk!" |
| **Hestia** | Uncommon | $6 | A Pair gives every scoring card +2.5 Chips permanently |
| **Chaos** | Rare | $8 | Each hand rolls one of six effects: X10 Mult, X-2 Mult, discard a played card, +$20, −$20, or nothing |

### Planets

- **Gaia** — levels up **Full House** (+3 Mult and +35 Chips per level)
- **Ouranos** — levels up **Two Pair** (+2 Mult and +30 Chips per level). The base-game Uranus is untouched — Ouranos is an additional card of its own

### Card Enhancements

- **Holy** — doubles the Chip value of the cards either side of it when played
- **Undead** — X10 Mult when played and scored, then the card is destroyed

### Tarots

- **Charon** — enhances 1 selected card into an **Undead** card
- **Mount Olympus** — enhances 1 selected card into a **Holy** card

### The Gods Deck

Starts with 1 random It's Greek To Me Joker. Locked until you discover one of its Jokers.

---

## Install

1. Install [Steamodded](https://github.com/Steamodded/smods) if you haven't already.
2. Copy this whole folder into your Balatro `Mods` directory:
   - **Windows:** `%APPDATA%\Balatro\Mods\`
   - **macOS:** `~/Library/Application Support/Balatro/Mods/`
   - **Linux:** `~/.local/share/Balatro/Mods/`
3. Launch Balatro. The mod should appear in the Mods list and its cards in the collection.

**Requires:** Steamodded 26.829 or newer.

---

## Files

```
ItsGreekToMe.lua          the mod — all 21 cards
manifest.json             mod metadata
localization/en-us.lua    card names and descriptions
assets/1x/                71x95 card art
assets/2x/                142x190 card art
```

Art is drawn programmatically at 1x and doubled with nearest-neighbour scaling, so the pixel grid stays crisp at both sizes.
