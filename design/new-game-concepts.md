# A new Harty game that is not a maze: concepts

Khant Phyo Wai (01323050), CMKL University. Advisor: Irving Gomez. Draft for picking a direction, 2026-12-10.

## Why the maze game doesn't replay

- In the Lab you see the whole maze, so beating Harty is plain route-finding. Your planning brain wins without any
  learning, and once you know the route there's nothing left to find.
- The reinforcement learning (RL) only happens when you *watch* Harty learn. You never have to do it yourself.
- The course then repeats the same idea with maths.

So the new game has to put **you** where Harty is: no map, only rewards, and many tries. Then the grind of getting
better *is* the learning, and the game can show you afterwards that what you did has a name.

## Design rules taken from game-design research

1. **The fun part has to be the RL part** (intrinsic integration, Habgood & Ainsworth 2011). In their study, children
   learned more maths when the maths *was* the attack in the game, not a quiz between levels. So: no quizzes. The
   choice you agonise over must be an RL choice (try something new, or stick with what works?).
2. **Feel it first, name it after** ("a time for telling", Schwartz & Bransford 1998). Play first; the word
   ("exploring", "value", "discount") appears on the results screen, pointing at the moment you just lived through.
3. **Score the whole learning, not just the last try.** Total loot over all your tries, so every bad try costs you.
   That makes exploring expensive, for you and for Harty, which is the real trade-off (RL calls the missed loot
   "regret").
4. **A fair race.** You and Harty get the same number of tries in the same hidden world, and the same luck: the
   k-th time anyone opens the same thing, it gives the same result (like duplicate bridge). Then the gap between
   you is skill, not dice.
5. **MDA** (Hunicke, LeBlanc & Zubek 2004): pick the feeling first and work back to the rules. Target feelings:
   *challenge* (a rival who is hard to beat), *discovery* (working out hidden rules) and, at the booth,
   *fellowship* (a shared leaderboard).
6. **Self-Determination Theory** (Ryan, Rigby & Przybylski 2006): people keep playing when they feel
   *competence* (a visible skill curve, a rival ladder), *autonomy* (real choices, your own build) and
   *relatedness* (a rival with a personality, other players' scores).
7. **Three loops.** Core loop: one choice, a few seconds. Mastery loop: one run, 1-3 minutes, a win or a loss
   against Harty. Meta loop: rank up through a ladder of stronger Hartys, new seeds, daily runs.
8. **One choice per screen** (Hick's Law), few things to remember at once (Miller's Law), and layouts people already
   know from games they play (Jakob's Law).

Games that already teach through their mechanics, and what we borrow:

| Game | What it does | What we borrow |
|---|---|---|
| Opus Magnum, Human Resource Machine (Zachtronics, Tomorrow Corporation) | After you solve a puzzle you see how your cost / speed compares with everyone else's | "Solved it" is not the end; the histogram makes you grind for a better answer |
| Slay the Spire, Balatro, Luck be a Landlord | Roguelike runs; relics change the rules; Luck be a Landlord turns a slot machine into a strategy game | Short runs, relics, new seeds every run |
| Spelunky daily challenge | One seed for everyone per day, one attempt | A booth daily seed + leaderboard |
| Outer Wilds | Your knowledge is the only thing that carries over between loops | Your memory is your value table |
| Push-your-luck board games | "One more step, or bank what you have?" | The feel of risk over time = discount |
| Black & White (2001) | You raise a creature by rewarding and slapping it; it learns what you rewarded, not what you meant | Training Harty with rewards |
| MENACE (Michie, 1961) | A pile of matchboxes and beads that learns noughts and crosses by reward | RL can be shown with simple physical things |

## Four concepts

### 1. Loot Hunt (explore or exploit)

- **Core loop:** you have 30 hunts; each turn, pick one of 5 hunting grounds (Slime Meadow, Goblin Camp, Crystal
  Cave, Haunted Mill, Dragon Ridge) and see what drops. Each ground has a hidden drop rate that is re-rolled every
  run. Harty hunts the same grounds with the same 30 hunts beside you. Most loot wins.
- **You struggle against:** luck that lies to you. A lucky first drop makes a bad ground look great; an unlucky one
  makes you abandon the best ground forever. People over-trust early wins and streaks, while Harty just averages.
- **Why replayable:** a new set of drop rates every run, 1-2 minutes a run, and a ladder of four Hartys, each one a
  real algorithm: *Greedy Harty* (tries each ground once, then sticks with the best so far, and falls for early
  luck), *Curious Harty* (explores 1 hunt in 10 at random), *Bold Harty* (tries what he is least sure about,
  UCB), *Wise Harty* (Thompson sampling). Later twists: drop rates that drift (a "patch"), a ground with rare
  jackpots, tavern rumours (hints that may be wrong).
- **The grind teaches:** exploration vs exploitation, value = the average reward, why more tries make you surer,
  regret, and (with drifting rates) the learning rate. This is chapter 2 of Sutton & Barto, the first thing an RL
  course teaches, for the same reason. It is also the trap the booth Harty fell into on the big maze: exploring
  only 1 move in 10, he locked onto the first route he found.
- **Results screen:** "Your notebook" (your averages per ground) next to Harty's and the real rates.
- **Fit:** booth: very good (1-2 min, one choice per turn). Class: good start, but on its own it has no states and
  no delayed reward. Build: small.
- **Quick numbers** (simulation, 5 grounds, 30 hunts, chances 10-90 %): random clicking gets 14.9 loot, Greedy
  Harty 19.4, someone who knew the rates 23.0. So skill shows and there is room above Harty. Tuning matters: when
  the grounds are too alike, nobody can tell them apart in 30 hunts and it becomes pure luck (checked too).

### 2. The Deep Dive (delayed reward and discount)

- **Core loop:** go down a dungeon floor by floor. Each floor adds loot to your bag, but each floor also has a
  hidden chance of a cave-in that loses the whole bag. Climb out any time to bank it. 10 dives per run.
- **You struggle against:** your own greed under risks you don't know yet, which change from dungeon to dungeon.
- **Why replayable:** new risk curves every dungeon, relics (Lantern shows one floor's danger, Rope saves you
  once), a daily seed.
- **The grind teaches:** return (everything you collect), delayed reward (loot only counts once banked),
  discount (the chance of not making it to the next floor *is* a discount), the value of a state ("floor 3 is
  worth what floor 4 gives on average", the Bellman idea). Harty learns a "worth of each floor" bar from his
  dives and shows it.
- **Fit:** booth: very good (2 min). Class: good for value and discount. Build: small. Weak spot: one choice
  (go on or stop), so a lower skill ceiling.

### 3. Dungeon in the Dark (the whole of RL)

- **Core loop:** a dungeon of rooms on a branching map (pick a door at each fork, not a grid); rooms hold loot,
  traps, monsters and keys that only matter later. You can't see past the next doors. The dungeon stays the same
  for a season of 10 runs, then a new seed. Harty runs the same dungeon with Q-learning, same number of runs;
  total loot over all 10 runs wins.
- **You struggle against:** the dark, your memory, and credit assignment: was it the key from three rooms ago
  that won it?
- **Why replayable:** seeded dungeons, relic builds (Lantern = see your values, Map Scroll = a model to plan
  with, Curiosity Charm = an exploring bonus, Hourglass = patience/discount), a leaderboard.
- **The grind teaches:** states, actions, delayed reward, discount, value, policy, Q-learning, learning without a
  map (model-free) vs with one. Results show "the map in your head" next to Harty's table.
- **Fit:** booth: weak (5+ minutes, needs explaining). Class: the best. Build: big. Risk: it can turn into a
  memory test, and it is hard to balance so Harty is beatable but not easy.

### 4. Harty's Trainer (reward design puzzles)

- **Core loop:** each puzzle gives a small world and a goal ("get the egg to the nest without waking the dragon").
  You place reward runes (+ and -), set Harty's patience (discount) and curiosity (exploring), press Train and
  watch him learn. Score = tries he needed + runes you used, shown on a histogram against other players.
- **You struggle against:** Harty doing what you reward, not what you mean: he farms a +1 rune forever, or hides
  in a corner to dodge a -1 (reward hacking; OpenAI's 2016 boat-race agent circled for points instead of
  finishing).
- **Why replayable:** optimising for fewer tries and runes (Zachtronics style), many puzzles, later a puzzle maker.
- **The grind teaches:** reward design, discount, exploring rate, learning rate, reward hacking.
- **Fit:** booth: medium (3 min, more thinking). Class: great for discussion. Build: medium (reuses the Q-learning
  engine). Weak spot: you beat the puzzle, not Harty, and the worlds can drift back into grids.

## A series: Harty's Guild Trials

The four fit together as trials in an adventurers' guild (the fantasy / MMORPG theme), in the order an RL course
teaches them: **Loot Hunt** (explore or exploit) → **Deep Dive** (return, discount, value) → **Dungeon in the Dark**
(states, policy, Q-learning) → **Trainer** (rewards). You rank up F → S by beating Harty's ladder in each trial. Each
trial is short and stands alone, so the booth can offer just one, and the whole set is the course for class.

## Recommendation

**Build the Guild series, starting with Loot Hunt as the first playable.**

- It is the hardest to beat Harty *fairly*: there's no map to read, so only careful learning helps.
- The grind is the lesson. MMORPG players already "farm" spots with unknown drop rates; that is exactly the
  explore-or-exploit problem.
- It turns the booth Harty's bug (locked onto the first route) into the game: now *you* fall into the trap, and
  getting out of it is the skill.
- 1-2 minutes a run and one choice per turn suits the booth; the Harty ladder gives the grind.
- Small to build, so it can be played and tested soon; the Deep Dive then adds delayed reward as trial 2.
- Risk: alone it lacks states and delayed reward, which is why it is trial 1, not the whole game.

## KP's question: is it all really reinforcement learning?

Yes. In all four, someone (you or Harty) picks actions, gets rewards and learns from them without ever being told
the right answer. That is what makes it RL. None of them is supervised learning (learning from labelled
examples), unsupervised learning, or a neural network. But they cover different parts of RL:

| Trial | The RL problem | Harty's algorithm | What it does *not* have |
|---|---|---|---|
| Loot Hunt | A multi-armed bandit: RL with a single state | Greedy, epsilon-greedy, explore-then-commit, UCB | States, delayed reward |
| Deep Dive | A small Markov decision process (floor = state, dig / climb = action), an optimal-stopping problem | Monte Carlo (average of how dives ended), starting from a prior | Many actions |
| Dungeon in the Dark | A full MDP: state = room + key, delayed reward, credit assignment | Q-learning (model-free); you plan with a map in your head (model-based) | Large worlds |
| Harty's Trainer | You design the reward and set discount and exploring for a Q-learner | Q-learning | You don't learn by trial and error yourself; it teaches rewards and reward hacking |

Not covered by any of them: deep RL (neural networks instead of tables), policy-gradient methods, SARSA vs
Q-learning.

## Built so far (prototype, 2026-12-11): `harty-guild.html`

One plain HTML file, no libraries. A guild hall hub with the four trials. KP: "i would like loot hunt, but make some
smaller variety of the other ones too so i can try", so Loot Hunt is the main trial and the other three are small
try-outs.

Balance findings from simulation (scripts in the session scratchpad; numbers are averages):

- **Loot Hunt** (5 grounds, 30 hunts, drop rates 15/30/45/60/75 % shuffled, ±5 %): random clicking 13.5 coins,
  Greedy Harty 16.4, Curious 16.9, Careful 17.8, Bold (UCB) 18.1, knowing the rates 22.5. So the rival ladder gets
  harder step by step. Fancier strategies (Thompson sampling, a larger UCB bonus) did *worse* over only 30 hunts,
  so they are not in the ladder. "Same luck" (the k-th hunt at a ground gives everyone the same result) means a
  player who copies Harty's rule draws with him.
- **Deep Dive**: learning from 8 dives alone is far too slow. Learners starting from nothing banked 8-13 coins,
  while "always climb out at floor 3" banked 19 (best plan 19.9). So Harty starts with a guess from past dungeons
  and corrects it. This is itself an RL lesson (prior knowledge vs learning from scratch).
- **Dungeon in the Dark**: Q-learning averages 34 loot in 10 runs vs 99 for the best plan, and needs about 200-400
  runs to get within 10 % of it. A person who maps the dungeon wins. The results screen says why (model-based vs
  model-free) and shows Harty's plan after 310 runs. To make it a real contest, Harty would need a model (a map)
  or many more runs.
- **Harty's Trainer**: a Q-learner that never stumbles on the dragon's gold "solves" puzzle 2 by accident, so
  Harty trains 5 times and the puzzle counts as solved only if all 5 work. Puzzle 3 needs both high patience
  (discount) and enough curiosity (exploring).

## Second pass (2026-12-11): personalities, explanations, growth

KP: "sure grow. but we need different animations for harty's different personalities, and more explanation behind
how things work", then: "youre too scared to vary the art and make harty look different or funny or a little evil in
his own persnality".

- **Four Hartys that look and move differently.** Each rival's strategy is now a character, so you can read the
  algorithm from the way he moves (intrinsic integration again):
  - Greedy: a scheming tycoon in a top hat, with a monocle, a twitching moustache and a coin sack. He dashes
    straight to his favourite spot, and his eyes turn to coins when he scores. (Always exploit.)
  - Curious: a goofball in a propeller hat, with googly eyes. He rolls a 10-sided die every hunt, and a 1 sends
    him wandering. (Epsilon-greedy, ε = 0.1.)
  - Careful: a nervous bookkeeper with an eyeshade, thick glasses and sweat drops. He ticks a checklist, every
    ground twice. (Explore first, then commit.)
  - Bold: Harty's evil twin, darker, with horns, glowing red eyes and a cape. He lunges at grounds he barely knows.
    (UCB: optimism about what you know little about.)
- **His reasons, live but secret.** Harty's panel is a small stage where he acts out each decision and says why
  ("Rolled a 7, not a 1: back to my best spot"). It never says *where* he hunts: with "same luck", seeing his
  hunts would show you your own future draws.
- **How it works**: a few illustrated pages for every trial, opened from the top bar at any time. Plain words
  first, the RL words last. Loot Hunt has a try-it demo (hunt a 60 % ground 5 or 50 times: the averages scatter or
  gather) and the current rival's rule worked through on an example notebook. The other trials work through one
  update each (the Bellman worth of a floor, a Monte Carlo average, a Q-learning step, discounting as a table).
- **Watch how he played**: after a run, a replay of Harty's 30 hunts shows his notebook as it was when he chose,
  the real drop rates, and why, coloured by exploring or exploiting.
- **Growth**: a rank per run (S 95 %+ of the best possible, A 85 %, B 75 %, C 60 %, D below; the rivals usually
  get B or C), the best rank saved per rival, and "Today's hunt": the same grounds and luck for everyone that day,
  for comparing at a booth.
- **Dropped after simulation: changing seasons.** The drop rates re-shuffle once, at a secret hunt between 10 and
  20, and a rival who forgets old hunts should win. Over 20,000 runs at 30 hunts it doesn't: recency-weighted
  epsilon-greedy got 15.5-15.8 against Bold Harty's 16.5, and discounted UCB beat Bold by only 0.5 coins even when
  the best ground became the worst. Non-stationarity needs a longer game (60+ hunts) to show.

## Third pass (night of 2026-12-11): four full trials

KP asked to keep going through the night with the work split into parallel sessions, then merged carefully. Four
sessions each owned one part of `harty-guild.html` (the file header lists which blocks belong to which trial). They
were merged one at a time, with the whole test suite run after each merge.

- **Deep Dive** now has four rivals, each a real stopping rule. Every run is a new mine with a hidden danger level.
  Coins over 8 dives, from 8,000 simulated runs: Timid 16.9, Daredevil 22.3, Miner (Monte Carlo) 25.2, Professor
  (estimates the danger) 26.0; the best plan gets 28.5. A player who learns like the Professor wins 73 / 66 / 52 /
  46 % against the four. Harty dives after you, with the same luck, and says why at each floor.
- **Dungeon in the Dark** now has four rivals, so the top of the ladder is a real contest. Loot in 10 runs:
  Sneaky (Q-learning) 34, Old Hand (Q-learning after 30 practice runs) 62, Map-maker (model-based, plans from his
  map) 80, Spymaster (also copies your rooms) 84 head to head. Random doors get 16, the best plan 99. A good
  player wins about 95 / 62 / 44 / 29 %. This answers the earlier finding that a model-free Harty can't challenge
  a person in 10 runs: the map-making Hartys can.
- **Harty's Trainer** now has seven puzzles, each teaching one idea with a trap the simulations confirm (reward,
  negative reward, reward hacking, penalties, discount and exploring, low discount, the cost of exploring). It adds
  a trainee Harty with moods and "Watch him learn", a step-through of his values and arrows after 0 to 300 tries.
- **Sound and hub:** each screen has its own music loop with a Music switch, the four Loot Hunt rivals have
  voices, and the guild hall shows each trial's Hartys, trophies and a guild rank.

Then KP said "Add how harty plays explanations to other games too". Each trial now explains how Harty plays in two
ways: live, in his own words, as he plays (fairly, after your turn where his moves would reveal the luck), and on a
How it works page that sets out his rule as steps with one worked example. Deep Dive had both already. The
Dungeon got a "How <rival> decides" page for each rival. In the Trainer, Harty now says why he takes each step of
his walk, from his own scores. Near-ties are called out ("a hair ahead") so the numbers never contradict him.

## References

- Habgood, M. P. J., & Ainsworth, S. E. (2011). Motivating children to learn effectively: Exploring the value of
  intrinsic integration in educational games. *Journal of the Learning Sciences, 20*(2), 169-206.
- Hunicke, R., LeBlanc, M., & Zubek, R. (2004). MDA: A formal approach to game design and game research. AAAI
  Workshop on Challenges in Game AI.
- Ryan, R. M., Rigby, C. S., & Przybylski, A. (2006). The motivational pull of video games: A self-determination
  theory approach. *Motivation and Emotion, 30*, 347-363.
- Schwartz, D. L., & Bransford, J. D. (1998). A time for telling. *Cognition and Instruction, 16*(4), 475-522.
- Sutton, R. S., & Barto, A. G. (2018). *Reinforcement Learning: An Introduction* (2nd ed.). MIT Press.
  Ch. 2 (bandits), Ch. 5 (Monte Carlo, blackjack), Ch. 6 (TD, Q-learning).
- Michie, D. (1963). Experiments on the mechanization of game-learning. *The Computer Journal, 6*(3), 232-236.
- Clark, J., & Amodei, D. (2016). Faulty reward functions in the wild. OpenAI blog.
