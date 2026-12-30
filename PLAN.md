# Plan: balance, new enemies, special upgrades

## After the playtest of 2026-12-31: small numbers, armor, slow scaling

This replaces what the rest of this file says about armor, damage steps and enemies that never get stronger.

- **Upgrades add instead of multiplying** for all damage, health, regen, thorns and attack speed. A step is a
  share of what your class started with, so the knight's damage goes 10, 12, 14 and so on. Multiplying upgrades
  were why the late game got easy.
- **Enemies gain the same every wave:** 5% health and 4% armor, counted from the wave their kind first comes
  in, and 2% damage, counted from wave 1. The king still gains 300 health per visit. The numbers are `TOUGHER`, `HARDER` and
  `FIERCER` in `enemies.blood`.
- **Armor takes its number off every hit**, for you and for them, but a quarter always gets through. You start with
  5 (knight), 2 (rogue), 1 (archer) or 0 (mage), and a card gives 1, 1.5 or 2.
- **Fire, poison and bleeding ignore armor.** So do a snail's puddles.
- **Beetles** come from wave 9: 12 health, 8 armor. Boars, snails, orcs and the king have some armor too.
- **Limits:** crits past 100% add instead of multiplying, cleave counts 10 enemies, combo and pierce power have
  lower limits, and one hit does at most 999.

What the bots say now: the middle bot of a build gets to wave 15 to 31, where nearly all of them used to reach 31.
From wave 25 on an average hit does 10 to 80, and the biggest of a run is usually 100 to 600. **Still open:** a build all in on
weapon damage can still outgrow the enemies after wave 31 (all but the mage). `TOUGHER` is the first number to try.

From the playtest of 2026-12-30. All nine phases are built. The text below is the plan as it was made;
where the game differs, the list below is right, and the section above goes before both. The numbers have only been tried by bots, so playtest them.

## What changed while building

- **Merged:** Conduit is part of Tearing Field. Rooted Fury and Rooted Life are one special, Deep Roots.
- **Bolder, to be worth a boss:** Heavy Draw also comes every 5th shot, because an archer hardly ever pauses.
  Hunter's Focus brings 15% crit chance, Shadowstep 15% dodge and 5 sure stabs, Patience 8% per hit and 75%
  crit damage. Bleed drains 8% per bite, Stand Ground gives 10 armor per stack, Panic has a 40% chance,
  Static Shock 30% for 0.6 s.
- **Parry** sends balls back instead of destroying them, and the knight swings at balls by himself.
- **Combustion** needs 3 stacks of poison, or poison would never get to build up.
- **No "excludes":** no two specials turned out to need it.
- **Boars and orcs** do half damage when merely touched; the full number is for the charge and the hammer.
- **Wave budget** is 16 + 10w + w²/2 (a slime costs 2), and kinds with a real attack get more common over time.

## What the bots say (phase 9)

`report.blood` plays 160 runs with simple bots. At the end of phase 9:

- No class and no power build runs away from the others. Fire, poison and lightning together do 20 to 37%
  of the damage in a build made for them.
- Weapon builds waste 43 to 49% of their damage on enemies that were nearly dead, power builds 22 to 29%. So
  bigger damage steps would add little, and the **normal weapon upgrades stay as they are**.
- Heart chance stays at 4%: waves now have fewer but tougher enemies than after phase 1.
- **Still open:** in most builds, more than half the bots reach wave 31, where the report stops.
  Whoever gets past wave 20 is rarely in danger. Bigger waves only made it longer, not harder. New bosses, or
  kinds that come after wave 16, are the likely answer.

## Why fire and poison exploded

| Cause | Where |
|---|---|
| Damage steps are +60%, against +15% for weapon damage | `STATS`, `BURN_DAMAGE`, `POISON_DAMAGE` |
| Bite speed compounds by +30% per step, up to a limit of 60 per second | `BURN_RATE`, `POISON_RATE` |
| Poison multiplies all that by its stacks (+3 per step, limit 10000) | `suffer` in `effects.blood` |
| Every bite can crit, and past 100% crits multiply again | `roll_crit` |
| Picking a power you already own improves **all** its stats by an epic step. For poison, one such pick is about 7.7x damage | `grant` in `effects.blood` |

Lightning has the same problem in another form: it crits on every jump, and JUMP POWER can pass 100%,
so damage grows exponentially over up to 60 jumps.

## Decisions

1. **The Slime King is the one exception to "no scaling"**: 300 health more per visit (300, 600, 900...),
   same damage and speed. That is less than before, when wave 20 meant about 3,060. Later, new bosses
   replace this.
2. **Specials come only from bosses.** Each one must feel important and be a significant choice. That
   is about 4 by wave 20, so a special has to change how you play, not just add a few percent.
3. **Every special choice has exactly 1 re-roll of its own**, separate from the normal re-rolls. Unused
   ones are not saved.

---

## Phase 1: Balance (done)

Measured in the WebAssembly build with 200 burning enemies and a heavy build: about 0.25 ms per tick and
0.7 ms per frame, of 16.7 ms available. No grid needed.

**Bite rate.** One curve shared by fire, poison and later bleed. The stat `x` starts at 0.4 and a step adds 0.1:

    bites per second = x          while x <= 1
                     = 2 - 1/x    above that: ever smaller gains, never reaches 2

| Picks | 0 | 2 | 4 | 6 | 10 | 20 |
|---|---|---|---|---|---|---|
| Common | 0.40 | 0.60 | 0.80 | 1.00 | 1.29 | 1.58 |
| Rare | 0.40 | 0.70 | 1.00 | 1.23 | 1.47 | 1.71 |
| Epic | 0.40 | 0.80 | 1.17 | 1.38 | 1.58 | 1.77 |

Cards and the stat list show the real rate, not `x`. `x` stops at 4 (1.75 per second).

**Other effect numbers**

| Stat | Now | New |
|---|---|---|
| Burn damage | 8, +60% | 10, +20% |
| Poison damage per stack | 3, +60% | 3, +20% |
| Max poison | 5, +3, limit 10000 | 5, +1, limit 25 |
| Poison per hit | 1, +0.5, limit 1000 | 1, +0.25, limit 5 |
| Burn time / poison time | 3 s / 2 s | 6 s / 5 s |
| Zap damage | 6, +35% | 6, +20% |
| Jump power | limit 200% | limit 100% |
| Zap jumps / bolts / repeats | limits 60 / 20 / 20 | limits 12 / 5 / 3 |

- Fire, poison and lightning no longer crit. That returns as a special in phase 5.
- Durations *must* grow: at one bite per 2.5 s, today's 2 s poison would wear off before it ever bit.
- The first bite comes after 0.5 s so effects feel responsive. The bite timer keeps running when an
  effect ends, so re-applying it can't give free early bites.
- Fire spreads on its own 0.5 s timer. Tied to the slower bites, spreading would nearly vanish.
- Bosses no longer offer powers you own. If you own all five, you get two normal picks instead.

Poison on one enemy at full stacks, with rare picks split evenly over damage, max stacks and speed, before
crits. The archer column is one arrow per shot, with the same number of picks split over damage and attack speed:

| Picks | Poison now | Poison new | Archer |
|---|---|---|---|
| 0 | 30/s | 6/s | 18/s |
| 12 | 7,950/s | 94/s | 163/s |
| 24 | 816,000/s | about 570/s | 1,485/s |

So a dedicated effect build adds roughly half a weapon build, on top of the weapon.

**Enemies stop scaling.** Remove `toughness`, `menace` and `haste`. The uses to change: `spawn`,
`move_enemies`, `hurt`, `bring_boss`, `land`, the rogue's first strike and the king's health bar.

**More enemies instead.** Wave size from `7 + 4w` (max 150) to about `8 + 5w` (max 300), and at most
200 alive instead of 90. Enemies push each other apart by comparing every pair, which is 5x the work
at 200, so measure first, and add a grid only if it shows.

**Hearts** last 35 s instead of 14, the king's 60 instead of 30. They already blink in the last 3 s;
make that 5.

**Tests:** the rate curve never passes 2; poison at base stats does bite; re-applying gives no extra
bites; a slime on wave 30 equals one on wave 1; a cap on effect damage for a fixed 24-pick build, so
this can't creep back. Rewrite the "jump power past 100%" test.

**Expect:** late waves will be too easy until phases 2 to 4, because 20-health slimes die in one hit.

## Phase 2: Enemy groundwork, swarm and charger (done)

- One `ENEMIES` table (health, damage, speed, radius, knockback, points, first wave, cost, group size)
  replaces the separate `match` functions in `Kind`.
- Waves get a **budget** and buy enemies by cost, so a wave can be 60 small things or 6 orcs. A new kind's
  first wave is mostly that kind plus slimes, so you can learn it.
- A shared **wind up, act, recover** state on `Enemy`, for charger, spitter, orc and ghost. Stun
  interrupts it; slow time slows it.
- New file `enemies.blood` for behaviour, as `game.blood` is already the largest simulation file.

## Phases 2 to 4: The enemies

Speeds compare to your walking speed of 78 (mage 74).

| Phase | Enemy | From wave | Health | Damage | Behaviour |
|---|---|---|---|---|---|
| 2 | **Mites** | 3 | 5 | 8 | Groups of 6 to 10 from one side, speed 68 |
| 2 | **Boar** | 6 | 45 | 30 | Stops, shakes 0.7 s and locks its direction, charges at 230 for about 160 units, then stands dazed 1 s. Trees and rocks stop it |
| 3 | **Spitter** | 8 | 25 | 15 | Keeps about 110 away, shoots a bright ball at speed 65 every 3 s |
| 3 | **Snail** | 11 | 40 | 15 | Leaves poison puddles that last 4 s |
| 4 | **Orc** | 13 | 220 | 45 | Slow, armored. Raises its hammer 0.9 s over a marked circle of radius 42, then slams |
| 4 | **Ghost** | 16 | 30 | 25 | Invisible until 70 away, fades in over 0.8 s, then lunges |

Rules that need care:

- **Enemy balls** use their own list, not your `shots`, and hit through `hurt`, so armor, dodge and shield work.
- **Puddles** do 4 damage every 0.5 s, reduced by armor. They skip `hurt`: otherwise a puddle would
  shove enemies away, use up a shield, and give you safe time worth farming.
- **Ghosts** can't be auto-aimed at while invisible, but area damage hits them. This needs a
  `can_target` beside `can_hit`. A faint shimmer keeps them fair, and enemies left behind still return.
- **Ground warnings** (orc, king, puddles) share one look, separate from fire on the ground.
- Limit spitters to about 8 alive, so the screen never fills with balls.

Each enemy needs pixel art, colors, a sound and a kill burst. There are 36 sounds; the bit mask
holds 64, so budget about one per enemy and special.

**Tests, per enemy:** the attack can be dodged by walking once the warning starts; it hurts if you stand
still; stun cancels it.

## Phase 5: The special upgrade system (done)

- A `SPECIALS` table: name, text, icon, class (or any), what it **needs**, what it **excludes**.
  `owned` becomes one flag per special.
- `Stat` gets a `needs` field, so stat cards appear only once their special is owned.
- After a boss the screen offers **3 random specials, pick 1**, with exactly **1 re-roll** per choice that
  shows three others where possible. Each special is unique. If possible one card is
  for your class, and at most one is a follow-up to something you own.
- First contents: the five existing powers, plus **Split Shot** (SPLIT starts at 2 when taken; its two stats
  leave the normal pool) and **Volatile** (effects can crit, at most once per hit).
- The stat list is nearly full already and would become unreadable. Show only stats that differ from
  the start plus those on the highlighted card, and add a row of icons for owned specials.

## Phases 6 to 8: The specials

"Mine" marks my suggestions; the rest are your ideas, some adjusted.

### Phase 6: Weapons (done)

| Class | Special | Effect |
|---|---|---|
| Archer | Split Shot | Done in phase 5 |
| Archer | Hunter's Focus | A crit gives +10% damage for 3 s, up to 5 times. Only damage: crits that raise crit chance feed themselves |
| Archer | Heavy Draw (mine) | The first arrow after 1 s without shooting does 3x damage and pierces everyone |
| Mage | Orbiting Orbs | 2 orbs circle you, explode on touch and return after 2 s. Stats: count, return time |
| Mage | Cluster | An explosion throws out 3 small orbs at 40% power. Stats: count, and generations up to **2**. Unlimited repeats grow as X^N and hit the limit of 150 shots at once |
| Mage | Singularity (mine) | Orbs hang still for 0.6 s at the end, pulling hard, before exploding |
| Rogue | Throwing Knife | Stabs become thrown knives: 3x range, 70% damage. Combo, first strike and effects still work. Stab width becomes knife pierce |
| Rogue | Bleed | 25% chance: 4% of max health per bite for 5 s, on the shared rate curve. A quarter as strong on bosses |
| Rogue | Shadowstep (mine) | A dodge makes your next 3 stabs certain crits |
| Knight | Blade Wave (mine) | Every 4th swing sends out a wave that hits at range |
| Knight | Parry (mine) | Swings destroy enemy balls and give 0.3 s of safety. Offered from wave 8 |
| Knight | Executioner (mine) | Enemies below 20% health die at once; bosses take double damage there instead |

Bleed suits the new enemies: weak against slimes, strong against orcs.

### Phase 7: Effects and survival (done)

| Special | Needs | Effect |
|---|---|---|
| Static Shock | Lightning | 20% chance to stun 0.4 s. Each enemy is then immune 2 s, or fast zaps would freeze everyone for good |
| Panic | Burn | 25% chance when catching fire to flee 1.5 s, carrying the fire into the crowd |
| Combustion (mine) | Burn and Poison | Igniting a poisoned enemy uses up its stacks in an explosion |
| Contagion (mine) | Poison | A poisoned enemy that dies passes half its stacks to those close by |
| Patience | | Each hit without a crit gives +4% crit chance until you crit. Not offered above 80% crit chance |
| Rebirth | | Once per run: return with half health, a shockwave and 3 s of safety. Never offered again |
| Glass Cannon (mine) | | +60% damage, 40% less max health |

### Phase 8: Force field and standing still (done)

| Special | Needs | Effect |
|---|---|---|
| **Force Field** | | Slows enemies **and their balls** by 30% within 55. Stats: radius, slow |
| Force Push | Field | Every 3 s it pushes enemies away and turns balls back. Stats: force, wait, **stun chance**. Your push and stun ideas merged; stun alone is thin for a whole special |
| Tearing | Field | Damages everyone inside once per second |
| Conduit | Tearing | Tearing can trigger fire, poison and lightning, at half chance |
| **Stand Ground** | | Every 0.5 s standing still gives a stack, up to 10, each +6 armor. Moving loses them over 1 s, not at once, so one dodge doesn't cost everything |
| Rooted Fury | Stand Ground | Stacks also give +4% damage and attack speed |
| Rooted Life | Stand Ground | Stacks also give regen |

Everything that hits goes through `land_hit` or `afflict`, so new sources get effects without extra code.
With only about 4 specials per run, chains must stay short. Before building phases 6 to 8, check each
special against that: merge weak ones (Conduit into Tearing, Rooted Fury and Rooted Life into one
choice) and make the numbers bolder where a card would not feel worth a whole boss.

Two rules prevent endless loops: effects never trigger effects, and explosions from
specials never trigger specials.

**Tests, per special:** it does what its text says; it is never offered without what it needs, or
twice. Extend the existing "any build survives long random play" test to random sets of specials.

## Phase 9: Tuning (done)

- A headless report: simple bots play each class with several builds and print wave reached and damage by
  source. It finds outliers; it does not replace playtesting.
- Now decide on normal weapon upgrades. With enemy health fixed, extra damage is wasted once everything
  dies in one hit, so area, pierce and speed may matter more than bigger damage steps.
- Re-check heart chance: 4% per kill gives more hearts simply because there are more enemies.
- Update `README.md`.

## Order

Phase 1 comes first and stands alone. Enemies come before specials because phase 1 makes late waves easy,
and because Parry, Force Field and Bleed only make sense with balls and orcs to use them on.
