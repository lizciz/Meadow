# Meadow

A small 2.5D survival game written in [Blood](https://github.com/anomalyco/blood) and compiled to WebAssembly.

Move with WASD or the arrow keys. You attack by yourself when something gets close.
Before the first wave you choose a class (knight, archer, mage or rogue), each with its own weapon and
upgrades, and then what the space bar does: dash, shockwave or slow time.
Clear a wave to choose one of four upgrades. Every third wave you may first worsen a stat to choose two.
Every fifth wave the Slime King comes: get off the red circle before he lands. Beating him lets you take one
of three special upgrades. There are 30: fire, thrown knives, a force field, a second life and more. Some are
only for your class, and some build on one you have. You may ask for three others once.
Waves get harder through more enemies and new kinds: mites, charging boars, spitters, armored beetles, snails
that leave puddles, orcs with hammers and ghosts. Red on the ground means move. Every enemy also gets a
little stronger each wave.
Armor, yours and theirs, takes its number off every hit, but a quarter always gets through. A gray number and a
clink mean armor stopped most of it: hit harder, or use fire, poison or bleeding, which ignore armor.

How it got this way, and what is still open, is in `PLAN.md`.

In menus: left/right and Space or Enter, or the mouse. R re-rolls the cards, X skips a sacrifice or goes back to
the classes.
Enter starts again after a game over. M turns sound off and on.

```sh
./build.sh                 # writes dist/meadow.html; open it in a browser
blood check && blood lint && blood test
```

| File | What it holds |
|---|---|
| `stats.blood` | Every stat (start value, step, limits), tiers and their odds |
| `game.blood` | The simulation. `enemies.blood` says how waves get harder |
| `weapons.blood` | The four classes: where their stats start and how each attacks |
| `enemies.blood` | Every kind of enemy in one table, what a wave is made of, and how each attacks |
| `specials.blood` | The special upgrades bosses give, and those that run on their own |
| `effects.blood` | Burn, poison, lightning and bleeding |
| `defense.blood` | Armor, healing, thorns, shield and heart rush |
| `abilities.blood` | Dash, shockwave and slow time |
| `boss.blood` | The Slime King |
| `menu.blood` | The special, sacrifice and upgrade screens |
| `sound.blood` | Every sound effect, synthesised in code by Blood's `audio.sfx` package |
| `sprites.blood` | Pixel art and font, as text |
| `render.blood` | Software renderer into a 384x216 image |
| `report.blood` | Bots that play many runs and print how far each build gets; how to run it is at its top |
| `wasm.blood` | The functions the page calls |
| `web/template.html` | Passes in keys, shows the pixels and plays the sounds |

It doesn't use Blood's own `ui` library: in v0.0.26 its Linux and browser hosts don't report key
releases, which held-key movement needs.
