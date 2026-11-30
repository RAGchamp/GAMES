# RAG Champ Games

Games written with Claude Code, linked from the portal page `index.html`. Each game has a build plan and a
"how it works" explainer in `info/`.

| Game | Folder | Info pages |
|---|---|---|
| Game 1: Car Race | `GAME1-CAR-RACE/` | `info/CAR-RACE-PLAN.html`, `info/HOW-CAR-RACE-WORKS.html` |
| Game 2: Chintu | `GAME-2-Chintu/` | `info/CHINTU-GAME-PLAN.html`, `info/HOW-CHINTU-WORKS.html` |
| Game 3: Javelin | `GAME-3-Javelin/` | `info/JAVELIN-GAME-PLAN.html`, `info/HOW-JAVELIN-WORKS.html` |
| Game 4: Golf | `GAME-4-Golf/` | `info/GOLF-PLAN.html`, `info/HOW-GOLF-WORKS.html` |
| Game 5: Billiards | `GAME-5-Billiards/` | `info/BILLIARDS-GAME-PLAN.html`, `info/HOW-BILLIARDS-WORKS.html` |
| Game 6: Snooker | `GAME-6-Snooker/` | `info/SNOOKER-GAME-PLAN.html`, `info/HOW-SNOOKER-WORKS.html` |
| Game 7: Play with a Friend | `GAME-7-With-friend/` | `info/PLAY-WITH-A-FRIEND.html`, `info/HOW-PLAY-WITH-A-FRIEND-WORKS.html` |
| Game 8: Profit | `GAME-8-Profit/` | `info/PROFIT-GAME-PLAN.html`, `info/HOW-PROFIT-WORKS.html` (and the player's guide `GAME-8-Profit/HOW-TO-PLAY-PROFIT.html`) |
| Game 9: Lucky Plums (Spin) | `GAME-9-Spin/` | `info/SPIN-PLAN.html`, `info/HOW-SPIN-WORKS.html` |

**Game 9: Spin (`GAME-9-Spin/spin.html`, planned 29 Nov 2026).** A casino-style slot machine played with pretend
money: $100 start, choice of bets, net winnings (balance − $100) always shown at the top, WebAudio sounds. On load a
pink pop-up asks the player to confirm they are 18 or older; "No" shows "This game is only for players 18 and above"
and the machine never opens (the casino stays `inert` until "Yes"). The plan's decisions (section 11) were agreed 29 Nov 2026: 3 reels × 3 rows with up to 5 lines; coins $0.25,
$0.50, $1, $2, $5 on 1, 3 or 5 lines; about 96% payback; when the money runs out it's game over and Start again
resets to $100 (no refills); the age check asks on every visit and remembers nothing; a ⭐ wild (any symbol but 💎,
doubles the win) and no bonus feature; a casino hum, off by default.
**Phase 1 (the reel engine, 29 Nov 2026) is done.** `spin.html` has the usual split: a `sim` script
(`makeSpinSim()`, no DOM) and a `game-ui` script; no library. Money is whole cents. Each reel strip has 32 stops,
laid out from `COUNTS` by `buildStrip`; the stop is the middle row and `LINES` give the rows for 1, 3 or 5 lines.
`lineWin` has the rules, `evaluate` pays a spin, `play` keeps the balance (`canBet`, `maxCoin`, `isOver` below
$0.25). Stops come from `cryptoInt` (crypto.getRandomValues, no bias) and never depend on the bet; tests pass
`seeded(n)`. `exactLine` / `exactSpin` count the exact payback: 96.01% at any number of lines (every line has the
same odds). Tests are in `GAME-9-Spin/S9-PAD/tests/` (git-ignored): `node phase1.test.js ../../spin.html`; retune with
`node tune.js ../../spin.html [target]` and paste its counts into `COUNTS`. The plan's section 4 pay table quotes
the exact chances; update it if `PAYS` or `COUNTS` change.
**Phase 2 (the machine, 29 Nov 2026) is done** in `game-ui`: canvas reels (`drawSymbol` draws every symbol in code;
`makeSprites` keeps a sharp and a blurred copy at the cell size), `startReel` / `travelled` / `stepReel` (kick, speed
up, cruise, ease to the stop; the second half counts down to the stop so any spin length lands exactly; a second SPIN
press is STOP, `slam`), line markers (win lines were removed in Phase 3), coin / lines / Max bet, the pay table (`buildPays`, payback read
from `exactLine`), the game-over card and Start again. `S.play` runs and the game is saved when SPIN is pressed; the
win is shown when the reels stop. `fitBet` lowers a bet the balance can't cover. The header is an SVG emblem drawn in
`buildEmblem` (the owner's request: a sign with chasing bulbs, among a roulette wheel, cards,
dice, chips, coins and a 777 machine; bulbs and wheel speed up during a spin, `.emb.fast`). `window.SPIN_UI` gives
tests read-only peeks. Browser test: `node cdp.js phase2.js` (SPINS, W, H, DPR, MOBILE, NAME); screenshots go to
`S9-PAD/shots/`.
The sign first said SPIN in red on green; since 29 Nov 2026 (the owner's request) it says **Lucky Plums** in solid
dark purple (`#4a0a78`, no gradient or shine: the owner's later request; a 2.4 px stroke of the same purple makes the letters thicker) on a gold face (`gFace`); the text
is spread to fit with `textLength` and `lengthAdjust="spacing"` (squeezing the glyphs made the letters run together).
The browser tab title and the portal card say Lucky Plums too (the folder and file stay Spin).
**Phase 3 (sound and celebration, 29 Nov 2026) is done.** `SFX` makes every sound with WebAudio (no files; started by
the Yes tap): `clink`, `lever`, `tick` (one per symbol passing, at most every 35 ms), `thud`, `tease`, `note` (bells
on a timer while a win counts up, `startCount` / `finishCount`), `coins`, `fanfare`, `siren`, `wah`, and `hum` (the
casino room, off by default). Mute and hum are saved in `spin.save.v1` (`mute`, `hum`). `FX` is the coin shower on the
`#fx` canvas; the jackpot also flashes the cabinet (`.cab.jackpot`). `teaseFor` makes the third reel spin 1.6 s
longer when the first two could make a top win (presentation only; the result is fixed at SPIN). The lever (`#lever`,
hidden under 660 px) spins when clicked. Owner's changes (29 Nov 2026): reels spin faster and longer (`V` 40,
2.4 + 0.7 s per reel) and slow down over `DEC` 1.5 s (`easeOut`) before a small bounce; the win lines and boxes were
removed (winning symbols still pulse). Test: `node cdp.js phase3.js` (it injects a hook that counts sound nodes and
feeds chosen stops through `crypto.getRandomValues`). Headless Chrome draws only a few frames a second, so tests
must not depend on frame timing (and run the browser tests one at a time).
**Phase 4 (extras, 29 Nov 2026) is done.** Auto spin (`openAuto`, `autoStep`, `autoAfter`, `stopAuto`; 10/25/50
spins, stop on a big win, stop below a balance limit from `LIMITS`; locks the bet; waits for the count-up and for any
open card, `anyModal`). The sim's state also counts `hits`, `backs`, `bigs` (`S.BIG` = 20 x the bet) and `jackpots`
(older saves load with zeros). STATS (`showStats`) with the last 10 spins (`recent`, saved). The time check
(`showReality`) every 15 minutes of visible play (`?reality=N` seconds for tests), with this visit's results (`visit`).
`spinPress` refuses while any card is open. Test: `node cdp.js phase4.js`.
**Phase 5 (phones and polish, 29 Nov 2026) is built; the owner's phone test is still to come.** `fit()` (on start, Yes,
resize, orientation change and full screen changes) makes the machine fit the window down to the AUTO/STATS row
(`#extras`): the emblem shrinks first (`svg.style.maxWidth`), then the reels (`.reelbox` max width, never below 60% of
full size, 45% sideways), then the emblem to 70 px; on the shortest phones SPIN stays on screen and AUTO/STATS may need
a short scroll. `html.sideways` (set by `fit()`: sideways phones under 520 px high, and windows at least 1.5 times as
wide as tall and under 720 px high) is a two-column grid: reels left, emblem, message and controls right; the lever
shows only above 1140 px wide there. Mute and hum are round icon buttons in `#extras` (their words in a hidden `.sr`
span), and `#note` sits below them. Full screen (`#fsBtn`, top right) uses the real API on `document.documentElement`;
without it (iPhones) it pins `#casino` over the window (`#casino.fake-full`, z-index 30, below the cards at 50 and the
coin shower at 40; `html.fake-full-on` stops the page scrolling). Test: `W H DPR MOBILE FAKE NAME node cdp.js
phones5.js` (FAKE=1 removes the full screen API, as on an iPhone).
**Draggable lever (29 Nov 2026, the owner's request).** The lever can be grabbed and pulled down: pointer events on
`#lever` set the CSS variable `--pull` (0 up to 1 down, 172 px of knob travel) so the knob follows the mouse or finger,
with `SFX.ratchet` clicks; letting go at 60% or more spins (`spinPress(false, true)`: the lever is already down, so only
`SFX.spring`), less springs back with `SFX.clunk`. A plain click or Enter still spins. Test: `node cdp.js lever.js`.
**Disco lights (29 Nov 2026, the owner's request).** A ring of bulbs round the reels: `buildDisco` places them in the
`.reelbox` padding (about every 24 px, a multiple of 6, rebuilt by a ResizeObserver and at the end of `fit()`); each
cycles through six colours (`@keyframes disco`) a sixth of a cycle behind its neighbour, so the colours chase round,
and the box's outer glow changes colour (`glow`). `discoMode('fast')` while spinning, `'party'` after a win (1.6 s,
3 s for a big win, 5 s for the jackpot).
**Plums (29 Nov 2026, the owner's request, "just to make it funny").** Plums anywhere in the window make fart sounds
(`r.plums` from `evaluate`; one fart per plum, see below). Three real plums (no wilds) on a played line give
`PLUM_BONUS` (400) x the coin, once a spin, on top of the line win (`r.bonus`, `r.plumLine`, `st.plumBonuses`). This makes
the machine pay back 242.5% (`exactSpin(n).rtp`; `lineRtp` is the line wins alone, still 96.01%; the bonus comes 1 in
273 spins a line); the pay table reads the figures from `exactSpin`. Test: `node cdp.js plums.js`.
The fart sound is the owner's own recording, `GAME-9-Spin/Fartz.m4a`, and the plum bonus plays the owner's video
`GAME-9-Spin/plum-bonus-3s.mp4` (3 s, 1280 x 720, with its own sound); keep both next to `spin.html` (they are played
with `Audio` / `<video>` elements, so they work from file:// too). `startPlums(r)`: each plum on the reels gets 1 s of
the recording (`FART_SECS`, cut with a quick fade) at one of 7 pitches (`FART_VERSIONS`: playback rates .62 to 1.55 with pitch
correction off, picked at random by `pickVersion`, never the same twice in a row; the owner's request, 30 Nov 2026) while it wiggles (`wiggle`, drawn in `draw` with a 💨 puff), one
plum at a time, left to right and top to bottom. On a plum bonus, `popOut` first makes the character pop out of the
middle bonus plum (`#plumPop`, z-index 45, grown from the cell's rect with the Web Animations API; that plum is hidden
while it is out, `popCell`), play the video for 3 s and go back, on fixed timers (0.45 s + 3 s + 0.45 s), then the
three bonus plums wiggle in turn. A new spin stops it all (`stopPlums`), auto spin waits for it, mute silences the
farts and the video (the plums still wiggle). The made-up `SFX.fart` is only a fallback if the recording can't be
played. Browser tests run muted (`--mute-audio` in `cdp.js`), so they can't be heard; headless Chrome plays the video
slower than real time, which is why the game uses fixed timers rather than the video's end.

**Phase 6 (29 Nov 2026) is done:** the portal card, called **Lucky Plums** on the Games home page at the owner's request
(the folder, file and plan keep the name Spin), and `info/HOW-SPIN-WORKS.html` ("How Lucky Plums works"). Its demos copy
`COUNTS`, `PAYS`, `CHERRY2`, `CHERRY1`, `WILD_MULT`, `PLUM_BONUS`, `buildStrip` and `lineWin` from the `sim` script and
`drawSymbol` (with `rr`, `leaf`, `ball`) from `game-ui`; change them there too if those change, along with the quoted
figures (96.01%, 242.5%, 1 in 273) and the table of the 7 fart speeds (`FART_VERSIONS`). Test: `node cdp.js phase6.js`. All six phases are built; the owner's phone test
of Phase 5 is still to come.

**Full screen on iPhones (29 Nov 2026).** Safari on an iPhone has no full screen for pages (`fullscreenEnabled` is
false), so the games' Full screen button used to be hidden there. Now every game with the button (Car Race, Chintu,
Javelin, Golf, Billiards, Snooker, both friend pages) falls back to a stand-in: the class `fake-full` pins the game
(`.stage`, or Car Race's `.game-wrap`) over the whole window (`position:fixed`, z-index 2000, above the sticky top bar)
and `html.fake-full-on` stops the page scrolling. Chintu and Car Race, whose button sits outside the game, get an
"✕ Exit full screen" button inside it (`#fakeExit`; in Car Race only on menus, and leaving a race exits too). Where
the games enter full screen by themselves on phones, they do the same with the stand-in. The Phone Simulator's iPhones
(`ios: true` in `DEVICES`) have no full screen API, as on the real phone; its Android phones keep the API.

Javelin's tower physics is Matter.js 0.19.0 (MIT), pasted as one long line in the last `<script id="matter">` of
`javelin.html`; edit the `sim` and `game-ui` scripts above it, not that line. The `sim` script has no DOM code so
levels can be tested in Node. The demos in `HOW-JAVELIN-WORKS.html` copy the flight constants and formulas from the
`sim` script (release point, speeds, drag, wind, javelin types, material strengths); change them there too if those change.

Golf (`golf.html`) has the same split: a `sim` script (course data, clubs, ball flight, bounce and roll; no DOM, so
holes can be played in Node) and a `game-ui` script (side and top-down views, Willy, sound, menus). It uses no library.
The demos in `HOW-GOLF-WORKS.html` copy constants from its `sim` script (G, DRAG, the CLUBS table, the fairway and
green surfaces, CUP_R and the cup rule); change them there too if those change.

Billiards (`billiards.html`, English billiards with white, yellow and red balls) has the same split: a `sim` script
(table in real sizes but balls at twice real size (`SIZE = 2`) so they show on a phone, pockets at 1.6x (`POCKET`) so potting stays a little hard, pockets with jaws, sliding/rolling ball physics with exact hit times; no DOM) and a `game-ui`
script, plus an `eye3d` script that draws the Eye view in 3D with three.js r160 (MIT). three.js is pasted as one long
line of plain text in the last `<script type="text/plain" id="three-src">` of `billiards.html` and run only when the Eye
view is first opened; edit the scripts above it, not that line. If WebGL is missing the game falls back to the
hand-drawn Eye view in `game-ui`. The Top view uses no library. Build it phase by phase from its plan, whose decisions
(section 11) are agreed: computer opponent only, you play the white, 50 up by default, no pro
rules, Top view plus an Eye view (3D, three.js).

**Billiards players (23 Nov 2026).** The computer opponent (yellow) is now called **Marker** (he was Rusty; the
plan and the explainer's timeline keep the old name as history, and the save keeps `stats.rustyBest`). The first
screen asks you to choose your player from 10 cartoon portraits drawn in code (`AVATARS` in `game-ui`): Archie,
Kumar, Lee, Jordan, Marcos, Linda, Maya, Zen, Rene, Maria (names at most 6 letters). The choice is saved
(`save.avatar`), used as your name everywhere in the game, and can be changed from the title (Change player).

**Billiards Phase 5 dropped (23 Nov 2026).** Phase 5 was built (Archie and Rusty drawn from above at the table,
walking in and cueing, see-through over the cloth; a turning mark on the balls; a slow shot replay with ball paths;
applause for a big break) and then removed before it was committed: the owner tested it and found the players seen
from above confusing, as if they were walking on the table, so it was not practical. Do not add players at the
table again unless the owner asks. The portraits beside the table (Top view, in a game) stay. Phase 6 (the full
portal card and `info/HOW-BILLIARDS-WORKS.html`) is done. The explainer's demos copy constants and the referee from
the `sim` script of `billiards.html` (friction, bounce, cushion grip, VMAX, TIP_MAX, ball size, level wobbles); change
them there too if those change.

**Snooker (`GAME-6-Snooker/snooker.html`, started 24 Nov 2026).** Built phase by phase from its plan, whose
decisions (section 11) are agreed: a full 15-red frame by default (10 and 6 reds in the menu), one frame by default
(best of 3 and 5 in the menu), computer opponent Marker only, the first colour hit counts as the chosen colour, no
"foul and a miss" rule, Top view plus the 3D Eye view. It started as a copy of `billiards.html` and has the same split
(`sim` with no DOM, `eye3d`, `game-ui`, three.js as the last plain-text `three-src` line; edit the scripts above it).
Balls are 1.8x real size (`SIZE`; 2x does not fit the pack between the pink and the black; they were 1.6x until
the first phone test on 25 Nov 2026) and pockets 1.6x (`POCKET`, tuned so careful pots go in about as often as in
Billiards). Text drawn on the canvas has a smallest on-screen size (`TX`, set in `resize`), and on short screens the
drawn wooden frame is narrower (`FRAME`). Reds are `red1`..`red15` in the sim. The
pack is racked with a 0.1 mm gap (`RACK_GAP`) so the break-off is the same every time; `V_SEP` and `MAX_HITS` keep
clusters of touching balls from making thousands of tiny hits. Phases 1 (the Practice table) and 2 (the rules,
frames, foul choice, free ball, respotted black, and a stand-in Marker in `cpuChoose`, which Phase 4 replaces) are
done. Players in a match are `'you'` and `'cpu'`; `m.on` is `'red'`, `'colour'` or a colour's name. Both phases were
made by `GAME-6-Snooker/S-PAD/build/make-snooker.js` (it copies `billiards.html` and swaps in the parts in
`build/parts/`). Phase 3 (Snooker school: `DRILLS`, `drillBalls`, `drillCheck` in the sim, and a timed clearance;
"Numbers on balls") was edited into `snooker.html` directly, and so should everything after it. Node tests are in
`GAME-6-Snooker/S-PAD/tests/` (git-ignored): `node phase1.test.js ../../snooker.html`, and the same for phase2 and
phase3; `school.js` and `match.js` drive the page in headless Chrome (`node cdp.js school.js`). If a drill set-up is
changed, rerun phase3 (it checks every drill can still be made).
Phase 4 (Marker's shot search, `cpuPlanner` / `cpuPlannedShot` in the sim, levels in `LEVELS`) is done; the Phase 2
stand-in `cpuChoose` / `cpuShot` stays as a quick fallback and for the phase2 frame tests. Marker's planning calls
the same `simulate` and `applyShot` as the game, so any physics or rule change changes him too. `advance` reuses its
ball lists and skips still pairs for speed; keep results identical (`S-PAD/tests/same.js` compares against the
Phase 2 sim). `node phase4.test.js ../../snooker.html hard easy 6 6 1` plays level against level.
Phase 5 (sounds, pop-ups, phone layouts) is done. Decided 24 Nov 2026: on a phone held upright the table stays the
same way round, as in Billiards (it does not turn on its side). The portraits beside the table are left out when the
game area is under 600 px wide (`playersShown`), and on short screens (sideways phones) the game area uses nearly the
whole height. Browser checks: `S-PAD/tests/phase5.js` and `phones5.js` (run through `cdp.js` with W, H, DPR, MOBILE).
Tested on a real phone by the owner on 25 Nov 2026: the first try led to 1.8x balls and readable text; the second
was all good.
Phase 6 (the portal card and `info/HOW-SNOOKER-WORKS.html`) is done, so all six phases are built. The explainer's
demos copy numbers and rules from the `sim` script of `snooker.html` (the table and spots, `SIZE`, `R`, `RACK_GAP`,
`E_BALL`, `V_SEP`, `VALUE`, the referee's foul values, the aim wobbles in `LEVELS`); change them there too if those
change, along with its quoted test results.

**Game 7: Play with a friend (`GAME-7-With-friend/`, started 26 Nov 2026).** Online Billiards and Snooker against a
friend, built from the plan `info/PLAY-WITH-A-FRIEND.html`, whose decisions (section 10) are agreed: Firebase
(Realtime Database, Google sign-in, App Check) in the owner's own Google account on the free plan, hosted on GitHub
Pages (`https://ragchamp.github.io/GAMES/`), Billiards first. `billiards-friend.html` and `snooker-friend.html` are
copies of the originals. Their `sim` and `eye3d` scripts and the three.js line are copied in by
`F-PAD/build/make-friend.js`: make physics and rule fixes in the original game, then run `node make-friend.js`
(`--check` reports drift); never edit those three parts in the friend pages. Their `game-ui` belongs to them. All
talk with Firebase goes through `online.js` (shared by both pages; `?fake` swaps in a stand-in that passes moves
between tabs of one browser, `?as=NAME` fixes a tab's player, `?grace=N` shortens the 30 s grace time). The
database rules are in `F-PAD/build/database.rules.json` (paste into the Firebase console after changing them), and
setup steps are in `F-PAD/build/FIREBASE-SETUP.md`. `ping-test.html` is the Phase 1 test page (not linked).
Tests are in `F-PAD/tests/` (git-ignored): `node phase1.js` (headless Chrome, several tabs, `?fake`).
Phase 2 (Billiards with a friend) is done in `billiards-friend.html`'s `game-ui`. A game is a list of moves in the room,
applied in order by both pages (`netApply`): `toss` (creator: match number, who breaks, target), `shot` (striker:
white's place, aim, power, spin), `result` (striker: the whole match after `applyShot`; the striker's page has the
final say and the friend's page slides its balls to it), `concede`, `rematch` (both ask, the creator tosses again and
the other player breaks). A page skips the echo of its own shot and result (by id); after a reload the moves rebuild the
game without animations. The creator is `'white'`, the friend `'yellow'` (`NET.me`), so the sim is unchanged. Saves
go under `friend.save.v1` (shared with Snooker; `store()` keeps only its own fields). `node phase2.js` plays two pages
against each other (200 shots, a reload, give up, rematch, a full 50-up game; `SHOTS=20` for a short run).
Phase 3 (watching your friend) is done for Billiards: live aim (`netLiveStep`: the striker's aim, power, spin and
white in hand go to the room's `live` slot, at most 10 a second; the watcher eases towards them and draws the guide),
connection lights on the portraits, "seems to have dropped out" then, after the 30 s grace, the "lost the connection"
box (Keep waiting / End the match), no pause when a page is hidden in a game with a friend (it catches up; the page
asks for a screen wake lock), and three quick reactions (`react` moves, at most one per 1.5 s, shown only if sent after
the page joined). Tests: `phase3.js`, `gone.js`, `hide.js`.
**Phase 4 (Snooker with a friend) is shelved (27 Nov 2026).** The owner will take it up later; do not start it unless
asked. `snooker-friend.html` is still a plain copy of Snooker (not linked; keep it in step with `make-friend.js`).
When it is resumed, bring over the Billiards friend `game-ui` work (Phases 2 and 3) and add Snooker's `choice` move
(play on / play again after a foul), free ball, respotted black and frames. Phases 5 and 6 come after it.
The explainer `info/HOW-PLAY-WITH-A-FRIEND-WORKS.html` (27 Nov 2026, linked from the portal card as "How it works")
covers Billiards with a friend only. Its demos copy numbers from `online.js` and the friend `game-ui` (live aim every
100 ms, the watcher's easing `dt * 14`, GRACE 30 s, the 0.25 s slide, MAX_DATA, MAX_LIVE, the code letters); change
them there too if those change, and add Snooker to it when Phase 4 is done.

**Game 8: Profit (`GAME-8-Profit/`, planned 28 Nov 2026).** A retail business game against Willy (the Golf
character as a rival shopkeeper): $1,000,000 start, offers to Accept or Pass, set a selling price, cheapest-first
shoppers with sell-outs, highest ROI wins. Plan: `info/PROFIT-GAME-PLAN.html`, whose decisions (section 11) were
agreed 28 Nov 2026: 2 years (8 seasons, 3 offers each) by default (1 and 3 years in the menu), whole offers only,
always-sealed choices, furniture only for now but every category in one `CATEGORIES` table so other retail lines can
be added later, Clear or Keep leftovers, free tools, everything in JavaScript (no Flask), Golf's Willy as the
shopkeeper, the 10 Billiards portraits for the player, $15,000 overheads a season (replaced on 29 Nov 2026 by fixed and variable running costs, below) and no loans.
Phase 1 (the market engine and the Practice page)
is done (28 Nov 2026). Tests are in `GAME-8-Profit/P-PAD/tests/` (git-ignored): `node phase1.test.js ../../profit.html`,
and `node cdp.js practice.js` (headless Chrome; W, H, DPR, MOBILE, NAME for phone sizes). The plan's section 2
example quotes the engine's real results; rerun phase1 and update it if the purchase rule or demand numbers change.
Its tools are rebuilt in JavaScript from the owner's Sales Analytics app
(`C:\Daya\RAGchamp\MLFLOW-SRC-CD\SAMPLE-APP`: Profit Simulator, Dashboard, History, Compare, Raw Data, Retrain); the
purchase rule and data shapes come from its `data/generate_data.py` and `app/services/profit_simulator_service.py`.
`profit.html` has the usual split: a `sim` script (`makePSIM()`, no DOM) and a `game-ui` script; no library. Money is
whole cents. Every random thing has its own seeded stream (`stream(seed, ...keys)`), so the shoppers for an offer
never depend on what either store chose. The purchase rule is the app's `0.12 + 0.55 x discount + tier bonus` (cap
0.85) plus `KEEN` 0.30 for shoppers already looking, falling faster above retail (`ABOVE`); shoppers try the cheaper
store first (`sellOffer`). Categories live only in `CATEGORIES`, with each one's `theft` and `damage` rates per unit
per season; rare `EVENTS` (break-in, burst pipe) hit one store at a time (`lossesFor`, its own stream per store).
Added 28 Nov 2026 at the owner's request: capital counters for both stores on screen (passing still costs the
`OVERHEAD`), theft and damage, and the one-year rule: stock unsold `MAX_AGE` (4) seasons after it was bought is
forced out at `FORCED` (25%) of wholesale (`endOfSeason`; Clear pays `CLEAR`, 40%), so sitting on cash is sometimes
the right play.
**Skill, not luck (owner's aim, 28 Nov 2026):** a player who understands retail and reads the market should win most
of the time. So popularity is shown as a customer rating (`ratingOf` / `appealOf`), the economy is announced
(`worldAt(...).confidence`), fashion moves slowly (`FASHION.step`), and `LUCK` is only ±10%. The market has `HIST` (8)
seasons of history before the game (`marketHistory`, `seasonEffects`; game season s is world season s + HIST),
shown in the Analysis section. Restocking: each offer has a `lead` time; a store sets `restocks` and `reorderAt`,
pays for each lot when ordering, and gets takings as each sale is made (`sellOffer` runs day by day). `metrics` gives
sell-through, gross margin, money turns (the owner's turnover point: cost of goods sold / money in the lot),
inventory turnover, days of stock and GMROI. Every verdict is explained (`explain`) with "decision or luck?"
(`review`: `REPLAYS` replays of the same season). Keep these readable signals if the market is retuned: phase1
test 11 checks that a fundamentals player wins at least 80% of whole games against simple rivals.
**Phase 2 (the whole game, 28 Nov 2026) is done.** The game is one plain object driven by the sim: `newGame`,
`beginSeason` (world, 3 distinct offers, Willy's sealed `willyChoices`), `playSeason` (pays for lots, then runs every
market (the offers and each kept product) side by side with `makeMarket`, one shared wallet per store, and applies
the one-year rule), `settleSeason` (Clear / Keep, storage, overheads, going broke, the season's `log` record),
`finishGame` / `reportCard`. Phase 2's Willy was the Easy stand-in (`WILLY_EASY`); Phase 4 added the levels (`willyChoices` now calls `brainChoices`). Offers are
$20k–$300k (`INVEST`, raised in Phase 2 so the million is put to work). `game-ui` has the title (player choice:
the Billiards `AVATARS` and `drawFace`, copied), the game screens, Practice (`?practice`) and the shared Analysis.
Saves are under `profit.save.v1` (the game in progress, best ROI per length, games played and won). Tests:
`node phase2.test.js ../../profit.html` (1,000 random games balanced to the cent, save/reload, sealed Willy, rules),
`node cdp.js game.js` (a whole game through the screens, with a reload; W/H/DPR/MOBILE/NAME for phones), and the
Practice ones (`practice.js`, `capital.js`, `analysis.js`).
**Phase 3 (the analytics tools, 28 Nov 2026) is done.** In the sim: the forecaster `trainModel(seed, upto, own)`
(season effects from every sales report so far, the town's from `marketHistory` plus the game's own from
`ownRecords`; its spread `sd` comes from `backtest`, counting only seasons after every time of year has been seen),
`forecastParts`, and the Price Tester `priceTest` (200 trial seasons per price, common random numbers, your restock
settings, an optional rival price, Recommended, a 10–90% band, an "outside past prices" flag). `playSeason` keeps a
compact sales `mix` (store × tier × channel) and the season log keeps what the tools need. In `game-ui`: the Price
Tester card on each offer (`ptCache`, `modelNow`), and the Analysis tabs in `TABS` (Dashboard, Season calendar and
Sales ledger are game-only). Tests: `node phase3.test.js ../../profit.html` (GAMES=n; the tool player against fixed
markup, calibration, forecaster learning) and `node cdp.js tools.js`. Browser tests wait for screens with `waitFor`.
**Phase 4 (Willy's brain, 28 Nov 2026) is done.** `LEVELS` in the sim: easy "Steady Willy" (the Phase 2 stand-in,
unchanged), normal "Shopkeeper Willy" (`careful: true`: plays like a careful human with the Price Tester: guesses the
other store's price from `habitsOf`, tests five prices, buys at 5%+ expected return, keeps 15% back, clears
leftovers) and sharp "Tycoon Willy" (the full brain: weighs the other store stocking each offer or not, checks
restocking in strong markets, ranks offers by expected return within a budget, keeps cash back before Holiday,
keeps leftovers only if next season's forecast covers them, `keptPrice`). `brainChoices(g, k, level)` and
`brainLeftovers` work for either store, so levels can play each other in tests. `habitsOf` reads how often a store
buys and its price as a markup on wholesale or a share of retail, whichever it follows more consistently (Easy marks
up wholesale, so a share-of-retail guess was badly wrong), blended with a cautious prior (`prior`). Willy is sealed:
no player choices, no hidden truth (phase4 test 1). The level is `g.level` (title screen; `save.level`,
`save.byLevel`, best per `level-years`). Grades go by return a year (`perYear`). `marketHistory` and `trainModel` are
memoised (`remember`); `priceTest` reuses each trial's shoppers and losses across prices (`opts.shoppers` /
`opts.losses` in `makeMarket`). Tuned over 48-game samples (16 games misleads: the same settings gave 1/16 or 8/16):
a careful player wins about half against Normal (20/32 in the final test) and one in six to one in three against
Sharp (5/32 in tuning, 10/32 in the final test on fresh games: any Sharp active enough to beat Easy reads the careful bot well); Normal beats Easy; Sharp beats both. A passive
Willy loses to Easy (Easy earns well when nobody competes), so weaken levels by making them rougher, not more
cautious. Retune with `p4probe.js` (SEED, N, PAIRS, NORMAL / SHARP env overrides; run several in
parallel) if the market changes.
**Running costs (29 Nov 2026, the owner's request).** The $15,000 overheads became **fixed costs of $62,500 a season**
($250,000 a year: rent, utilities, upkeep, property tax, insurance, skeleton staff; `FIXED_COSTS` / `FIXED`, paid in
`settleSeason`; `OVERHEAD` is kept as another name for `FIXED`) plus **variable costs** chosen each season on a new
"Running the store" page between the offers and the reveal (`g.run[k] = { staff, ads, buy }`, paid as the season
starts; `runPlan` drops what a store can't pay for: upgrades, then ads, then staff). Extra staff (`STAFF`: each level
serves `cap` sales a day across all the store's markets via a shared `crew` in `makeMarket`, and cuts theft);
advertising (`ADS`, `adBoost`: extra shoppers from the store's own stream who look at that store first); upgrades
(`UPGRADES`: refit +4 points buy chance, security, warehouse, faster logistics; bought once, kept in `st.upgrades`,
not part of net worth). A listing's kit (`kitOf`, `kitFor`) carries these into `makeMarket`, `priceTest` (`opts.kit`)
and `review`. The market was made bigger to carry the costs (`APPEAL` 2.0–4.0, was 1.2–2.4). The player's tools are
`staffingCheck` (sales a day, turned away, lost sales and margin per staff level; `best`), `adValue` and
`upgradeValue` (from the store's own books); Willy uses the same tools (`brainRun`: Easy always extra staff; Normal
rules of thumb; Sharp the tools). Saves from before this change (`g.v` 1) are not resumed. Tuning probe: `p5probe.js`
(A, B, N, UP, ADS, STAFF, SUB env). Measured on 16-game samples: skeleton staff only cost about $150k over two years,
extra staff paid best, full staff was overkill; $10k of advertising paid, $25k+ didn't; each upgrade roughly breaks
even in a 2-year game and pays in a 3-year one. Final test (32 fresh games, phase4.test.js with both stores running their
stores via `brainRun` / the test's `careRun`): Normal beats Easy 31/32, Sharp beats Easy 32/32 and Normal 31/32; a
careful player beats Easy 31/32, Normal 14/32, Sharp 6/32. phase2's balance check includes staff, ads and upgrades;
`game.js` and `tools.js` click through the Running the store page (`#rStaff`).
**Profit and loss tab (29 Nov 2026, the owner's request).** Each season's log record has `rec.pl[k]` (`profitAndLoss`,
from the store's state at the season's start, `g.pending.start`), set out the two ways of `HOW-TO-PLAY-PROFIT.html`
sections 7 and 8 (the cash way and the accountant's way: gross margin, theft and damage, write-down of kept leftovers,
write-back of kept stock coming in, loss on clearing, storage, running costs); `sumPL` adds up any run of seasons. The
game-only Analysis tab "Profit and loss" (`plPane`) shows you and Willy side by side for seasons the player picks.
`node pl.test.js ../../profit.html` checks both ways equal the net worth change to the cent (every season and range);
`node cdp.js plshot.js` checks the tab (its Year 1 Holiday must match the guide's worked example, +$136,259).
**Phase 5 (look, sound and phones, 29 Nov 2026) is done; the owner tested it on a phone ("looks good").** In `game-ui`:
`streetScene` draws the street on a canvas while a season plays (game and Practice): the two shops with their
portraits (`drawFace`, Willy's SVG), each product in the window with a stock bar and SOLD OUT (a red cross in narrow
windows), shoppers walking in and out with parcels (one walker per `scale` units sold, at most about one per 8 px of
width; movement by time, not frames), 🚨 / 💧 for break-ins and burst pipes, takings, and season decorations. Willy
has faces (`willySvg`: happy, grin, worried, think) and lines (`willySays`) on the report and the final screen.
Sounds are made with WebAudio (`SFX`, `sfx(name, gap)`: till, door bell, envelope, sold out, alarm, fanfare, sad,
click), with a mute link saved as `save.mute`. Phones (under 700 px): the money strip is two stores side by side with
the season below, the Price Tester is a sheet that slides up (`#ptOpen`, `#ptSheet`; Use closes it) with fewer
columns, and short screens get a shorter street and a top bar that doesn't stick. The owner kept Phase 4 copies,
`profit-plain-ver.html` and `HOW-TO-PLAY-PROFIT-plain-ver.html`; don't edit or delete them. Browser check:
`node cdp.js phase5.js` (W, H, DPR, MOBILE, NAME; tried at 1280, 768x1024, 844x390, 390x844 and 360x740).
**Phase 6 (29 Nov 2026) is done, so all six phases are built:** the portal card (with a "How to play" button; the card
template in `index.html` shows one for any game with `guide`) and `info/HOW-PROFIT-WORKS.html`. Its demos copy `BUY`,
`TIERS` and `CLEAR` from the `sim` script, and its `FLIP` (the plan's dining-set example at each market size) and `ERR`
(the forecaster's typical error by season) are real engine results printed by `P-PAD/tests/explainer-data.js`; rerun
it and paste the new numbers if the purchase rule, the market or the forecaster change. It also quotes the level test
results; update them if Willy is retuned. The owner's `-plain-ver` copies were committed at the owner's request (29 Nov 2026); they are not linked.

## Abandoned: Geography game (22 Nov 2026)

A Geography game was started on 22 Nov 2026: a plan and a poster-style world map (`WORLD-MAP.html` with its
data and build tools). The owner decided it was too complicated and **abandoned geography-based games**.
Both were moved out of the live site into `ABANDONED-IDEAS/`, as an archive only:

- `ABANDONED-IDEAS/GEOGRAPHY-MAP-PLAN.html` (was `info/GEOGRAPHY-MAP-PLAN.html`)
- `ABANDONED-IDEAS/GAME-3-Geography.zip` (was the `GAME-3-Geography/` folder)

They were never linked from the portal. The plan's links (to `../index.html`, `../logo.svg` and the map)
no longer work from its new place, which is expected.

- Treat `ABANDONED-IDEAS/` as an archive: do not link it from the portal, unpack it, restore it or build on it.
- Do not recreate or refer to the Geography game.
- Do not suggest geography-based games unless the owner asks for one again.
- The name "Game 3" now belongs to Javelin.

## Abandoned: Cornhole game (27 Nov 2026)

A Cornhole game (Game 8, the American backyard bean-bag game against a computer player called Bob) was planned and
its Phase 1 (Practice) was built on 27 Nov 2026. The owner then **scrapped the project**. It was moved out of the live
site into `ABANDONED-IDEAS/`, as an archive only:

- `ABANDONED-IDEAS/Cornhole-plan.html` (was `info/Cornhole-plan.html`)
- `ABANDONED-IDEAS/GAME-8-Corn-Hole/cornhole.html` (was `GAME-8-Corn-Hole/cornhole.html`), with its
  git-ignored test folder `C-PAD/` (Node and headless-Chrome tests, screenshots)

They were never linked from the portal or committed. The plan's links (to `../index.html`, `../logo.svg`, the other
plans and the game) no longer work from its new place, which is expected.

- Do not recreate, restore or build on the Cornhole game, or refer to it, unless the owner asks.
- The renames made for it (Marker as Bob, Kumar as Hari) applied to Cornhole only; Billiards and Snooker keep Marker
  and Kumar.
- The name "Game 8" is free again.
