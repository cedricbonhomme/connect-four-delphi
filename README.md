# Puissance 4

**Connect Four in Delphi 4, my first-year university project (May 2003).**

![Application icon](docs/images/icon.png)

*Puissance 4* is the French name of Connect Four. The game and its interface are in French,
as they were in 2003. The repository is named `connect-four-delphi` so it is easier to find.

A two-player **Connect Four** game for Windows, written with
**Borland Delphi 4** as a first-year university project (**DEUG MIAS 1**, academic year
2002–2003). Its last source change was saved on **Thursday, 29 May 2003 at 21:01**.

This repository holds the surviving files exactly as they were found. Nothing in the
original files has been changed. The Git history was rebuilt from the timestamps stored
inside the compiled `.dcu` files (see [Dating](#dating-the-project)).

![Empty cell](docs/images/cadre.png)
![Yellow piece](docs/images/jaune.png)
![Red piece](docs/images/rouge.png)

## Play it in your browser

**▶ Play it online: https://cedric.srht.site/connect-four-delphi/**

This is a faithful browser version of the 2003 Delphi program, not a remake. It is built
from the original files:

- **Same window:** every panel, button, label and cell sits at the position and size stored
  in the original `.dfm` forms, inside a 699×538 window with the same menus
  (*Fichier* and *Aide*).
- **Same graphics and sounds:** the three bitmaps from `IMAGES/`, the icon from
  `Project2.res` and the WAV files from `sons/`, each played on the same event as in
  `puissance4.pas`.
- **Same text:** every message, label, the About box and the rules window are copied
  word for word, including the original spelling.
- **Same rules:** player 1 plays yellow and starts. In a match the loser of a game starts
  the next one. The score display, the final verdict and *Mort subite* work as before.

The window sits on a small retro desktop: double-click the icon, then choose
**Fichier → Nouveau jeu**.

**Differences from the original**

- Bugs 1, 2, 5 and 6 from [Known bugs](#known-bugs) are fixed:
  - a bad number of games shows the error message instead of crashing;
  - each win is announced once;
  - the score is hidden after a match;
  - names are limited to 15 characters as you type.
- A draw in a match is announced. The original reset the board silently.
- The four sounds that were never in `sons/` are silent instead of the Windows default
  sound.
- Two additions: the keys `1`–`7` play a column, and the speaker icon in the taskbar mutes
  the sound.

### Run it locally

Serve the repository folder and open `web/`:

```sh
python3 -m http.server 8000     # then open http://localhost:8000/web/
```

Opening `web/index.html` directly from disk also works in most browsers.

### Rebuild the online page

The page is a static site on [Sourcehut Pages](https://srht.site/), published into the
`/connect-four-delphi` subdirectory of `cedric.srht.site`. After changing `web/`:

1. Install and set up [hut](https://sr.ht/~xenrox/hut/), the sr.ht command-line tool
   (once):

   ```sh
   sudo apt install hut     # Debian; or: go install git.sr.ht/~xenrox/hut@latest
   hut init                 # asks for a personal access token from meta.sr.ht
   ```

2. Package the site. `tools/package-web.sh` copies `web/` and the sounds it uses into
   one archive, and points the page to `sons/` instead of `../sons/`:

   ```sh
   tools/package-web.sh /tmp/p4.tar.gz
   ```

3. Publish it. **Always pass `-s`**: without it, the archive replaces the whole
   `cedric.srht.site` site:

   ```sh
   hut pages publish -d cedric.srht.site -s /connect-four-delphi /tmp/p4.tar.gz
   ```

`.build.yml` runs the same steps on builds.sr.ht for every push to `main`. builds.sr.ht
needs a paid sr.ht account, so until then the page is published by hand as above.

---

## Contents

| Path | What it is |
|---|---|
| `Project2.dpr` | Delphi project (program entry point). Application title: *Puissance 4* |
| `Project2.cfg`, `Project2.dof` | Compiler and IDE options (Delphi 4, French locale 1036) |
| `Project2.res` | Resources: the 32×32 application icon |
| `puissance4.pas` / `.dfm` / `.dcu` | Main form `TForm1`: the whole game (1054 lines) |
| `Unit1.dfm` / `.dcu` | `TAboutBox1`, the first About box. **`Unit1.pas` is missing**; it is created at startup but never shown |
| `Unit2.pas` / `.dfm` / `.dcu` | `TAboutBox2`, the About box actually used (*"5.0, programme édité par Kimble"*) |
| `Unit3.pas` / `.dfm` / `.dcu` | `TAboutBox3`, the rules window (*Règles du jeu*) |
| `IMAGES/` | `CADRE.BMP` (empty cell), `JAUNE.BMP` (yellow), `ROUGE.BMP` (red): 50×50 bitmaps |
| `sons/` | WAV sound effects |
| `web/` | Browser version of the game (`index.html` and 1× PNG versions of the bitmaps in `assets/`) |
| `docs/forms/` | The binary `.dfm` forms decoded to readable text (generated) |
| `docs/images/` | PNG versions of the bitmaps and icon (generated) |
| `tools/` | Python scripts used for the analysis (see [Tools](#tools)) |

No compiled `.exe` survived.

## Dating the project

The file dates on disk (all `2013-08-03 03:57`) only record when the folder was copied.
The real dates come from two sources.

### 1. Timestamps inside the `.dcu` files

A Delphi 4 `.dcu` (compiled unit) stores the time it was compiled at offset 8. After the
name of each source file (`.pas`, `.DFM`), it also stores that file's last-modified time
when the unit was compiled. Both are DOS date/time values in the PC's local time.
`tools/dcu_dates.py` decodes them:

| Event | Date and time |
|---|---|
| `Unit1.pas` / `.DFM` saved (first About box) | Sun 2003-05-25 11:28:54 |
| Unit1 compiled | Sun 2003-05-25 11:34:10 |
| `Unit3.pas` saved (rules window) | Sun 2003-05-25 12:25:28 |
| `Unit3.DFM` saved | Sun 2003-05-25 12:28:38 |
| Unit3 compiled | Sun 2003-05-25 12:29:00 |
| `Unit2.pas` saved (custom About box) | Wed 2003-05-28 08:30:30 |
| `Unit2.DFM` saved | Wed 2003-05-28 08:31:50 |
| Main form `puissance4.DFM` last saved | Thu 2003-05-29 09:59:16 |
| **`puissance4.pas` last saved** | **Thu 2003-05-29 21:01:18** |
| Main unit compiled | Thu 2003-05-29 21:01:20 |
| Last compile seen (Unit2) | Sat 2003-06-14 16:40:26 |

29 May 2003 was Ascension Day, a public holiday in France. It was also the end of the
academic year, so this was probably close to the hand-in deadline.

The `.dcu` files match the surviving sources: the string literals compiled into
`puissance4.dcu` are the ones in `puissance4.pas`.

### 2. Text written in the program

`Unit1.dfm` contains the label **"Copyright 2003  MIAS 1"**. MIAS (*Mathématiques,
Informatique et Applications aux Sciences*) was the first-year DEUG track in science and
computing. This was typed by hand and matches the timestamps.

**Conclusion:** written in the 2002–2003 academic year, mostly between 25 and 29 May 2003.
The last known build was on 14 June 2003.

## Technical setup

- **IDE/compiler:** Borland Delphi 4 (1998). `Project2.cfg` points to
  `c:\program files\borland\delphi4\Lib`. Packages are `VCL40`, `VCLX40`, …
- **Locale:** French (1036), code page 1252. The sources are encoded in **Windows-1252**
  with CRLF line endings.
- The project kept the IDE default name `Project2`, so it was the second project created.
- `Project2.dpr` also lists the Delphi repository unit `About.pas` through the relative
  path `..\..\..\..\..\PROGRAM FILES\BORLAND\DELPHI4\OBJREPOS\ABOUT.pas`. That means the
  project folder was 5 levels deep on drive `C:`.
- Sound uses `sndPlaySound` from `MMSystem` (Windows multimedia API).

### Building it today

You need Delphi 4 (or a later Delphi that can still read binary `.dfm` files). Delphi can
link `Unit1` from `Unit1.dcu` even though `Unit1.pas` is missing. This only works with
Delphi 4, because `.dcu` files are tied to one compiler version. With a later version,
remove `Unit1` (and `About`) from `Project2.dpr`. The game never displays them.

Run the program from its own folder: images and sounds are loaded through relative paths
(`images\…`, `sons\…`).

## How the game works

1. **Startup:** an empty window (both panels are `Visible = False` in the form), and
   `Salut.wav` plays. Choose **Fichier → Nouveau jeu**.
2. **Setup panel (`PANINIT`):** two combo boxes for the player names, pre-filled with
   *Julien* and *Mathieu*. A **"Manche ?"** checkbox sets up a match of 1–99 games.
   Then there are the **Valider** and **Réinitialiser** buttons.
3. **Game panel (`PANJEU`):** 7 buttons numbered `1`–`7` above a 7×6 grid of 42 `TImage`
   components. `img1` is bottom-left and `img42` top-right, so cell (column `c`, height
   `h`) is `img[c + 7·(h−1)]`. Player 1 plays yellow, player 2 red.
4. **End of game:** a victory message and sounds, then back to the setup panel. In match
   mode the score is shown, the loser starts the next game, and a final verdict is given
   at the end: *"tu as gagné le droit de jouer contre un adversaire à ta taille"* /
   *"que la honte s'abatte sur toi"*.

**Menu**

- **Fichier**
  - *Nouveau jeu*
  - *Mort subite*: forfeit. Shows *"T'as du sang de poulet …"* and plays `coward.wav`.
  - *Quitter*
- **Aide**
  - *Règles du jeu*
  - *A propos*

## Code structure (`puissance4.pas`)

- **Board:** `tab: array[1..7,1..6] of TCase`, where each cell is `'n'` (empty), `'j'`
  (yellow) or `'r'` (red).
- **Column heights:** seven separate globals `h1 … h7` (the next free row in each column).
- **Players:** `tabjoueur: array[1..2] of joueur`. The record has `nom: string[15]`,
  `tour` (whose turn it is) and `nbvict` (wins).
- **Control flags:** `continue` (keep checking for a win), `incremente` (advance the column
  height), `exaequo` (draw).
- **Procedures**
  - `vidgrille`, `initialisation`: reset the board.
  - `manche`: match bookkeeping (count games, update the score, end of match).
  - `vert(x, y)`: vertical check. It only looks at the 3 cells below the new piece, which
    is enough because a new piece is always on top.
  - `horiz(x, y)`: scans the whole row and counts consecutive matching cells.
  - `diag(a, b)`: only runs if row 3 has at least one piece, because every diagonal of 4
    on a 7×6 board crosses row 3. It then checks all 6 `/` diagonals and all 6 `\`
    diagonals.
  - `egalite`: when the top row has pieces, checks whether all 42 cells are full.
- **Event handlers:** `Bouton1Click … Bouton7Click` are seven almost identical
  procedures of about 55 lines each.

**Style notes**

- There is a lot of copy-paste. The "back to the setup screen" block appears about 9 times
  and the 42 `LoadFromFile` resets appear twice. With an array of images and one shared
  column handler, the unit would be about 250 lines.
- **Name clashes that still compile:**
  - The global variable `continue` hides Pascal's `Continue` procedure. This works because
    `Continue` is not a reserved word.
  - `manche` is both a global procedure and the form's checkbox. Inside `TForm1` methods it
    means the checkbox, which is why the plain procedures write `form1.manche.state`.
  - `diag` has a local variable named `result`.
- **Misleading indentation:** in `mancheClick` the `else` branch has no `begin … end`, so
  `edit3.text := …` always runs.

## Known bugs

1. **Crash when starting a match:** tick "Manche ?" without typing a number and
   `StrToInt('Entrer le nombre de parties')` raises an unhandled `EConvertError`.
2. **Repeated announcements in single-game mode:** `continue` stays `true` after a win, so
   the remaining checks still run. A move that completes two lines shows "a gagné !"
   twice. A win with the 42nd piece also shows **"Egalité !"**.
3. **Missing sound files:** `debut.wav`, `Flawless.wav`, `fatality.wav` and
   `the microsoft sound.wav` are referenced but not in `sons/`, so Windows plays its
   default sound instead. `LAUGH.WAV` is in the folder but never used.
4. **Relative paths:** started from another working directory, `LoadFromFile` raises
   `EFOpenError`.
5. **Leftover score:** after a match ends normally, the score labels (`Label4`, `Label5`)
   stay visible in the next single game.
6. **Name length:** names are cut to 15 characters (`string[15]`) without warning, so two
   long names that start the same way are refused as identical.

## Assets and fun details

- `BYEBYE`, `LAUGH`, `COWARD`, `STUPID` and `VICTORY.WAV` carry the WAV metadata
  *"Team17 Software Ltd., 1997-06-26, Sound Forge 4.0"*. They come from the **Worms**
  series (most likely the Worms 2 voice bank).
- `rire.wav`: an 8.5-second laugh, tagged *"Tony Faulkner, 1997-09-18"*.
- `drop.wav`: the sound of a piece dropping. `Salut.wav`: the greeting at startup.
- The missing `Flawless.wav` and `fatality.wav` are **Mortal Kombat** references.
  `the microsoft sound.wav` is the Windows 95/98 startup sound.
- The two About boxes show how the project evolved. The first, generic one (`Unit1`) says
  *"version 1.0, Copyright 2003 MIAS 1"*. The later one (`Unit2`) says *"5.0, programme
  édité par Kimble. Ce prog est un freeware, toute amélioration est donc la bienvenue."*
- The rules window ends with: *"Mais honte à celui qui aura décider d' abandonner ou qui
  trepassera face à son maître."* (spelling as in the original)

## Tools

Python 3 scripts with no dependencies, used to produce this analysis, and a shell script
that packages the web version:

```sh
python3 tools/dcu_dates.py *.dcu                      # timestamps stored in the .dcu files
python3 tools/dfm2txt.py docs/forms *.dfm             # binary forms → text (+ embedded bitmaps)
python3 tools/bmp2png.py --scale 2 docs/images IMAGES/*.BMP  # bitmaps → PNG (×2; default ×4)
tools/package-web.sh /tmp/p4.tar.gz                           # web version → archive for Sourcehut Pages
```

## About the Git history

Only the **final** version of each file survived, so there are no intermediate versions to
restore. The commits were made in 2026, and each one is dated with the timestamp found
inside the `.dcu` files for the files it adds:

| Commit date | Content |
|---|---|
| 2003-05-25 11:34:10 | `Unit1` (first About box) |
| 2003-05-25 12:29:00 | `Unit3` (rules window) |
| 2003-05-28 08:31:50 | `Unit2` source and form (custom About box) |
| 2003-05-29 21:01:20 | Main game, project files, images and sounds |
| 2003-06-14 16:40:26 | `Unit2.dcu`, the last recompile |
| 2026 | This README, the decoded forms and the tools |

The main game existed before 29 May. It is committed at its **last-saved** time because
earlier dates for it are unknown. Images, sounds and project files have no timestamps of
their own, so they go into the same commit.

## License

Copyright (C) 2003 Cédric Bonhomme

The source code, forms, project files, bitmaps, tools and web version in this repository are free
software: you can redistribute them and/or modify them under the terms of the
**GNU General Public License** as published by the Free Software Foundation, either
version 3 of the License, or (at your option) any later version
(SPDX: `GPL-3.0-or-later`). See [`LICENSE`](LICENSE).

This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY;
without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

**Exception: the sound files in `sons/` are not covered by this license.** Several are
from Team17's *Worms* games, and `rire.wav` comes from another third-party collection.
They belong to their respective owners and are included only to keep the 2003 project
complete.
