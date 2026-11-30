# Decisions

Choices made where the specs were silent or where a tool forced a change. Format: **ID — decision.** Why. *(Spec section.)*
Specs: [SPEC.md](SPEC.md) (§), [SPEC-homepage.md](SPEC-homepage.md) (H§), [SPEC-pup-lagoon.md](SPEC-pup-lagoon.md) (L§).

## Open questions for the owner

- **Q-002 — Master copy of the specs.** SPEC.md, SPEC-homepage.md and SPEC-pup-lagoon.md are Markdown transcriptions
  of the owner's PDFs. *Current default:* the repo copies are the master; changes made to the original documents should
  be copied here.
- **Q-003 — ID lace colours (deferred by the owner, 2026-11-22).** The homepage ID maker offers 6 free lace colours
  (H§3.3), the Lagoon Ipon Shop sells 6 at ₱40 each (L§5), and the Lagoon player also has a backpack colour (L§8).
  *Current default until decided:* H1 builds the ID maker as written; the Ipon Shop lace item waits. Decide before L5.
- **Q-004 — Are all minigames endless?** The owner made Lagoon Merienda endless. *Current default:* every future
  minigame is endless too, and SPEC.md §3's Days/stars/unlock rules apply to none of them. The map shows each
  minigame's own progress summary (H-006).
- **Q-005 — Reference photos in the public repo.** *Current default:* the images in `docs/reference/` stay local only
  (gitignored), because the repo is public and their rights are unclear. If the owner took them or they have a licence
  that allows it, commit them.
- **Q-006 — What does the Payong do now?** It only made walking faster in the rain, and there is no walking since
  L-026. *Current default:* it stays in the Ipon Shop list unchanged until L5 gives it a new use (for example, rain no
  longer makes lines longer).

## Resolved

- **R-001 — Engine choice (2026-11-20).** Godot 4.7 was tried first and dropped. Its web runtime alone is ~9.7 MB
  compressed (measured from the official 4.7.2 web template). The whole Phaser build is ~358 KB gzipped (M0 build), so
  only Phaser meets §11's "first load under 5 MB / 4 s on PH 4G". The owner chose Phaser 4, as the spec says.
- **R-002 — Public repo + GitHub Pages (2026-11-20).** The owner made `uni-series` public; Pages source is GitHub
  Actions. Live at https://maryruth17.github.io/uni-series/ since the M0 merge.
- **R-003 — New owner specs (2026-11-20, confirmed 2026-11-22).** SPEC-homepage.md replaces the Title and Hub screens;
  SPEC-pup-lagoon.md ("Lagoon Merienda") replaces §4 "Merienda sa Lagoon" and milestones M2–M5. The cooking-game
  rules (Q-001, G-001 to G-013) no longer apply and were removed in the cleanup (still in git history).
- **R-004 — Lagoon Merienda is endless (owner, 2026-11-22).** "No day unlocking, it must be an endless type of cozy
  game. No days." The builder's rules for this are **L§0 OC-1 to OC-12**: endless vacants, no clock, stamps instead of
  stars, tiers by vacant count, per-vacant baon and events, and ipon as a balance plus a lifetime total. They also settle
  three review questions: event frequency is about 40% of vacants from tier 2 (OC-5); alkansya breaks count lifetime
  ipon while the Shop spends the balance (OC-7); and Sulit Master! compares against the cheapest way to complete the
  listahan (OC-3).
- **R-005 — Worked example 3 corrected to ₱30 (owner asked the builder to choose, 2026-11-22).** Gulaman ₱20 + pandesal
  ₱10 ticks all four lines and beats the PDF's ₱35. Changing the example keeps every menu price as written. Making ₱35
  correct instead would need pandesal at ₱16 or more, or gulaman losing a tag, which ripples into other examples and the
  feel of the prices. *(L§6, OC-9)*
- **R-006 — Claude makes the art and music (owner, 2026-11-22).** Method, so the outputs stay real files under the
  spec's keys and a human artist can replace any of them later:
  - **Pixel art** is authored as palette-indexed pixel grids in source files and baked to PNG plus atlas JSON by Node
    scripts that use only Node built-ins (`zlib` for PNG). The PNGs are committed under `public/assets/`.
  - **Music and SFX** are composed as note and pattern data and rendered to WAV by a Node synth script. ffmpeg then
    encodes each one to `.ogg` + `.m4a`. ffmpeg is a local tool on the owner's PC (9.0.1), not an npm dependency, and
    the encoded files are committed, so CI never needs it.
  - **Expectation:** chiptune-leaning lo-fi. Guitar and ukulele parts are approximated with plucked-string synthesis.
    The owner reviews at H4/L6. Credits say the art and music were made with Claude.
  - The `art` and `audio` npm scripts need a `package.json` change (shared file), so they're proposed in the PR that
    adds the first assets.

- **R-007 — The minigame is called "Lagoon Merienda" (owner, 2026-11-22).** Formerly "Lafang sa Lagoon". The owner
  first renamed the PDF to "Listahan sa Lagoon", then chose "Lagoon Merienda". The id `pup-lagoon`, the tagline and the i18n
  prefix `pupLagoon.` stay the same. It is a different game from the replaced cooking game "Merienda sa Lagoon". *(L§0 OC-13)*

## Setup and tooling (M0)

- **D-001 — Stack exactly as §7:** Phaser 4.2.1, Vite 8, Vitest 5, Playwright 1.65, ESLint 10 + typescript-eslint 8,
  Prettier 3, Node ≥ 24 (`engines`; local Node 26, CI `lts/*`). No other dependencies. *(§7)*
- **D-002 — TypeScript 6.0.x, not 7.x.** typescript-eslint 8.73 supports TypeScript `<6.1.0`; §7 says to fall back to 6.0
  if a tool breaks. Revisit when typescript-eslint supports 7. *(§7)*
- **D-003 — Scaffolded by hand, not with `npm create @phaserjs/game@latest`.** The creator asks interactive questions an
  agent cannot answer, and the official templates have shipped a `log.js` that sends anonymous usage pings when you run
  dev/build. The hand-made setup matches the template's Vite + TypeScript shape, reshaped to the §8 folders. *(§10 M0)*
- **D-004 — ESLint enforces spec rules:** no `setTimeout`/`setInterval` in `src/` (§8); no Phaser import and no
  `Math.random` in `src/minigames/*/logic/` and `src/core/Random.ts` (§1, §8); `no-explicit-any` is an error, so an
  `any` needs an `eslint-disable-next-line ... -- reason` comment (§1). No `eslint-config-prettier` needed: the
  recommended configs contain no formatting rules. *(§1, §8)*
- **D-005 — `vitest.config.ts` is separate** (Node environment, `tests/unit/**/*.test.ts`), so `vite.config.ts` stays
  as the spec shows. Config files are left out of `tsconfig.json` so `tsc` doesn't need `@types/node`. *(§8)*
- **D-006 — Workflow split into two jobs.** `build` runs on every push and PR (lint, test, build, size summary); `deploy`
  runs only for `main`. PRs from Orca worktrees get CI without deploying. `configure-pages` is dropped (Vite doesn't use
  its outputs). Action versions checked 2026-11-20: checkout v7, setup-node v7, upload-pages-artifact v5, deploy-pages v5. *(§12)*
- **D-007 — Build version comes from `package.json`** through Vite `define` (`__APP_VERSION__`). The release routine
  bumps `package.json`; the Landing footer shows it. *(§12, H§3.2)*
- **D-008 — Prettier:** single quotes, print width 100. Markdown is excluded so the owner's documents keep their formatting. *(§8)*
- **D-009 — `Random` uses mulberry32** (fast, 32-bit seed). `pick([])` throws instead of returning `undefined`. *(§8)*
- **D-010 — M0 hello screen uses the browser monospace font and literal text.** Placeholder only; M1/H1 replace it with
  Boot → Preloader → Landing, Pixelify Sans and i18n. *(§6, §9)*
- **D-011 — AI workflow runs in Orca.** `AGENTS.md` is the shared brief (Codex reads it), `CLAUDE.md` imports it for
  Claude Code. Parallel agents follow AGENTS.md "Working in parallel". *(§1, §14)*
- **D-012 — Phaser 4 reference for agents is `node_modules/phaser/skills/`** (ships with the package: v3→v4 migration,
  scenes, input, tweens, loading, scale, and more). *(§7)*
- **D-013 — Playwright runs Chromium, Firefox and WebKit against `vite preview`.** Only Chromium is installed locally so
  far (`npx playwright install` adds the others). E2E joins CI in M7, as §10 says. *(§11)*

## Shell, homepage and Lagoon (M1, H1–H5, L1–L7)

- **D-014 — Placeholder textures in Phaser 4.** `TextureManager.generate` was removed in v4. Placeholders are drawn with
  Graphics/Rectangle + Text objects, or rendered into a texture under the final asset key, so art swaps in by key. *(§6)*
- **D-015 — Asset keys come from H§8 and L§11.** Extra keys the specs don't list: `icon_peso`, `sticker_<campus>`, and
  for the Lagoon stamps `ui_stamp_kumpleto`, `ui_stamp_busog` and `ui_stamp_sulit` (OC-3). Shared UI kit: `panel`,
  `button`, `daycard_bg` (L§11). *(H§8, L§11)*
- **D-016 — Save stays at version 1, with every section from the start.** No player has a save yet, so instead of the
  v1→v2 migration H§7 asks for, version 1 includes `settings`, `profile`, `home`, `stickers` and `minigames['pup-lagoon']`
  with the OC-11 lagoon fields. `migrate()` and its tests start with the first real change after release. *(§9, H§7, L§0)*
- **H-001 — Touch targets re-spaced.** Landing top-right icons (x 548/580/612) are 32 px apart, and the map's Home, toggle
  and ID chip overlap. Both get 44 px hit areas laid out left to right in H5; greybox steps use the spec positions. *(H§3.2, H§4.6)*
- **H-002 — Name field uses an HTML `<input>`.** Phaser text can't open a phone keyboard. The ID maker places a DOM
  input over the canvas (Phaser DOM elements need `dom.createContainer: true` in the game config, a shared file) with
  a 12-character limit and validation in `IdCard.ts`. *(H§3.3)*
- **H-003 — Night music filter uses Web Audio.** A `BiquadFilterNode` low-pass on Phaser's WebAudio context, with no
  dependency. With HTML5 audio fallback, night plays unfiltered. *(H§6)*
- **H-004 — Signboard lettering is pixel art, not a second web font.** Route boards, stop signs and price signs use a
  condensed all-caps bitmap font drawn with the rest of the art (R-006). *(H§2)*
- **H-005 — ₱ glyph.** M1 checks whether Pixelify Sans has "₱". If not, `t()` text uses a tiny `icon_peso` image or a
  bitmap glyph for prices. *(§6)*
- **H-006 — Each minigame supplies its own progress summary** for the map pin, campus card, list view and return toast
  (for PUP: ipon total, vacants played, sticker, "+₱25 sa alkansya!"). The map never reads stars. *(H§4, L§0 OC-12)*

### L1 — Lagoon logic (builder, 2026-11-22)

- **L-001 — `npm run sim` runs through Vite's `runnerImport`.** `scripts/sim.mjs` loads `scripts/sim.ts` with the
  game's own TypeScript and import style, so no new dependency (no tsx or ts-node). *(L§14)*
- **L-002 — Rhythm numbers.** Slot = `['umaga','tanghali','hapon'][n % 3]`, so vacant 1 is tanghali. Normal baon ₱60 /
  ₱70 / ₱80 weighted 1 : 2 : 1. A special or event that would repeat the previous vacant's is dropped, not re-rolled.
  Paydays alternate Kinsenas, Katapusan. Measured over 40,000 vacants: events on 29% of tier-2 vacants (no hot days
  yet) and 37–40% from tier 3. *(OC-4, OC-5)*
- **L-003 — Friend lines are optional.** Kumpleto! needs only the player's lines. A finished pasabay gives +1 heart; a
  skipped one returns the friend's money (it never becomes ipon). A finished Pang-barkada gives +2 hearts to each of
  Migs, Bea and Jomar. Sulit Master! needs every line, friend lines included. *(OC-3, §8)*
- **L-004 — Suki 2 "Libre na 'yan, suki!" adds a free extra piece** of the cheapest item ≤ ₱15 in the order instead of
  a discount. A discount changes which coins the player holds, which could block a later payment the generator proved
  possible (the sim found 3 such cases in 800 vacants). *(§9.4)*
- **L-005 — "Ano ang pinakasulit?" shows `planComplete`** (the cheapest way to tick every line, the Sulit baseline).
  `planBusog` (also reaching the busog target) is available for a second line on Results. *(OC-3)*
- **L-006 — Solver details.** Up to 16 units supported (the generator caps lists at 8). The Tumbler refill is a
  once-per-vacant bit in the state. Candidates that tick exactly the same lines are pruned to the cheapest per busog
  value, which made it 6× faster with identical answers. *(§13)*
- **L-007 — Payability check.** Plans are grouped into stall visits (≤ 5 items) and every visit order is tried, paying
  each with Smart pay. Wallet mixes: one tier-weighted preset first, then the others, then a small-change mix.
  Fallback lists skip the "not too easy" and busog checks. The sim needed 0 fallbacks in 40,000 vacants. *(§13, OC-8)*
- **L-008 — Lagoon save fields beyond OC-11:** `recentFoods` (the last 5 vacants' foods, for the album's favourite
  food) and `rewards` (alkansya and friend-gift rewards). *(OC-7, OC-11)*
- **L-009 — Pila model.** Average length by usual pila (short 0.6, medium 1.4, long 2.4) × 1.7 at busy slots and on
  hot days for halo-halo and palamig, × 0.5 at quiet slots, × 2 for the long-line event. Arrival rate keeps that
  average with 3 s per person (M/M/1). Capped at 4 (8 with the event). *(§4.2, §9.1)*
- **L-010 — Purchases tick at payment.** Grilled items then hold the player at the counter for 5 s. Pa-extra po needs a
  purchase in that visit. Busog comes only from the player's own items and suki extras. *(§4.3)*
- **L-011 — Item names are i18n keys** (`pupLagoon.food.<key>`, `pupLagoon.stall.<key>`) but `en.json` entries are
  added with the screens in L2/L3, since M1 creates the i18n files. *(§12)*

### M1 + H1 — Core shell and homepage greybox (builder, 2026-11-22)

- **D-017 — Core services:** `GameEvents` (typed bus), `SaveManager`, `Settings`, `i18n` and `AudioManager`, created once
  in `main.ts` and read through `services()`. Everything except `AudioManager` is plain TypeScript with unit tests. *(§8)*
- **D-018 — Save version 1 shape:** `settings`, `profile` (null until the School ID is made), `home` (`lastStop`,
  `mapView`, `theme`), `stickers`, and `minigames` (each minigame owns its own object; Lagoon stores
  `LagoonProgress`). SPEC §9's old `wallet`, `unlockedDay`, `stars` and `upgrades` are gone with the cooking game.
  Missing fields load from defaults. "Reset progress" keeps the settings. *(§9, D-016)*
- **D-019 — i18n keys are flat strings** (`"map.ride": "Sakay na!"`), grouped by prefix. `fil.json` holds only
  translated keys and falls back to English per key until M6. *(§9)*
- **D-020 — Overlays pause the scene underneath** (so it ignores taps and keys) and resume it on close; they restart it
  instead when its text changed (language, theme, reduced motion, reset, profile). A `ToastScene` stays on top for
  messages, including the "Hindi ma-save" warning. *(SPEC-homepage §7)*
- **D-021 — Pixelify Sans is self-hosted** (`public/assets/fonts/PixelifySans.ttf`, OFL) and loaded with the FontFace
  API in the Preloader. It lacks ₱ and ★: ₱ falls back to the monospace font and reads like "P" at 8 px, so the art pass
  must add a pixel ₱ (H-005 confirmed). No stars are used anywhere (OC-3). *(§6)*
- **D-022 — Rotate overlay** is HTML/CSS in `index.html` (portrait + touch only), with text from i18n, and
  `game.pause()` while it shows. *(§9)*
- **D-023 — Route nodes** in `roster.ts` add road bends between stops so the jeepney follows streets, not straight
  lines; `pointAt` snaps to a vertex within 1e-9 px, so rides end exactly on the stop. Positions get tuned by eye in H3.
  *(SPEC-homepage §4.4)*
- **D-024 — H1 scope.** Built: every scene from SPEC-homepage §7 as greybox, the full flow, list view, HUD, keyboard
  (arrows, Enter, Esc, Tab), Skip, Reduced Motion (no ride, no bob, no bounce), Settings, Sticker Book, Album and Credits
  overlays. Left for H3: the camera zoom toward a stop (it needs a separate HUD camera), map ambient life, and the
  hover-grow of pins. Left for L2: the Pause overlay, since no gameplay scene exists yet. HUD positions follow the spec
  except the ID chip, moved from x 160 to x 180 so it does not overlap the toggle (H-001). *(§10 M1, SPEC-homepage §9)*
- **D-025 — Greybox icons are letters** (S = Sticker Book, * = Settings, i = Credits, A = Album) until the icon art
  (`icon_*`) arrives in H4. *(SPEC-homepage §8)*
- **D-026 — Test hook:** `window.__uniGame` exposes the Phaser game read-only, so the Playwright smoke test can check
  which scene is running while it clicks through the flow. *(§11)*

### H2 — Living landing (builder, 2026-11-22)

- **D-027 — Street split.** `StreetSpawner` (when walkers, jeepneys and the train appear; caps 6 / 2 / 1) and
  `Surprises` (5 s cooldowns) are pure and unit-tested. `StreetView` is the Phaser layer: it draws the greybox street,
  pools the movers and plays the reactions. Every number is in `home/config.ts` (`STREET`, `DEPTH`, `ROUTES`).
  *(SPEC-homepage §7)*
- **D-028 — Time of day.** Umaga: pale sky, taho cart, some students with coffee. Tanghali: about 60% of students carry
  umbrellas. Hapon: signs and windows switch on one by one, every 1.5 s. Gabi: stars, moon, every light on, a lit train,
  half as many students (cap 3, half as often), and the cat sleeps under the streetlight instead of on the jeepney roof.
  December adds parols in the gaps between the shop signs. *(§3.4, §2)*
- **D-029 — Reduced Motion on the landing** turns off cloud and city drift, banderitas sway, walker bob, barker wave,
  steam puffs (a still wisp instead) and the jeepney shake. Walkers and traffic still move, since they are the street
  itself, not idle drift. *(§6)*
- **D-030 — Hidden tab.** Phaser pauses the game loop on `visibilitychange`, so nothing spawns and audio mutes; no
  extra code needed. *(§6)*
- **D-031 — Layout tweaks.** The streetlight stands at x 504 (between two shops) so its pole never crosses a sign; the
  congratulations tarp is 96×30, not 96×32, so the fishball cart never hides its text; the route board is 92×12 to fit
  "STA. MESA – QUIAPO" at 8 px; the jeepney stop sign reads "SAKAYAN". Text is never scaled below 8 px. *(§3.1, §6)*
- **D-032 — Surprises** follow §3.5. The jeepney's horn also shows "Beep-beep!" while the barker shouts one of the two
  spec lines. The train reacts only while it is on screen. The cat's heart is drawn as a shape, because Pixelify Sans
  has no ♥. *(§3.5)*
- **D-033 — Testing note.** Playwright's `page.clock.setFixedTime` also freezes Phaser's tweens (the logo stays
  off-screen). To preview a time of day, shift only `new Date()` with an init script, as the H2 screenshots did.

### L2 — Lagoon greybox map and movement (builder, 2026-11-22)

- **L-012 — Walking graph.** 18 nodes (`data/waypoints.ts`): one per stall window or kiosk, four around the plaza,
  two by the Lagoon (north and east), three at the benches, one at the water station; 28 paths. A unit test checks that
  no path crosses the water or the plaza planter. `Walker` (pure) follows the shortest path at 80 px/s, or 56 px/s in
  the rain without the Payong. A new tap mid-walk finishes the current step, then reroutes. *(§10.1, §4.2)*
- **L-013 — Pila on the map.** Students line up away from the counter (down from the windows, right of the kiosks and
  the cart), 10 px apart, redrawn on every `pilaChanged`. Walking away (a tap elsewhere, Esc, or "Alis sa pila")
  leaves the line; the grill still holds the player at the counter. *(§4.2)*
- **L-014 — Vacant card in L2.** `LagoonIntroScene` (the roster's intro scene) already shows the real next vacant:
  number, slot, special, event, rule, baon pieces, pasabay money, busog target, listahan, and stalls that just opened.
  It is greybox; L4 finishes it. The save seed is created from the clock the first time the player enters the Lagoon
  and stored at once. *(OC-1, OC-11)*
- **L-015 — Unfinished vacants are not saved.** Leaving through Pause → "Balik sa mapa" drops the vacant; the next
  visit offers the same vacant again (it is seeded by vacant number). Saving progress arrives with Results in L4. *(OC-1)*
- **L-016 — Pause overlay** (shared, `src/scenes/PauseScene.ts`): Tuloy, Settings, Balik sa mapa. SPEC §3's
  "Restart Day" is dropped because Lagoon Merienda has no days. *(§3, OC-1)*
- **L-017 — Menu board** lists every orderable item with its price (promos applied), craving tags (the karinderya's
  free iced tea tags included), busog and sold-out state, plus the live pila count. Locked stalls show
  "Malapit nang magbukas!"; the water station explains it needs the Tumbler. *(§10.2)*
- **L-018 — Counter placeholder.** At the front of the line the player sees "Ikaw na!" and can leave; buying, paying and
  sukli arrive in L3. *(§14 L2/L3)*

### H3 — Living map (builder, 2026-11-22)

- **D-034 — Two cameras on the campus map.** The main camera draws the world and zooms 10% toward a tapped stop in
  300 ms (clamped to the map's bounds); a second fixed camera draws everything at depth ≥ 30 (HUD, list view, campus
  card, Skip), so the UI never zooms. This resolves the H1 deferral (D-024). Reduced Motion: no zoom. *(§4.3)*
- **D-035 — Map ambient life.** An LRT-2 train runs its line every 20–30 s; three small jeepneys drive back and forth on
  España, Recto and Magsaysay; two cloud shadows drift; a bird crosses every 8–14 s; the river shimmers. Reduced Motion
  keeps the train and jeepneys (traffic, as on the landing, D-029) and drops clouds, birds and shimmer. *(§4.1)*
- **D-036 — Time-of-day tint** over the map, matching the landing: umaga light blue 8%, tanghali none, hapon warm 12%,
  gabi navy 35% (`MAP_TINT`). *(§4.1)*
- **D-037 — Transitions.** Landing → map: the parked jeepney pulls away (H2), then the map unfolds from scale 0.92 while
  fading in (skipped with Reduced Motion). Map → minigame and map → landing fade both cameras. Minigame → map shows the
  minigame's toast (`CampusMapData.toast`, used from L4). *(§6)*
- **D-038 — Stops.** Hover grows the pin 10% and makes the campus block glow; a playable stop shows a gold star once its
  sticker is earned (drawn as a shape: Pixelify Sans has no ★). *(§4.2)*
- **D-039 — List view** scrolls by drag (touch), wheel and arrow keys; a drag snaps to the nearest card when released, and
  a drag never counts as a tap on a card. *(§4.5)*

### H4 (part 1) — Intro art, crisp text, girl/boy, language (builder, 2026-11-24)

- **D-040 — Render at 3×.** The logical grid stays 640×360, but the canvas is 1920×1080 (`RENDER_SCALE`, `src/ui/view.ts`)
  and every camera zooms 3× (scenes use `sceneConfig(key)`; extra cameras use `addViewCamera`). Text is drawn at
  `resolution: 3`, so it is sharp instead of an upscaled blur. Pixel art still snaps to the 640×360 grid
  (`pixelArt: true`). Pointer code uses `worldX/worldY`; drag deltas divide screen pixels by `RENDER_SCALE`.
- **D-041 — Girl or boy on the School ID.** `Profile.gender` (`'girl' | 'boy'`) picks the avatar set; each has its own body,
  hair (8) and outfit (4: casual, uniform polo with skirt or slacks, hoodie, org shirt) sheets; skins (6) and laces (6)
  are shared. Saves from before the choice load as `'girl'` (the H1 look). The avatar is layered in `src/ui/avatar.ts`
  and shown on the ID card, the landing and map chips and on the Lagoon map.
- **D-042 — English by default, Filipino as an option.** EN / FIL buttons on the landing (top right) and the existing
  Settings row switch the language; `en.json` holds the English menus ("LET'S PLAY!", "Tap to start"), `fil.json` the
  Filipino ones ("TARA, LARO!", "Pindutin para magsimula"). In-world Taglish (barker calls, signs, Lagoon words such as
  baon, listahan, Pumila, Tara!) stays the same in both, as part of the setting. Keys without a Filipino entry fall
  back to English.
- **D-043 — Art pipeline (R-006).** Art is drawn in code by Node scripts in `scripts/art/` (no new dependencies: our own
  PNG encoder and pixel canvas with bevels, dithering, outlines and two bitmap fonts) and baked into
  `public/assets/<set>/*.png` plus a Phaser `pack.json` and a `manifest.json` of sizes (read by
  `tests/unit/art/packs.test.ts`). Rebuild with `npm run art`; `node scripts/art/build.mjs --preview <dir>` writes composed
  landing previews. Shops have three frames (closed, lit, night); the night frame keeps signs and windows bright.
  The UI kit is nine-slice (`ui_panel`, `ui_button`, `ui_board`) with 16×16 icons; the logo is sign-painter lettering.
  Remaining H4 work: campus map art and the Lagoon set (L6).
- **D-021 update:** at 3× text resolution the fallback ₱ is legible, so no pixel ₱ glyph is needed in the font.

### H4 (part 2) — Illustrated campus map (builder, 2026-11-24)

- **D-044 — The map is baked pixel art** (`scripts/art/map.mjs`, `npm run art`), drawn top-down like the owner's U-Belt
  street and satellite references: dense rooftops (rust, grey, teal and blue GI sheets with blue water tanks, flat
  mid-rises), each district's street grid at its own angle (Sampaloc along España), avenues with yellow centre lines
  and zebra crossings, tree-lined España, the elevated LRT-2 viaduct with purple edges and three stations, the Pasig
  River with its esteros, bridges, water hyacinth, bancas and a ferry pontoon. Filipino details: Quiapo church with
  vendor umbrellas on the plaza, a palengke, a jeepney terminal, barangay basketball courts, banderitas over fiesta
  streets, rooftop clotheslines, blue Manila street signs, and a compass marked H / T / S / K (Hilaga, Timog,
  Silangan, Kanluran). Street, station, area and river names are baked into the art as place names (the same in
  English and Filipino), so the old `map.road.*`, `map.station.*`, `map.river` and `map.lrt` keys are gone.
- **D-045 — One geometry file.** `src/map/mapGeometry.json` (roads, LRT-2, river, esteros, campus plots) is read by both
  the art script and the game (`src/map/geometry.ts`), so the train, traffic and boats move exactly on the baked roads
  and water. Campus stops moved slightly to fit the drawn city (UST 193,84; FEU 100,170; UE 240,232; San Beda 302,240;
  CEU 376,238); a unit test keeps each stop on its plot and clear of avenues and the river.
- **D-046 — Map layers.** One base image (`map_ubelt`) plus a night-lights overlay (`map_lights`, additive: 45% at hapon,
  full at gabi) instead of four `map_ubelt_<phase>` images. Campus buildings (`map_campus_<id>`, original designs, no
  logos or signage; a day and a lit-window night frame), pins, signs and the player's jeepney sit above the
  time-of-day tint. Moving life: the LRT-2 alternates direction; jeepneys, tricycles and cars drive the avenues in the
  right-hand lane and turn around at the edges; a ferry runs the river; with Reduced Motion off, water hyacinth drifts
  downstream (west) and the water sparkles.
- **D-047 — Owner changes to the map.** Campuses that are not playable show only "Coming soon!" (no game title, tagline or
  teaser) in the list and on the campus card; the map pin keeps a "SOON" tarpaulin hung on the building. The School ID
  chip on the map only shows the player; the character is changed from the landing's ID chip.
- **D-048 — Calmer map, louder stops (owner: "too confusing").** The city fabric gets a paper wash (50% toward
  `#efe5cf`, 45% desaturated; roads 15%) so campuses, avenues, the LRT-2 and the river read first; each campus ground
  has a dark frame and drop shadow. Fewer labels (España, Recto, Morayta, Mendiola, Magsaysay, the three stations and
  four area names, now in a lighter brown) and sparser night lights. Pins are larger (22×30) with a cream rim; soon
  pins are slate blue, not grey. Each stop has one signboard: PUP in red on the yellow board with a pulsing gold ring
  (none with Reduced Motion); the others on a cream board with a red "SOON" tag (the tarpaulin is gone). UST moved to
  (177,98) along España so its pin clears the HUD.
- **D-049 — Softer colour, UE moved (owner).** The city wash is now 42% toward paper and 35% desaturated (roads 15%):
  some colour in the rooftops without competing with the stops. Campus grounds are soft gold, like the owner's
  reference map, with a light frame. Street signs a softer blue, LRT signs a softer purple. "SOON" tags are slate;
  red is kept for the playable PUP pin. UE moved north of the LRT-2 beside FEU (212,170), as in the reference.
- **D-050 — The jeepney drives the roads (owner: "out of place").** `map_jeep` is now a top-down jeepney (18×9) like the
  rest of the map, rotated along the road. Each stop is the jeepney stop on the street beside its campus (España, Recto,
  Jhocson for NU, Mendiola for San Beda and CEU, Pureza for PUP), and `ROUTE_NODES` follows the drawn roads (a unit
  test samples every leg). The yellow route board appears only while riding. Jhocson St was added to the geometry.
- **D-051 — No map credit on screen (owner).** "Map data © OpenStreetMap contributors" is removed from the map (and the
  `map.credit` key); the attribution stays on the Credits screen (`credits.map`) and in CREDITS.md. This overrides
  SPEC-homepage §4.6 / §10's on-map credit.

### L6 (part 1) — Lagoon art, PUP intro, storefronts (builder, 2026-11-24)

- **L-019 — Arriving at PUP (owner).** A new `LagoonOpeningScene` (the roster's intro scene now) pans across an
  original PUP panorama (`lagoon_intro`, 960×360: the white hall with maroon bands and a tall pylon, shade trees, the
  Philippine flag, a pergola; no seals or signage) with students walking and a jeepney passing, drops in the title,
  then shows a "How to play" card (4 steps with pictures). Got it! opens the Vacant card. Tap / Enter skips the pan;
  after the first time (`tutorialSeen['pup-lagoon-how']`), a Skip button jumps straight to the Vacant card.
- **L-020 — Lagoon map art** (`scripts/art/lagoon.mjs`, set `lagoon`), drawn from the owner's photos without tracing:
  grey square paving, the stall row (white block wall, navy awning, accordion shutters, red and yellow balloons), red
  kiosks with glass display cases, the tusok cart with a FEWA board, the brick plaza with white bands and the LAGOON
  planter, the green lagoon with white posts, orange bands and black railings, the tambayan with terracotta planters,
  shade trees drawn over everything. Closed stalls keep their shutters down (kiosks greyed).
- **L-021 — Life on the map (owner).** Students on the benches (eating, laptops), four latag sellers (flowers, crochet,
  baked goods, stickers) around the plaza, two dancers and a singer with a guitar in the plaza, and students browsing.
  Pila lines use the landing's student sprites. Everything sorts by its feet. Reduced Motion stops the animations.
- **L-022 — Storefronts replace the menu board (owner).** Tapping a stall (or keys 1–8) shows its front (400×170 art:
  sign, food on display, the vendor, balloons; the TOYO jug at the karinderya; a FEWA banner at the tusok cart) with
  live price tags, then the menu (food icon, name, price, cravings, busog). Prev / Next (and ← / →) flip through the
  stalls in their 1–8 order, then the water station. Pumila and Close work as before. Hovering a stall on the map
  shows its name.
- **L-023 — FEWA.** "Footlong + Egg Wrapped Around" stays on Mang Caloy's tusok menu (₱30, busog 3), now with its own
  food art (a hotdog wrapped in egg, in a bun) and a banner on the cart. No logic changed.
- **L-024 — Food art.** 46 `food_<item>` icons (24×24) built from a few shapes (plate, skewer, cup, bowl, glass, bun);
  a unit test checks that every menu item and every stall has its art. The storefront art lists food in the same order
  as `data/menu.ts`, so the game's price tags line up.
- **L-025 — The intro shows the PUP front (owner photos).** `lagoon_intro` is redrawn: the front gate (white
  pillars and a maroon beam), the guardhouse, the tall plain white pylon, a fence with tarps, then the obelisk plaza
  (the tall slim white obelisk with a dark plaque on its planter, the old stone ruins, a low wall with hedges, a
  palm) under a bright dry-season sky. The camera pans from the gate to the obelisk and holds there before How to
  play. Following SPEC §13 and SPEC-pup-lagoon §15, the pylon carries no initials and the gate beam shows a greeting
  written by the game ("WELCOME, ISKOLAR NG BAYAN!" / "MALIGAYANG PAGDATING, ISKOLAR NG BAYAN!"), not the school's
  official name sign.
- **L-026 — No Lagoon map; the stalls are the play screen (owner).** The flow is now: arriving at PUP (intro) → How to
  play → the Vacant card (the listahan) → the storefronts. `LagoonStallsScene` (key `LagoonStalls`) replaces the walkable
  map: one stall front at a time with Prev / Next (and ← / →, keys 1–8), Pumila joins the line at once, the line of
  students and the player stand in front of the counter, Prev / Next lock while the player is in a line, Esc / Leave
  line steps out, the water station has Refill. The map art, the latag sellers, performers and benches (L-020, L-021),
  `Walker`, the waypoint graph (L-012) and the map pila layout (L-013) are removed. This overrides SPEC-pup-lagoon §4.2
  and §10.1.
- **L-027 — Detailed storefronts from the owner's photos.** Each stall's front is a 512×220 picture
  (`scripts/art/lagoon-fronts.mjs`); its layout (food positions in menu order, name, promo sign, steam points) lives in
  `data/storefronts.json`, which the art script and the game share, and a test checks there is one food position per
  orderable item. Kiosks (karinderya, silog, halo-halo): food-photo banners, a printed promo sign taped to the tiled wall
  ("₱70.00 + FREE DRINK!" at the karinderya), a red glass case with a fluorescent tube and steel trays, a TOYO jug and
  bottles, the name on the red front. Stall-row stalls (palamig, merienda, lugawan, ihaw, tusok): a concrete overhang, a
  menu board and a black name board, shelves and a fridge behind, a table with a green floral cloth, wooden crates and a
  styrofoam box, big juice dispensers with blue diamond labels (palamig), pots on a burner, a charcoal grill, a wok, a
  FEWA board and sawsawan jars. Steam and smoke rise from the pots, grill and wok. No real stall names or brands.
- **L-028 — The intro shows the Anonas St front (owner's street view).** Utility poles with a tangle of wires, big
  acacias, the maroon wall with a dark stone marker and a bronze relief, the gate under a white canopy with a maroon beam
  (the game writes "WELCOME, ISKOLAR NG BAYAN!" / "MABUHAY, ISKOLAR NG BAYAN!"), the white fence on a red base, the
  tall white pylon of three slabs (plain: no initials, SPEC §13), a pedicab, barricades and vendor umbrellas. Replaces
  L-025's gate-and-obelisk panorama.
- **L-029 — Detail and UI polish (owner).** The PUP front gets real foliage (`acacia`: forked trunks, layered leaf
  clusters), birds on the wires, a detailed stone marker and bronze relief, a guard and students at the gate, a
  fishball cart, a pedicab with its driver, a painted curb, dappled shade, a manhole and leaves. Storefronts add wall
  clocks, calendars, stand fans, snack strips hanging from the overhang (generic colours, no brands), a warm light
  inside, grime, plastic chairs, bins, plants, more crates and a steel kick plate on the kiosks. UI: original coins
  (₱1, ₱5, ₱10, ₱20 bimetallic) and bills (₱50 red, ₱100 violet) with no faces or seals; spiral notebook pages
  (`note_card`, `note_hud`, `note_how`); pencil check boxes; rice bowls for busog; time-of-day icons; paper price
  tags. The Vacant card is a notebook page over a dimmed PUP front, with the baon as coins and bills and the busog
  target as bowls; How to play is a notebook page with four taped-in pictures and numbered steps; the stalls HUD is a
  cork board with the listahan page (ticked lines struck through), the busog bowls and the wallet's coins and bills.
- **L-030 — Every stall is open from the first vacant (owner: "there will be no levels").** `STALLS_OPEN_FROM` is 1 for
  all eight food stalls, so the Vacant card never announces new stalls. The water station still needs the Tumbler
  (an Ipon Shop item) and only shows as a tab once it is owned. Tiers still shape baon, busog targets and events.
  `npm run sim`: 40,000 vacants, 0 failures.
- **L-031 — Cozy lo-fi music (owner).** `scripts/audio/` composes and renders two seamless loops with no
  dependencies (`npm run audio`): `music_home` (landing, campus map, Coming soon: C major, 84 BPM, 46 s) and
  `music_lagoon` (PUP intro, Vacant card, stalls: F major, 76 BPM, 51 s). Each has an electric piano, a plucked
  guitar (Karplus-Strong) melody, a warm bass, swung soft drums, vinyl crackle and a small reverb. They ship as 16 kHz
  mono 16-bit WAV (about 1.5 MB each) because there is no OGG/M4A encoder without a new dependency (SPEC §6 asks for
  .ogg + .m4a; revisit if the owner approves an encoder). Played through `AudioManager.playMusic` with the Settings
  music volume; audio starts after the first tap.
- **L-032 — A clearer stalls screen (owner: "still confusing", "characters glitch").** Tabs with every stall's short
  name along the top (the current one raised; a green dot where the player is lined up), arrows on the storefront's
  sides, the line of students on the right so it never covers the stall's name, the player tagged "You", a menu
  with price and busog and a green badge naming the listahan lines a food would tick, and one bar at the bottom that
  says what to do next with a single main button. People are drawn only at whole-number scales (students at 2×, the
  player at 1×); the small chips on the landing and map show a 1× cropped head (`avatarHead`) instead of a shrunken
  character. Small art clean-ups: no stray sticker on the kiosk glass, no corner number on bills.

### L3 — Buying, paying and the owner's rules (builder, 2026-11-26)

- **D-052 — No saved progress (owner: "once the user exits the website the progress will be gone").** The save lives
  in memory only (`memoryStorage()` in `SaveManager`); closing or reloading the page starts fresh (School ID, settings,
  Lagoon progress). Old saves left in localStorage by earlier versions are removed at boot. The "Hindi ma-save" toast
  can no longer appear. Overrides SPEC §9's localStorage save.
- **L-033 — No pila (owner).** `PILA.enabled` is false: choosing a stall puts the player at its counter at once
  (`joinPila` goes straight to the counter). The Pila logic stays for a possible future option.
- **L-034 — The rules (owner).** You get a baon; buy food for every line of your listahan. Game over, and the run starts
  again at vacant 1, if an order costs more than the money left ("over your baon"), if you finish (Kain na!) with lines
  still open, or if the money left cannot buy anything still needed. A win (every line done) goes to the next vacant;
  ipon and vacants cleared count for this session only. Pure rules in `logic/RunRules.ts` (tested). The Vacant card
  and the top bar state the rule; How to play is rewritten around it (step 4: "Don't go over!").
- **L-035 — Buying and paying work (L3).** On the stalls screen: tap a menu row to add the food to the tray (tusok food
  asks for a sawsawan), tap tray food to put it back, Bayad opens the payment view (tap coins and bills onto the
  counter; it shows the total, what is placed and the sukli, or what is still missing; Smart pay; Heto po!). The
  vendor may have no change (walang panukli). Ihaw food waits for the grill. Moving to another stall needs an empty
  tray. Results: `LagoonResultScene` (win page with stamps and leftover, or game over with the reason and the missing
  lines). Keys: 1–8, ← / →, B Bayad, S Smart pay, Enter Heto po!, K Kain na!, Esc close.
- **L-036 — Audio, more polished (owner).** `scripts/audio` now mixes on buses (keys with chorus, pluck, pad, bass, drums,
  vinyl), with side-chain ducking from the kick, a shared reverb with per-bus sends, glue compression and a limiter.
  Instruments improved: a three-partial electric piano with a velocity-bright tine (it was silent before: the note
  ended on its first sample, now fixed), a softer nylon pluck with body, a warm pad, a round bass with a filter
  envelope, a kick with a click, a snare with a body, metallic hats and a shaker. Both songs are arranged: intro,
  groove with a melodic motif (call and response), breakdown, second groove up an octave, a drum fill into the loop.
  New `amb_lagoon` (crowd, birds, leaves, clinks, a far-off jeepney horn) plays under the Lagoon music
  (`AudioManager.setAmbience`). Thirteen sound effects: click, tab, add, remove, coin, bill, pay (register), sukli,
  check, error, page, win jingle, gentle game-over tune. `audio_home` is preloaded; `audio_lagoon` (music and ambience,
  about 3.5 MB) loads on arrival at PUP. Still WAV (no encoder dependency, see L-031).

### Docs — DESIGN.md (builder, 2026-11-26)

- **D-053 — `DESIGN.md` is the source of truth for the game's look.** It follows the DESIGN.md format (YAML tokens plus
  Overview, Colors, Typography, Layout, Elevation, Shapes, Motion, Voice, Components, Do's and Don'ts) and records only what the
  code and baked assets already do, with the source file beside each value. Anything undefined is written as
  `TODO: not defined yet` (13 items, listed at the end of the file) instead of invented. Where an older spec line differs
  from the code (panel corners, pressed button, character sizes, palette), the code wins and the difference is listed in
  the file. `AGENTS.md` points to it in the read-first list. Change the look, change `DESIGN.md` in the same PR. No game
  code or assets were changed. *(SPEC §6, SPEC-homepage §2, D-040, D-043)*

### L6 (part 2) — Sound on every tap, softer PUP audio, calmer stalls, a guided round (builder, 2026-11-27)

- **L-037 — Every tap makes one sound; the PUP audio is softer (owner: "the jeep must make a sound", "harsh").**
  Tested in the browser on the live site: the landing surprises asked for `sfx_jeep_horn`, `sfx_sorbetes_bell`,
  `sfx_printer`, `sfx_meow` and `sfx_lrt_chime`, but none were baked, so they were silent; the barker and the map stops
  had no sound. `scripts/audio` now bakes those plus `sfx_barker` and `sfx_pin` (keys in `HOME_SFX`,
  `src/home/config.ts`); opening a campus card pops, riding honks. `Button` takes `sound` (default `sfx_click`, `null`
  when the handler plays its own) so sounds never stack. Measured in the browser inside PUP (music + ambience): the
  2–6 kHz band is 7.2 dB lower and 1.3 dB quieter overall; 93% of that band came from the ambience, which is now
  low-passed and quieter. `music_lagoon` uses soft noise hats instead of square-wave hats, less vinyl crackle and a
  lower low-pass; `music_home` is byte-identical. The hissy effects (tab, bill, check, page) now keep most of their
  energy under 3 kHz. A test fails if code asks for an `sfx_` key that is not baked.
- **L-038 — The stall screen follows the owner's photo of a Lagoon stall.** One calm banner (wall, the vendor in a small
  window, the name board, the printed promo sign, the counter's edge in the stall's colour) over a menu of cards: each
  food appears once (picture at 2×, name, price tag, busog, a green strip naming the listahan line it ticks); tap a card to
  add it. The old storefront picture with a second menu below, the `<` `>` arrows and the steam are gone (tabs and
  keys still switch stalls). One help line; the tray bar shows one slot per item the tray holds, the total over the
  money left. Layout numbers are in `FRONT` and `STALL_COUNTER` (`pup-lagoon/config.ts`). Checked in English and
  Filipino for all nine stalls.
- **L-039 — A guided round.** `logic/Guide.ts` (pure, tested) follows the generator's proven route
  (`GeneratedVacant.route.complete`), so following it always wins: it rings what to tap next in gold and explains it in
  a speech bubble (go to the stall, tap the food, pick the sawsawan, Bayad, place money, Heto po!, the sukli, Kain na!).
  It asks to put back food that is not on the plan, and gives general tips once the player goes their own way. It is
  on for the first vacant; the new Guide button in the top bar turns it on or off any time. Tests: it wins 75 vacants
  (seeds 1–3, vacants 1–25).

### L6 UI fixes (part 1) — jeep departure, School ID close, name-tag portraits (builder, 2026-11-27)

- **D-054 — The parked jeepney faces the way it leaves.** The landing jeepney art faces left, but TARA, LARO! drives it
  off to the right, so it slid out backwards with still wheels. It is now parked mirrored (facing right; route board and
  the cat's spot mirrored with it) and its wheel animation (`jeep_1_drive`) starts when it pulls out
  (`StreetView.startParkedJeep`). The cat is part of the jeepney container, so it rides away instead of floating.
  Checked in the browser: the wheel frames alternate 0/1 while x goes 200 → 720.
- **D-055 — The School ID card can always be closed.** A baked red `icon_close` X sits at the right of the card's header
  bar (16x16 art, 28x28 hit area). X and Esc close the card without saving anything, the first-time card too (before, a
  first-time player opening it from LET'S PLAY could not back out); the player lands back on the landing with no
  profile. The Close button stays in edit mode. Smoke test added.
- **D-056 — Name tags show a framed portrait with a wider crop.** The landing and map name tags are 120x36 (were 120x28
  and 120x24). `avatarPortrait` (replaces `avatarHead`) crops the 48x48 avatar frame to x 8-41, y 0-31 at 1x in a School
  ID photo frame. The old 24x24 crop cut hair off five girl styles and one boy style (up to 71 of 340 hair pixels); the
  new one keeps every hair pixel of all 16 styles (measured on the baked PNGs). The map tag's x moved into `MAP.idChip`
  (180, where it was drawn).
- **L-040 — No Smart pay button in the payment view.** The guided round says to tap coins and bills, so the Smart pay
  button and its S key are gone and the tutorial text no longer mentions it. `LagoonVacant.smartPay()` stays (the bot,
  the sim and the generator's proven route use it). The smoke test sets the placed money through the scene instead.
