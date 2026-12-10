# Harty's Maze (01_GridWorld)

A reinforcement learning course for first-year university and high-school students. Build a maze (or use an example), then Harty, a fox, teaches on it in short chapters:

1. The game: states, actions, rewards and returns
2. Policy evaluation: every value starts at 0, and the class steps through the sweeps
3. Policy improvement: the best move in every square
4. Policy iteration: evaluate, improve, repeat, counting every sweep
5. Value iteration: the same best policy in far fewer sweeps (the Bellman optimality equation)
6. Extra: the discount
7. Learning from tries: no map; Monte Carlo, then TD learning
8. Q-learning: a score for every move, learned in the dark

Every chapter ends with a quick check and a recap. There is also a Lab (play against Harty on 4 levels with slippery ice and hidden spikes) and a "Words" glossary. Progress is saved in the browser; "Start over" on Home clears it.

The whole app is one file, `harty-maze-builder.html`. It needs no server and no internet: double-click it to open it.

## Booth mode (events and open days)

**Easiest (Mac):** double-click `Start Harty booth.command`. Chrome opens full screen in kiosk mode (no tabs, no address bar, no bookmarks) with booth mode on, and the screen stays awake while it is open. Its Terminal window closes by itself. Starting it again restarts the booth (the old window closes first, so windows never pile up). Press ⌘Q to leave. (The first time, macOS may ask before running it: right-click it, choose Open, then Open.)

**From the page itself:** press **Booth mode** at the bottom of Home, and use the browser's own full screen. To leave booth mode, open the page again without `?booth` (in kiosk mode, press ⌘Q first). Visitors get no button for it. Opening the page as `harty-maze-builder.html?booth` does the same, and `BOOTH_MODE = true` at the top of the script turns it on for good. The **Sound** switch at the top turns all sounds on or off.

In booth mode:

- nothing is saved, so every visitor starts fresh;
- after 90 seconds with no tap, click or key, a "Still there?" countdown starts, and after 10 more seconds the page goes back to Home as new (open dialogs close, the maze empties, the Lab goes back to level 1). It never interrupts while Harty is moving;
- Home is one clear start: a line that says what reinforcement learning is, then two big buttons with a time on each, **Play** (the Lab's hardest level, "The big maze", about 2 minutes) and **Learn how** (about 3 minutes: "Watch Harty learn", where Harty learns the big maze live in the dark: one try, 100 tries, then until his arrows reach the treasure, and last the words for it: agent, reward, value, policy), and one small link to all the chapters and the maze builder. The three are a ladder, each one deeper, none repeating another: Play = the game and a short story with no jargon; Learn how = watch him learn, in plain words; All chapters = the course with the maths (chapter 8 is Q-learning with the table). After a Lab level, "How Harty sees it" ends with "See him learn it", which opens "Watch Harty learn" on that same maze;
- the top bars show only Music, Sound and Home: How to play, Words, Credits, the Dark switch and Edit maze are hidden, and so is the Booth mode switch.

The times are `BOOTH_IDLE_SECONDS` and `BOOTH_COUNTDOWN_SECONDS` at the top of the script. Switch off notifications (Do Not Disturb) for the day.

## Run with Docker

```bash
docker compose up -d --build     # then open http://localhost:8080
docker compose down              # stop it
```

Without Compose:

```bash
docker build -t harty-maze .
docker run -d --name harty-maze -p 8080:8080 --restart unless-stopped harty-maze
```

The image is nginx serving the HTML file as `index.html`, running as a non-root user on port 8080. A health check answers at `/healthz`.

### Deploying on the university server

- Put a reverse proxy (or the server's existing gateway) in front of port 8080 for HTTPS and the final URL.
- To serve under a sub-path such as `/harty/`, proxy that path to the container and strip the prefix. The app uses no absolute URLs, so nothing else needs changing.
- To update after editing the HTML: `git pull && docker compose up -d --build`.

## Credits

Made by Khant Phyo Wai. Advisor: Irving Gomez.
