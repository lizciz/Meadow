# Meadow

A small 2.5D survival game written in [Blood](https://github.com/anomalyco/blood) and compiled to WebAssembly.

**[Play it in your browser](https://lizciz.github.io/Meadow/)**, or
[download it](https://github.com/lizciz/Meadow/releases/latest/download/meadow.html) and open the file. That one file is
the whole game, and it runs offline. You need a keyboard.

| | |
|---|---|
| ![A mage dodging the orbs of the witch](screenshots/witch.png) | ![A mage fighting the shaman orc between pools of poison](screenshots/shaman-orc.png) |
| ![A knight swinging a sword as a golden orc comes closer](screenshots/golden-orc.png) | ![Choosing one of three special upgrades](screenshots/special-upgrades.png) |

**Made mostly by AI:** nearly all of the code, pixel art, sounds and text was written by Claude, Anthropic's AI model,
from a person's ideas, decisions and playtesting.

## Build it yourself

You need [Blood](https://github.com/anomalyco/blood) 0.0.26 and Clang 16 or later. The script is only tested on Linux.

```sh
./build.sh                 # writes dist/meadow.html; open it in a browser
blood check && blood lint && blood test
```

**Test mode:** add `?test` to the address of the page, as in `dist/meadow.html?test`, and every re-roll is free, also those
of a boss's reward. The first screen then says TEST after the version. Two more things can follow:

- `&wave=20` starts at wave 20. First you choose a special for every boss before it and an upgrade for every wave.
- `&special=singularity,cluster` starts with those specials and whatever they build on, if your class can have them.

Every push to `main` is tested, built and put online by `.github/workflows/release.yml`. The version is `VERSION` in
`game.blood`, and you see it on the first screen. A new version also becomes a release, and older ones stay available.

## Controls

| Key | What it does |
|---|---|
| WASD or arrow keys | Move. You attack by yourself when something gets close |
| Space | Your ability |
| Left/right and Space or Enter, or the mouse | Choose in menus |
| R | Re-roll the cards |
| T | Turn the highlighted upgrade around, so it lowers what it would raise, or the other way round |
| X | Skip a sacrifice, or go back to the classes |
| Enter | Start again after a game over |
| M | Sound off and on |

## How it plays

- **Start:** choose a class (knight, archer, mage or rogue), each with its own weapon and upgrades, and then an
  ability: dash, shockwave or slow time.
- **Upgrades:** clear a wave to choose one of four. Every third wave you may first worsen a stat to choose two.
  Any upgrade can be turned around, as some builds want less of a thing, such as slower orbs.
- **Enemies:** waves get harder through more enemies, new kinds and a little more strength each wave. They come in
  surges, mostly from one side, and a horn warns you. **Red on the ground means move.**
- **Themes:** most waves are about something, such as a stampede of boars or a swarm of mites, and each kind comes in
  squads. Now and then a wave has a bit of everyone.
- **Champions:** every 5 to 8 waves a golden giant joins in. Beating it gives you one of three epic upgrades on the spot.
- **Bosses:** one comes every fifth wave. The Slime King is always first; after him come a shaman orc, a rhino
  beetle, a giant bat, a maw plant and a witch in random order. Each has a moment when it is weak.
- **Special upgrades:** beating a boss lets you take one of three, and you may ask for three others once. There are
  31: fire, thrown knives, a force field, a second life and more. Some are only for your class, and some build on
  one you have.
- **Armor,** yours and theirs, takes its number off every hit, but a quarter always gets through. A gray number and a
  clink mean armor stopped most of it: hit harder, or use fire, poison or bleeding, which ignore armor.

## The code

How the game got this way, and what is still open, is in `PLAN.md`.

| File | What it holds |
|---|---|
| `stats.blood` | Every stat (start value, step, limits), tiers and their odds |
| `game.blood` | The simulation. `enemies.blood` says how waves get harder |
| `weapons.blood` | The four classes: where their stats start and how each attacks |
| `enemies.blood` | Every kind of enemy in one table, the themes of waves, and how each attacks |
| `specials.blood` | The special upgrades bosses give, and those that run on their own |
| `mirror.blood` | The copies a mage's Mirror Image leaves |
| `effects.blood` | Burn, poison, lightning and bleeding |
| `defense.blood` | Armor, healing, thorns, shield and heart rush |
| `abilities.blood` | Dash, shockwave and slow time |
| `boss.blood` | What all bosses share, and the Slime King |
| `bosses.blood` | The order of bosses, and the other five |
| `champions.blood` | Golden champions and their prize |
| `testing.blood` | Test mode |
| `menu.blood` | The special, sacrifice and upgrade screens |
| `sound.blood` | Every sound effect, synthesised in code by Blood's `audio.sfx` package |
| `sprites.blood` | Pixel art and font, as text |
| `boss_sprites.blood` | Pixel art of the bosses |
| `render.blood` | Software renderer into a 384x216 image. `render_bosses.blood` draws the bosses |
| `report.blood` | Bots that play many runs and print how far each build gets; how to run it is at its top |
| `wasm.blood` | The functions the page calls |
| `web/template.html` | Passes in keys, shows the pixels and plays the sounds |

It doesn't use Blood's own `ui` library: in v0.0.26 its Linux and browser hosts don't report key
releases, which held-key movement needs.

## License

[BSD Zero Clause](LICENSE.md): do whatever you want with it, no credit needed. Blood and its libraries, parts
of which end up in the built page, are under the MIT license.
