# For later: a tougher Shaman and Rhino Beetle

Noted 2027-01-02 from playtests, to be dealt with together; to be discussed, nothing is built.

## Shaman

She is too easy, surely for ranged classes and probably for melee
too. Her bottles are easy to dodge, and do very little damage.

Ideas from the playtest:

- **Frogs:** now and then a spitter (the frog that shoots at you) crawls out of her robe and jumps off to join the fight.
- **More dangerous poison:** it stays on you after you leave the puddle, and does damage over time.
- **A fit of temper:** now and then she gets frustrated and throws the whole cauldron, or a really big potion, for a much larger pool. Or she keeps
  the cauldron and uses it to throw all the poison at once, as a wide spray. Then she goes back to throwing bottles.

What the code says now:

- A bottle flies for 1.1 s and its pool has a radius of 34, so a mage (74 a second) walks out in under half a second.
- She throws about every 3.8 s, and for 2 s of that she stands still, stirring: free hits, above all for ranged classes.
- A pool does 4 damage every half second, a little more in later waves. It ignores armor. Snails leave the same kind of puddle.

More ideas:

- **Stirring means something:** the longer she stirs undisturbed, the bigger the next throw, and hits on her spill some of it. That rewards
  going in close.
- **Bottles that cut off your way:** two or three in a line or an arc around you, instead of one where you stand.
- **Poison that weakens:** while it is on you, you heal less or walk slower, so even a short step into it matters.

To decide:

- Does lingering poison also hold for snails? They are ordinary enemies and come in numbers.
- How many frogs may live at once? Spitters already have a limit of 8. Do they give points and hearts? A broodmother's mites don't.
- The big pool needs a clear warning and a way out, also for slow classes.

## Rhino Beetle

He is easily lured into a rock, and then into the same rock over and over.

Idea from the playtest: **whatever he slams into breaks and is gone,** so every rock works only once.

What the code says now:

- Only rocks stop him. He runs over trees, which stay standing.
- A rock pays off three times: he is stunned for 4.5 s instead of tired for 3.2 s, it ends his other charges in a row, and his armor is gone
  all that time.
- Scenery is never stored but computed from the seed, so the game needs a list of what is broken, and everything that draws or bumps into
  scenery has to look at it. A new run starts with a whole meadow.

To decide:

- Do the trees he runs over fall too? It would look right, and leave fewer things to hide behind.
- Does a boar that runs head first into a tree or rock break it as well, or only the boss?
- Is one rock after another still too easy? Then shorten the stun, or let him go on with his next charge after a rock.

# Mirror Image (version 0.9.2)

Made 2027-01-02, as the mage lost chaos orbs as a special of their own. Using any ability leaves a copy of you where you stood:

- **It casts your orbs** as often and as far as you do, for 20% of the damage. More orbs, singularity, cluster and echoes work on them too,
  but they bring **no burn, poison or lightning**.
- **Ordinary enemies go for it instead of you.** Bosses and champions don't. Nothing can hurt it, and it lasts 3 seconds.
- **The next one comes 10 seconds after the last is gone** at the earliest. Until then your ability works as always. A violet bar above the
  ability shows it. No card shortens this.
- **Cards:** Image Time (+0.2, 0.3 or 0.4 seconds) and Image Power (+5, 7.5 or 10%), always added and never multiplied.

Playtests made it weaker twice. At 4 seconds and 70% there was always a copy, for nearly double damage and no risk. At 3 seconds and 20% the
taunt was still too strong with the dash, and lightning from its orbs did full damage.

Of 80 bot runs that take it first, 38 reach wave 31 (39 before this change, 48 at first). The other mage specials get to 45 to 54. Bots don't
hide behind a copy as a player does, so playtests count for more here.

**If it is still too strong,** in this order: let it not attack at all; let it break after a number of hits; let enemies only go for it if it is
nearer than you.

Other ideas, for later: frost that freezes and shatters, a trail of runes that explode, and enemies that explode when an explosion kills them.

# Singularity (version 0.8.0)

Made 2027-01-02. Singularity and chaos orbs were one special in two halves, so now they are one. There are no chaos orbs any more, and no
specials that exclude each other.

- **Flight:** the normal orb, as fast and as far as always. It pulls a little on its way.
- **Where it hits, or at the end of its way, it lingers:** it goes slowly from enemy to enemy (40% of its speed, half of that inside
  someone), pulls them in and hurts everyone within its burst size. Lightning strikes from it.
- **After the orb delay** (2 s) it explodes like any orb, with cluster and echoes.
- **Ticks do a set amount:** 2 damage, once a second and right where it hits. They ignore armor and never crit, and your damage doesn't count. Each
  has a quarter of a hit's chance to set off burn, poison and lightning.
- **Cards:** Tick Damage (+1), Tick Rate (ticks are the square root of the stat, so twice as many take four times as much), Orb Delay (+20%),
  Orb Pull and Pull Size (+10%). 10 damage every half second takes about 13 average cards.

| 80 bot runs, first special | Mean wave | Runs reaching 31 |
|---|---|---|
| Singularity | 31.5 | 54 |
| Singularity, then cluster | 31.4 | 55 |
| Cluster | 30.8 | 51 |
| Free choice (version 0.7) | 30.4 | 47 |
| Orbiting orbs | 29.4 | 45 |

Runs stop at wave 41 here. A few waves are chance. Before this, singularity and chaos orbs together came to 34.4.

Tried earlier: a much stronger pull (135 px/s), which gave enemies no chance; and one slow orb cast 35% as often, which was no fun.

# Plan: tougher bosses, waves with a theme, four new enemies

Made 2027-01-01 from the third playtest. **All eight phases are built** (version 0.5.0), but only bots have played them. The phases below are
the plan as it was made; where the game differs, the next section is right. Older plans follow after this one.

## What changed while building

- **Siege** is led by brutes, with spitters behind them. Only 8 spitters may live at once, so a wave made of them would drag
  on. Kinds with such a limit also get at most three times that many per wave.
- **The king's first wave is always slimes.** With bats or mites beside him he ended 28 runs instead of 15.
- **Swarm** has armored mites and broodmothers beside the mites, and bats as small fry.
- **Squads** are measured in time, 2.5 to 4.5 seconds, as everyone comes faster in late waves.
- **Drifters** slowly lose their sideways speed. Without that they circled someone standing still forever.
- **Broodmother:** 320 health instead of 200, as an orc has more than 200 by then.
- **Rogue and knight hatch about equally many mites per broodmother at their starting numbers,** because a combo makes stabs about as
  strong as swings. The rogue gets them in a much shorter time. If that isn't enough of a difference, let big hits hatch fewer.

## What the bots say now

| 160 runs | Middle run ends at wave | Runs reaching 31 | Runs over by wave 10 |
|---|---|---|---|
| Before | 25 | 70 | 20 |
| Now | 29 | 69 | 28 |

- **Bosses** on waves 10, 15, 20, 25 and 30 live 66, 71, 66, 62 and 80 s. The share of damage they take on the side from
  wave 20 on fell from about 30% to about 20%. More health did part of that, themes the rest.
- **All targets are met:** orcs still end the most runs (19), then the king (17). None of the new enemies ended one. Bots dodge
  better than people do, so judge drifters and brambles by playing.
- **No theme stands out:** 2 to 7 runs end in each, apart from slime tide, which has the king's first wave.

## What was measured first

160 bot runs per row, in a scratch copy. Bots play worse than you, and a few runs more or less between rows is chance.

| Variant | Middle run ends at wave | Runs reaching 31 | Runs over by wave 10 |
|---|---|---|---|
| Today | 25 | 70 | 20 |
| Enemy health +12% a wave instead of +10% | 25 | 65 | 21 |
| The same, and 10% more health from the start | 23 | 61 | 18 |
| Bosses +50% health | 21 | 55 | 34 |
| **Phase 2 below:** +12% a wave, and a boss bonus that grows | 22 | 53 | 27 |

Seconds a boss lives, and the share of its damage it took while something else was closer to the bot:

| Boss wave | 5 | 10 | 15 | 20 | 25 | 30 |
|---|---|---|---|---|---|---|
| Today | 28 s, 26% | 58 s, 8% | 62 s, 18% | 63 s, 27% | 52 s, 32% | 47 s, 34% |
| Phase 2 | 31 s, 26% | 67 s, 6% | 78 s, 14% | 77 s, 23% | 76 s, 25% | 61 s, 32% |

- **You are right about collateral damage, and it gets worse:** from wave 20 on about a third of a boss's health goes
  that way, and late bosses die *faster* than those in the middle.
- **A flat bonus hits the wrong boss.** With +50%, the first king ends 25 runs instead of 15. So the bonus grows.
- **Waves really are a jumble:** from wave 17 on, about 10 kinds in each, and 88% of the time the next group is
  another kind than the last.

## Decisions

1. **Enemies grow faster, but don't start tougher.** Early waves stay as they are.
2. **Waves get a theme:** hand-made combinations, picked and filled at random.
3. **New enemies use sounds we have.** All 64 are taken. More would need a second number for the bits; only worth it
   if the reused ones sound wrong.
4. **What a broodmother hatches gives no points, hearts or re-rolls.** Otherwise a rogue could farm her forever.
5. **New kinds come at waves 7, 12, 18 and 21.** That leaves waves 14, 17, 19 and most later ones free for themes, and
   gives late waves something new.

---

## Phase 1: Effects start at the projectile

Today `call_lightning` always draws from the hero. It changes only what you see: the same enemies are hit for the same damage.

- `afflict_from(g, i, odds, x, y)` in `effects.blood` takes the starting point. `afflict` stays and means "from the hero",
  for sword, dagger and Tearing Field. `land_hit` in `weapons.blood` gets the point too.

  | Hit by | Lightning starts at |
  |---|---|
  | Arrow, split arrow, thrown knife, blade wave | Where it is now |
  | Orb, echo, cluster, orbiting orb | The middle of the explosion |
  | Chaos orb | The orb, also for its pulses |

- An arrow is already touching its enemy, so that first bolt would be about 10 pixels long. A small flash marks the spot
  instead, and the jumps are what you see.
- Burn, poison and bleeding already sit on the enemy, and arrows already push the way they fly. Nothing to change there.

**Tests:** the first bolt starts at the arrow, knife or explosion, but at the hero for a sword. The bot report comes out
exactly as before.

## Phase 2: Health

- `TOUGHER` 0.10 to **0.12**. Ten waves after it first came, an enemy has 10% more health than today, and after twenty 13%.
- `boss_health` is multiplied by **1 + 0.15 x visit**:

  | Boss wave | 5 | 10 | 15 | 20 | 25 | 30 |
  |---|---|---|---|---|---|---|
  | More than today | +15% | +30% | +45% | +60% | +75% | +90% |

- Armor and damage stay. If bosses still die too easily for you, 0.15 is the number to raise.

**Tests:** the fixed numbers in `game_tests.blood` change; a boss gains more on every visit.

## Phase 3: Waves with a theme

**Each wave picks a theme** from a table: a main kind (about half the budget), a second one (about 30%) and small fry for the rest.

| Theme | Main | Second | Small fry | Later also |
|---|---|---|---|---|
| Slime tide | Slime | Brute | Slime | |
| Night | Bat | Ghost | Bat | Drifter |
| Swarm | Mite | Bat | Mite | Armored mite, broodmother |
| Stampede | Boar | Brute | Mite | |
| Armory | Beetle | Orc | Slime | Armored mite |
| Swamp | Snail | Spitter | Slime | Bramble |
| Siege | Spitter | Brute | Slime | Bramble |
| Mixed | anyone, as today | | | |

- **Random:** which theme, how much of each, the order and the sides. Never one of the last two themes. Mixed comes
  about one time in six, so chaos becomes an event.
- A theme can come once its main kind has. If the second hasn't, its share goes to the main kind.
- **Groups stay together.** Enemies of one kind come in squads worth about 12 to 24 of the budget, one after the other from
  the same side. Then the next squad comes, often from elsewhere. Today every group picks its own side.
- **Surges** work as they do now, and so become mostly one kind: a stampede of boars, a cloud of bats.
- **A new kind's first wave** is still that kind and small fry, but only one or two kinds of small fry.
- Boss waves use themes as well. Budget, pace and length of a wave don't change.

In code: a `THEMES` table, `plan_wave` buys by share instead of by `pull`, and `Batch` gets a squad number that `spawn`
uses to keep the side. Mixed still uses `pull`.

**Tests:** the whole budget is spent; at most 4 kinds outside Mixed; neighbors are of the same kind at least 60% of the
time; no theme from the last two waves; the surge tests pass unchanged.

## Phases 4 to 7: The new enemies

Names and numbers are suggestions. You walk at 78 (mage 74, rogue 90).

| Phase | Enemy | From wave | Health | Armor | Damage | Speed | Cost | Group |
|---|---|---|---|---|---|---|---|---|
| 4 | **Armored mite** | 12 | 8 | 5 | 10 | 62 | 3 | 4 to 6 |
| 5 | **Drifter** | 7 | 22 | 0 | 20 | up to 170 | 4 | 1 to 3 |
| 6 | **Broodmother** | 18 | 200 | 0 | 25 | 14 | 16 | 1 |
| 7 | **Bramble** | 21 | 60 | 0, rooted 3 | 18 | 26 | 8 | 1 to 2 |

### Phase 4: Armored mite
The easiest, so it also shows that adding a kind works everywhere: table, name, colors, art, shadow, themes. A mite with a
steel-blue shell like the beetle's, slightly larger so you can tell them apart in a crowd.

### Phase 5: Drifter
- Hovers, and keeps its momentum. It turns at most 120 degrees a second and pushes itself forward, so it speeds up on a
  straight line, overshoots you and swings around in a wide curve.
- **Knockback becomes part of its momentum** instead of fading at once, so a hit sends it tumbling away.
- It bounces off trees and rocks. Stunned, it glides on without steering.
- Needs its own velocity on `Enemy`. Knockback is turned into it in `move_enemies`, so the six places that push don't change.
- **Care:** an archer's constant hits may keep it away for good. That is what its share of knockback is for.

**Tests:** it is faster after a second of straight flight; a step aside makes it miss; a hit moves it much further than a slime.

### Phase 6: Broodmother
- A huge mite that hatches 4 to 6 mites every 5 to 7 seconds, and **1 or 2 each time a weapon hits her**. Fire,
  poison and lightning don't count, so they are the quiet way to kill her.
- So it is the number of hits that matters, as you wanted: a rogue gets many, a knight few.
- **Limits:** one hatching from hits per 0.15 s, 30 of her mites alive at once, 3 broodmothers at once.
- Hatching is only noted during a hit and happens after all hits of that tick. Lightning keeps lists as long as the
  enemy list, which must not grow in the middle of it.

**Tests:** ten small hits hatch more than two big ones of the same total; burning hatches none; the limits hold; her mites never
drop anything; the wave ends once all are dead.

### Phase 7: Bramble
- **Walks** on its vines until it is within 170 and in view. Then it **takes root** in 0.8 s: no knockback, and some armor.
- **Lobs a spiky ball** every 2.6 s in a high arch, 1.2 s in the air, at a marked spot: by turns where you are and where you
  are heading. This is the shaman's bottle (`Lob`) with another cargo.
- **The ball stays 5 s** and hurts for 12 if you walk into it. That goes through armor, dodge and shield like any hit.
- **Further away than 230** for a second, it pulls up its roots and follows.
- A stun delays the next shot, and fear doesn't move it while it is rooted. At most 5 at once, so there is always somewhere to walk.

**Tests:** the ball can be walked away from once its spot is marked; it lies there for 5 s and then is gone; the bramble follows if
you leave, and doesn't flip back and forth at the limit.

**Champions:** drifter and bramble (three balls at once) may be champions. The other two not: one comes in crowds, the other is a giant already.

## Phase 8: Tuning

- Teach the bots each new danger as it is built, above all spiky balls and where a drifter is heading.
- Run the report after phases 3 and 7. Themes change how hard waves are, so the health numbers need another look.
- Targets: the middle run still ends at wave 20 or later; no theme or new enemy ends more runs than orcs do; bosses on wave 25
  live about as long as on wave 15.
- Update `README.md`.

## Order

1 and 2 are small, so play them first. Then 3, and play again, as it changes the feel of everything. After that one
enemy at a time, each added to its themes at once. Every finished step is its own commit, and `VERSION` goes up with
each version you put online: 0.3.1 after phase 2, 0.4.0 after phase 3, and then one minor step per release with new enemies.

## For later: melee against ranged

Not part of this plan; to be discussed. Ranged builds feel stronger than melee, and ideally both would be equally strong. Ideas so far:

- New enemies that are harder on those who keep their distance.
- More armor or another resistance for knight and rogue.
- Slower walking for archer and mage.

What the bots say after this plan: archers end at wave 19 on average, knights at 20, rogues at 25, mages at 26. Before it, it was
knights 18, mages 23, archers 24 and rogues 25. So bots don't show that ranged is stronger as such, but they also don't use
distance as well as a person does. Rogues with Throwing Knives count as ranged, though, so look at those apart.

---

# Earlier plan: harder waves, champions, new bosses, chaos orbs

Made 2026-12-31 from the second playtest. **All nine phases are built**, but only bots have played them. The phases
below are the plan as it was made; where the game differs, the next section is right. Older plans follow after that.

## What changed while building

- **Orcs** have the planned health and armor, but hit for 38 instead of 45 and cost 18 of a wave's budget instead
  of 14. With the thicker armor, the first wave of orcs (13) ended more bot runs than any other but the king's.
- **A new kind** takes at most 84 of a wave's budget, and comes with bats and mites besides slimes.
- **Rhino beetle:** its charge ends far behind you, so knights and rogues couldn't reach it in 1.5 s. It is now worn
  out for 3.2 s, or stunned for 4.5 s, and its health factor is about 0.7.
- **Plant and witch** are weak for 2.2 s and 2.8 s.
- **All 64 sounds are taken.** Another one needs a second number for the bits, or has to replace one.

## What the bots say now

480 runs with the final numbers. The middle run ends at wave 25, 200 reach wave 31 and 68 are over by wave 10.

| | Slime King | Witch | Shaman | Plant | Bat | Rhino |
|---|---|---|---|---|---|---|
| Runs that end on its wave, of those that meet it | 9% | 3% | 6% | 3% | 1% | 0% |

- **The target "no boss ends more than twice as many runs as another" is not met.** Bat and rhino hardly ever kill a
  bot. Bots react at once to a marked lane, and people don't, so they were not made harder. Judge by playing.
- **Boss fights are long:** about 50 s in the middle and 90 to 150 s for the slowest tenth. The king takes 27 s.
  If they drag, lower `hp` of that boss in `ENEMIES`.
- **Orcs still end the most runs** (69), then the king (46).
- **Classes:** on average knights end at wave 20, archers 21, rogues 24, mages 25. Knights had the hardest time all along.
- **Champions** are close to neutral: mean wave 22.3 with them, 21.4 without. A fight takes about 36 s.
- **Chaos orbs** given from the start: mean wave 27.6, against 25.7 to 26.4 for the other mage specials. With lightning too
  it is 29.3, against 27.9 for lightning alone. Strong, but no limit was needed. This was
  72 runs per special, before the last changes to orcs and bosses.

## What was measured first

Before anything was built:

160 bot runs per row, in a scratch copy. Bots play worse than you, so compare the rows, not the waves.

| Variant | Middle run ends at wave | Runs reaching 31 | Runs over by wave 10 |
|---|---|---|---|
| Today | 20 | 53 | 36 |
| Health +10% a wave, rest as today | 20 | 30 | 36 |
| Health, damage **and** armor +10% | 10 | 1 | 91 |
| Phase 1 below: health +10%, tougher orcs and beetles, bigger puddles, fewer hearts | 15 | 23 | 42 |

- **+10% on everything is a wall; on health alone it does what we want:** late runs get harder, early ones don't.
- **Hearts really do pile up:** 1 a wave at first, 4.6 around wave 12, 15 around wave 27. The cause is a fixed
  chance per kill times more and more kills.
- **Most runs that fail, fail on a boss wave** (65 of 107). So new bosses matter more for difficulty than any scaling number.

## Decisions, and where they differ from the ideas

1. **+10% is for health only.** Damage stays at +2% and armor at +4%.
2. **Beetles need health more than armor.** With 12 health and 8 armor, a hit of 20 still kills one at once, while
   a hit of 10 is already down to the quarter that always gets through, so more armor alone changes nothing for it.
3. **Hearts get rarer as waves grow**, instead of a lower chance for everyone. A lower chance would starve early
   waves, where there is only 1 a wave, and still flood late ones.
4. **Spawns come in surges, not as pure randomness.** Random gaps between single enemies even out and feel the
   same as today. Calm, then a flood from one side, is what you notice.
5. **Hostile poison becomes purple.** It now has exactly the color of *your* poison, so this fixes a real mix-up.
   Purple then means danger on the ground, so chaos orbs must not be purple.
6. **Chaos orbs exclude Cluster and Singularity**, which only work on explosions. This is the first "excludes".
7. **Lightning joins chaos orbs by itself**, without a third card. With about 4 specials in a run, a card that
   needs two others would hardly ever be seen.
8. **Every boss gets a moment of weakness.** Otherwise a hovering witch or fleeing bat is miserable for knights
   and rogues, and a heavily armored beetle for anyone with many small hits.
9. **Bosses can't be walked away from.** The meadow is endless, so slow ones need reach and the plant must follow.

---

## Phase 1: Numbers

- `TOUGHER` 0.05 to **0.10**.
- **Orc** armor 4 to **7**. **Beetle** health 12 to **24**, armor 8 to **10**.
- **Hearts and re-rolls:** the chance per kill is multiplied by `sqrt(60 / wave budget)`, at most 1. A heart heals
  **25** instead of 20. Hearts per wave:

  | Waves | 1-4 | 5-9 | 10-14 | 15-19 | 20-24 | 25-30 |
  |---|---|---|---|---|---|---|
  | Today | 1.1 | 2.1 | 4.6 | 6.9 | 10.6 | 15.3 |
  | New | 1.0 | 1.5 | 2.4 | 2.8 | 3.7 | 4.2 |

  Re-rolls go from up to 0.9 a wave to about 0.25.
- **HEART CHANCE** steps 1.5% to 1%, limit 100% to 12%.
- **Heart Rush** lives on hearts: RUSH TIME 8 to 12 s, so it isn't weakened by accident.

**Tests:** hearts expected per wave stay under a limit up to wave 40; a hit of 20 no longer kills a new beetle.

## Phase 2: Purple puddles and surges

**Puddles**
- Radius 10 to **16**, time 4 to **8 s**. They now join into a trail. That is about five times the poisoned ground
  per snail, so damage stays at 4 per half second and overlapping puddles still count once.
- Purple with bubbles that swell and pop, and a dark rim. The snail gets a purple shell and foot to match.
- `Puddle` gets its own radius and full time, for the shaman's pools. At the limit the oldest goes, instead of no new one coming.

**Surges**, from wave 3, not on boss waves
- The wave's enemies are split into random parts: calm at about half pace, surges at about three times the pace. 1 surge at
  first, up to 3 later. Same enemies in total, so it changes the rhythm and not the budget.
- A surge comes mostly from **one side**, so there is a way out, with a horn one second before.
- Never two surges in a row, and no surge as the very first thing in a wave.

**Tests:** every enemy still comes; the calm after a surge exists for any seed; a wave takes about as long as before.

## Phase 3: Groundwork for champions and bosses

No visible change. Existing tests and the bot report must come out the same.

- Size, full health, armor and damage move from `Kind` to each `Enemy`. Today full health is worked out from kind and wave.
- `is_boss()` replaces the checks for the king in 8 files: stun, fear, execution, bleeding, crowding, health bar and so on.
- `Boss` holds what all bosses share; each boss gets its own steps, health bar name and death.
- **Marked spots:** one list of "this circle is hit in x seconds", which drawing and bots both read. Used by bottles,
  the witch and the plant.
- `Ball` gets a kind, size, damage and speed. Parry and Force Push must keep working on all of them.
- **Sounds:** 53 of 64 are taken, so 11 are left for all of this. Reuse where possible.

## Phase 4: Champions

- **When:** 5 to 8 waves after the last one, at random; one wave later if that is a boss wave. The first between
  waves 4 and 7. That averages between 6 and 7, and avoids both three in a row and none for 15 waves.
- **Who:** a slime, bat, brute, boar, spitter, snail, orc or beetle that has already been in play. Not mites
  (a group) or ghosts (invisible).
- **What:** 1.7 times the size, gold with a glow, twice the health of its kind plus 30 per wave, 1.5 times the
  armor and damage, slightly slower. Its attack grows with it: a wider hammer, a longer charge, bigger puddles.
  It counts as half a boss: stuns are half as long, bleeding half as strong, no instant execution.
- It comes in the middle of the wave with its own sound and health bar.
- **Reward:** the game stops and you choose **1 of 3 epic upgrades** of normal stats, not specials. Normal re-rolls work.
- **Care:** a menu in the middle of a fight is new. Wait 0.4 s after the kill, ignore keys for 0.6 s so mashing space
  can't choose for you, and give 1 s of safety after. If you die in the same tick, you are dead.

An epic is worth 2 steps, so this adds very roughly a sixth to your growth. Phase 9 checks it against the +10% health.

**Tests:** never on a boss wave; never more than 9 waves apart; the wave goes on exactly where it stopped; also when the champion
was the last enemy.

## Phase 5: Boss order and the Shaman Orc

**Order.** Wave 5 is always the king: he teaches "leave the red circle". Then a random boss you haven't met this run;
once all are done, start over. Witch and bat only from wave 15. Health grows 300 per boss wave as now, times a factor per boss.
More visits also means more bottles, balls or charges.

**Shaman Orc** (health x1): slow, hurts on touch.
- Throws round purple bottles in a high arch at a marked spot, 1.1 s in the air. They leave a pool of radius 34 for **10 s**.
- 1 bottle at first, later 3: one at you, the others where you are heading.
- **Weak moment:** after a volley he stirs his next brew for 2 s and stands still.
- At most 6 pools, so there is always ground left.

First, because it needs only marked spots and puddles.

## Phase 6: The two that charge

Both ideas were charges, and boars charge too. So they are made opposites:

**Rhinoceros beetle** (health x0.8, very high armor), the one with the big horn. *One heavy charge you see coming.*
- Stomps on the spot, turning slowly, then locks for 0.7 s with a wide marked lane, and crosses the whole screen.
- About 45 wide. At walking speed you need about 0.4 s to get clear, so it is fair but not free.
- Runs over trees. **Rocks stop it**, which stuns it for 3 s. Trees can't do it too: nearly every charge would hit one.
- **Weak moment:** after a charge it is worn out for 1.5 s, or stunned, and its **armor is gone**. So timing beats raw
  damage, and small hits stay useful.

**Giant bat** (health x0.7, no armor). *Many quick ones, you keep moving.*
- Flies off to the edge of the screen: that is the warning. Then 2 to 5 charges in quick succession, roughly at you,
  each with a thin line shown 0.35 s before.
- Flies over everything. Every second charge drops a small bat.
- **Weak moment:** after the last charge it lands, dizzy, for 2.5 s near you. Without this, its flying away would only be waiting.

## Phase 7: The two that shoot

**Maw plant** (health x1.2)
- Rooted. Swells up for 1.2 s, then spews a ring of 10 to 18 balls, always with a gap wide enough to walk through.
- From its second visit also a fan of balls aimed at you.
- If you get too far away it sinks into the ground and comes up at a marked spot near you.
- **Weak moment:** it hangs limp for 2 s after spewing.

**Witch** (health x0.7), last because she needs the most art and rules.
- Hovers on her broom at a distance. 5 orbs circle her, then she points and they come one by one, so you can count them.
- Three kinds, told apart by color **and** shape:

  | Orb | What it does | How to avoid it |
  |---|---|---|
  | Red, big | Explodes on the marked spot where you stood | Walk away |
  | Blue, with a tail | Follows you a little for 3 s | Turn sharply |
  | Yellow, small | Straight and very fast, after a thin line for 0.4 s | Step aside |

- Her first visit uses two kinds, later all three.
- **Weak moment:** when all 5 are gone she sinks down, tired, for 2.5 s.

**Tests for every boss:** each attack can be dodged by walking once its warning starts; it hurts if you stand
still; every class can reach the boss in its weak moment; it follows if you run.

## Phase 8: Chaos orbs (mage special)

- Orbs no longer explode. They grow to twice the size, fly straight at about 40% speed, go through everyone, and last 3.5 s.
- Every 0.4 s an orb hits everyone close to it for **40%** of your damage. Armor counts as if it were one full hit, or
  the small pulses would do almost nothing to beetles.
- No knockback, or it would push enemies out of its own reach. Burn, poison and so on have 40% of their usual chance.
- **No stat may become useless:** BURST SIZE is the reach, EDGE POWER works as before, ECHO CHANCE makes a pulse hit twice,
  ORB PULL pulls, ORB SPEED makes it get further, ATTACK RANGE makes it last longer.
- **With Lightning**, every orb also strikes someone close by every 0.8 s. Its card says so once you own Lightning.
- Colors: white core with cyan and pink sparks.
- **Watch:** many orbs on one slow boss at once. If the bots show it running away, limit how many can hit the same enemy.

This phase depends on no other and can move up if you want it sooner.

## Phase 9: Tuning

- Teach the bots the new attacks as each phase is built, or the report says nothing about them.
- The report also prints which wave and which enemy ended a run, hearts per wave and champions killed.
- Targets: no boss ends more than twice as many runs as another; no class runs away. In today's numbers rogues do best and
  a weapon build is strongest.
- Update `README.md`.

## Order

1 and 2 are small and can be playtested at once. 3 must come before 4 to 7. Play after 4 and after every boss, before
building the next: a boss that isn't fun is cheaper to change alone. Each finished step is its own commit.

---

# Earlier plan: balance, new enemies, special upgrades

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
