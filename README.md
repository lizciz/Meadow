# Meadow

A small 2.5D survival game written in [Blood](https://github.com/anomalyco/blood) and compiled to WebAssembly.

Move with WASD or the arrow keys. You attack by yourself when something gets close.
Before the first wave you choose a class (knight, archer, mage or rogue), each with its own weapon and
upgrades, and then what the space bar does: dash, shockwave or slow time.
Clear a wave to choose one of four upgrades. Every third wave you may first worsen a stat to choose two.
Every fifth wave the Slime King comes: get off the red circle before he lands. Beating him gives you
burn (spreads), poison (stacks), lightning (jumps), a shield or heart rush, each with its own upgrades.
Waves get harder through more enemies and tougher kinds; a single enemy never gets stronger, except the king.

What comes next is in `PLAN.md`.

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
| `game.blood` | The simulation. How waves get harder is under "How waves get harder" |
| `weapons.blood` | The four classes: where their stats start and how each attacks |
| `effects.blood` | Burn, poison and lightning |
| `defense.blood` | Armor, healing, thorns, shield and heart rush |
| `abilities.blood` | Dash, shockwave and slow time |
| `boss.blood` | The Slime King |
| `menu.blood` | The effect, sacrifice and upgrade screens |
| `sound.blood` | Every sound effect, synthesised in code by Blood's `audio.sfx` package |
| `sprites.blood` | Pixel art and font, as text |
| `render.blood` | Software renderer into a 384x216 image |
| `wasm.blood` | The functions the page calls |
| `web/template.html` | Passes in keys, shows the pixels and plays the sounds |

It doesn't use Blood's own `ui` library: in v0.0.26 its Linux and browser hosts don't report key
releases, which held-key movement needs.
