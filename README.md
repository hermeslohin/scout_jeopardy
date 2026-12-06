# Scout Jeopardy

A **Jeopardy!-style quiz game for Scouts BSA troops and Cub Scout packs**. The game board goes on a projector or TV, and each team uses a **phone as its buzzer**.

- One file (`jeopardy.py`). It needs **only Python**: nothing to install, no account, no internet.
- You write the questions in a plain text file (`questions.txt`).
- Phones join by scanning a QR code on the board. A **6-character room code** keeps strangers out. If you don't have phones, use the keyboard (**A** and **L** keys).
- Question types: normal buzz-in, **list** (partial credit), **tie-it** (knot tying with a picture), **closest wins** (number guess), a Daily Double and Final Jeopardy.
- A dancing robot mascot, **Scoutbot**, cheers for correct answers.

![The game board](docs/board.png)

![A closest-wins question after the reveal](docs/closest-wins.png)

---

## Contents

1. [Quick start (laptop + projector)](#1-quick-start-laptop--projector)
2. [Change the troop/pack number and team names](#2-change-the-troop-or-pack-number-and-team-names)
3. [Edit the questions](#3-edit-the-questions)
4. [How to play and host controls](#4-how-to-play-and-host-controls)
5. [Optional: host it on a server (Docker)](#5-optional-host-it-on-a-server-docker)
6. [Troubleshooting](#6-troubleshooting)

---

## 1. Quick start (laptop + projector)

**You need:** a laptop connected to a projector or TV, and a Wi-Fi network that the laptop **and** the phones are on.

1. **Install Python 3** (one time only).
   - Windows / Mac: download it from <https://www.python.org/downloads/>. On Windows, tick **"Add Python to PATH"** in the installer.
   - Linux: Python is usually already installed.
2. **Download this game.** On this GitHub page click the green **Code** button, then **Download ZIP**, and unzip it anywhere (your Desktop is fine).
3. **Start it.**
   - Windows: double-click `jeopardy.py`. If that doesn't work, open *Command Prompt* in the folder and type `python jeopardy.py`.
   - Mac / Linux: open *Terminal* in the folder and type `python3 jeopardy.py`.
4. The board opens in your browser. Press **F11** for full screen.
5. **Phones:** players scan the QR code on the start screen, which has the room code built in. Or they can type the address shown next to it and then enter the **room code** (6 letters/numbers, also shown at the bottom of the board). Each phone then taps its team's name. One phone per team is plenty.
6. Click **START GAME**.

Keep the black window open while you play. Closing it stops the game.

> **No phones or no Wi-Fi?** Use the keyboard as buzzers: **A** = first team, **L** = second team. With 3 or more teams, use keys **1 to 9** and **0** (team 10).

---

## 2. Change the troop or pack number and team names

The unit name and the team names (**2 to 10 teams**) are at the **top of `questions.txt`**:

```text
UNIT: Troop 649
TEAMS: Duck Inferno, The F1 Astronauts
```

Step by step:

1. Open `questions.txt` in a plain text editor (Notepad, TextEdit, VS Code). Word processors like Word can break the file.
2. Change the `UNIT:` line to your unit, for example:
   ```text
   UNIT: Pack 61
   ```
   This changes the board title (**PACK 61 JEOPARDY!**), the phone page, the browser tab titles and the mascot's name and badge (**Scoutbot 61**).
3. Change the `TEAMS:` line to your team names, **separated by commas**. You can list **2 to 10** patrols, dens or teams. All of them play at once, and each gets its own score box and phone buzzer:
   ```text
   TEAMS: Wolf Den, Bear Den
   ```
   ```text
   TEAMS: Lions, Tigers, Wolves, Bears, Webelos, Arrow of Light
   ```
4. Save the file.
5. On the board click **New game** (or close the game and start it again).

Rules:

- Keep `UNIT:` and `TEAMS:` **above the first category**.
- `TEAMS:` needs **2 to 10** names. If you list more than 10, only the first 10 are used (and the start screen shows a warning). A team name can be up to 24 characters.
- With 2 teams, the board looks like the screenshot above. With 3 to 10 teams, the score boxes get smaller so they all fit across the top of the board.
- Keyboard buzzers: with 2 teams, **A** and **L**. With 3 or more teams, keys **1 to 9** are teams 1 to 9 and **0** is team 10.
- Every time a phone scans the QR code (or types a room code), it shows **"Which patrol are you?"** and the player taps their team. Reloading the page keeps the team they picked.

![A Pack 61 game with 10 teams](docs/ten-teams.png)
- During a game, you can also click a team name on the board to rename it for that game only.

---

## 3. Edit the questions

All questions live in `questions.txt`, and pictures live in the `images/` folder. After saving your changes, click **New game** on the board to load them. You don't need to restart anything.

### The layout

```text
UNIT: Troop 649
TEAMS: Duck Inferno, The F1 Astronauts

Knots
100 | clue | answer
200 | clue | answer
300 | clue | answer
400 | clue | answer
500 | clue | answer

First Aid
100 | clue | answer
...

FINAL: Navigation
clue | answer
```

- A line **without** a `|` is a **category name**.
- Under each category, write **5 clue lines**: `value | clue | answer`.
- Use **6 categories**, each with values 100 to 500.
- Lines starting with `#` are notes and are ignored.
- Final Jeopardy goes at the bottom, after `FINAL: category name`.
- If something is wrong (a missing clue, a typo in a picture name), the start screen shows a yellow warning telling you which line.

### Question types

The game works out each question's type from its answer:

| Type | How to write it | How it plays |
|---|---|---|
| **Buzz** (normal) | `100 \| This animal sprays a terrible smell \| Skunk` | Buzzers open as soon as the clue appears. The first team to tap answers. |
| **List** (partial credit) | answer with **commas** | Both teams type their answers on their phones (or write them on paper). No buzzing and no clock. Points = value × (number right ÷ number of answers). |
| **Tie-it** (knots) | answer is just **`x`**, plus a picture | Both teams tie the knot. The host marks PASS or FAIL for each team. |
| **Closest wins** | add **`\| type=closest`**, with a **number** answer | Each team types a number on its phone. The closest team gets the points, and an exact tie pays every tied team. |

**Buzz:**

```text
100 | This small float bobs on the water and dips under when a fish bites | Bobber (float)
```

**List** (here, 4 answers: getting 3 of them right scores 3/4 of the value):

```text
300 | Write it down: What does the acronym RICE stand for? | Rest, Ice, Compression, Elevation
```

Commas inside (parentheses) don't split an answer, so `Bobber (float, cork)` counts as one answer.

**Tie-it** (answer `x`, and a picture of the knot):

```text
300 | Tie a Clove Hitch | x | image=clove-hitch.svg
```

**Closest wins:**

```text
500 | Write it down: When did Scouting start? | 1907 | type=closest
```

The board shows "✔ answered" for each team without showing the number. When you click **Reveal guesses**, it shows both numbers, the right answer and how far off each team was. Nobody loses points on this type.

**Final Jeopardy** (at the very bottom):

```text
FINAL: Navigation
This star sits almost exactly above the North Pole | Polaris (the North Star)
```

### Adding your own pictures

1. Put the picture in the `images/` folder (`.svg`, `.png`, `.jpg`, `.gif` or `.webp`). Use a simple file name: letters, numbers, `-` and `_`, no spaces.
2. Add it to the end of the clue line:
   - `image=my-picture.png` shows it **with the clue** (and the answer).
   - `answer_image=my-picture.png` shows it **only when the answer is revealed**.

```text
100 | This knot joins two ropes of the same size | Square knot | answer_image=square-knot.svg
```

---

## 4. How to play and host controls

**On the board (the host's laptop):**

- **Click a dollar amount** to open a clue, and read it out loud.
- **Buzz questions:** buzzers are **open right away**, and phones say **BUZZ NOW!** The first team to tap locks out the other team.
  - **6-second answer clock:** after a team buzzes in, the board and their phone count down from 6. At zero the board shows **TIME'S UP!** with a sound, and you still decide Correct or Wrong.
  - **Daily Double: 30 seconds** to answer, starting when the clue is shown (after the wager). A tie-it Daily Double gets the 2-minute knot clock instead.
  - **Final Jeopardy: 2 minutes** to answer, starting when you show the clue (after wagers). It stops when you reveal.
  - Closest-wins questions have no clock.
  - **✔ Correct:** the team gets the points and picks next. Scoutbot dances.
  - **✘ Wrong:** the team loses the points, and buzzing reopens for the other team.
  - **Show answer** reveals the answer. **Back to board** closes the clue, and **Put tile back** closes it without using it up.
- **List (write-it-down) questions:** a **2-minute clock** starts the moment the clue opens (board and phones count down, then **TIME'S UP!**; it stops when you click **Show patrol answers**). Each team types its answers on its phone and taps **Send answers**. They can change them until you reveal. The phone's answer box is cleared for every new question. The board shows "✔ answered" but hides the answers until you click **Show patrol answers**. Then click **Show answer**, set how many each team got right, and click **Apply scores**. Teams can also use paper.
- **Tie-it questions:** a **2-minute clock** starts the moment the clue opens (board and phones show it, then **TIME'S UP!**). Mark PASS or FAIL for each team, then click **Apply scores**.
- **Closest-wins questions:** wait for both teams to show "answered", then click **Reveal guesses**. If a team has no phone, type its number into the box on the board.
- **Daily Double:** one tile hides it. Choose the team in control, type its wager and click **Show clue**. Only that team answers (no buzzers).
- **Final Jeopardy:** each team types a wager on its phone. Click **Show clue**, the teams type their answers, then click **Lock answers & reveal**, **Reveal** each team and mark Correct or Wrong. If a team has no phone, type its wager and answer on the board.
- **Fixing a score:** hover over a score for the −100/+100 buttons, or click the score to type the right number.
- **Mascot: ON/OFF** turns the dancing robot on or off. Click the robot to make him dance any time.
- **Join QR** shows the QR code and room code again for late arrivals.
- **New game** resets the scores, reloads `questions.txt` and makes a **new room code**. Phones from the last game are asked for the new code (or can scan the QR again).
- **Keys:** **A** and **L** are keyboard buzzers for two teams (with 3 to 10 teams: **1 to 9** and **0**), and **F11** is full screen.

**On the phones:** tap the big button to buzz. For number and Final questions, type the answer and tap **Send**. Tap **switch** at the top to change teams.

---

## 5. Optional: host it on a server (Docker)

You can run the game full-time on a home server, so players can join from anywhere through your own web address (for example `https://jeopardy.example.org`).

When the environment variable **`HOST_KEY`** is set, the game runs in **hosted mode**:

- The **board asks for the host key** (a password) once. The browser then remembers it for 30 days.
- Every host action (opening clues, scoring, New game and so on) needs the key. Without it, those actions are refused.
- The phone page (`/buzz`) needs no key, but it needs the **room code** shown on the board, which changes every New game. Phones can only buzz and send answers.
- Requests are size- and rate-limited, and wrong keys and wrong room codes are slowed down.

### Setup

```sh
git clone https://github.com/<you>/scout_jeopardy.git
cd scout_jeopardy
cp jeopardy.env.example jeopardy.env     # optional: edit your settings
./deploy.sh https://jeopardy.example.org 8649
```

`deploy.sh [PUBLIC_URL] [PORT]`:

- builds the image from `Containerfile`, which runs as a non-root user,
- creates a random host key in `~/.config/scout_jeopardy/host-key.txt` the first time (readable only by you; open that file to see it). You can also write your own password into that file,
- starts the container with `--restart unless-stopped`, so it comes back after a reboot (make sure the Docker service is enabled at boot),
- mounts this folder **read-only** at `/data`. When you edit `questions.txt` or `images/`, click **New game** to load the changes, with no rebuild needed.

Run `./deploy.sh` again after you change `jeopardy.py` or the host key.

**Settings** (environment variables, or in `jeopardy.env`):

| Variable | Meaning | Default |
|---|---|---|
| `HOST_KEY` | board password. Turns on hosted mode. deploy.sh reads it from `HOST_KEY_FILE` | *(off)* |
| `PUBLIC_URL` | address shown on the board and in the QR code | `http://<LAN address>:<PORT>` |
| `PORT` | port to listen on | `8649` |
| `UNIT`, `TEAMS` | override the `UNIT:` / `TEAMS:` lines in questions.txt (`TEAMS` = 2 to 10 names, comma-separated) | *(from questions.txt)* |
| `ANSWER_SECS` | seconds to answer after buzzing in (`0` = no clock) | `6` |
| `DD_SECS` | seconds to answer a Daily Double once the clue is shown (`0` = no clock) | `30` |
| `WRITE_SECS` | seconds to write answers on a write-it-down question, from the moment it opens (`0` = no clock) | `120` |
| `FINAL_SECS` | seconds to answer Final Jeopardy once the clue is shown (`0` = no clock) | `120` |
| `TIE_SECS` | seconds to tie the knot on a tie-it question, from the moment it opens (`0` = no clock) | `120` |

> Never commit `jeopardy.env` or the host key file. Both are already listed in `.gitignore`.

### Reverse proxy

Point your HTTPS reverse proxy (Caddy, nginx, Traefik, Cloudflare Tunnel, …) at `http://<server>:8649`. **No websocket settings are needed**, because the board and phones poll with small HTTP requests five times a second. The app uses relative links, so it works behind TLS without extra settings. Health check: `GET /healthz`.

Run without Docker:

```sh
HOST_KEY='choose-a-password' PUBLIC_URL=https://jeopardy.example.org python3 jeopardy.py --no-browser
```

---

## 6. Troubleshooting

**Phones can't connect ("Can't reach the game").**
- The phones must be on the **same Wi-Fi** as the laptop, not on cellular data.
- **Guest Wi-Fi** networks (in churches, schools and libraries) often block devices from talking to each other ("client isolation"). Try a different network, or turn on your phone's **hotspot** and connect the laptop and the other phones to it.
- **Firewall:** the first time you start the game, Windows or macOS may ask to allow Python on the network. Click **Allow** (private networks). If you missed it, allow Python in the firewall settings.
- Type the address exactly as shown under the QR code, including the `:8649` port.

**The board says a clue is "(missing clue)", or shows a yellow warning.**
Each category needs exactly 5 lines in the form `value | clue | answer`, and there must be 6 categories. `UNIT:` and `TEAMS:` must be above the first category. Fix the line named in the warning, save, and click **New game**.

**The page shows as text or HTML code instead of the game.**
- Make sure you are opening the address in a **web browser** (Safari, Chrome), not a link preview inside a chat app.
- If you are using a reverse proxy, make sure it passes the `Content-Type` header through unchanged and isn't rewriting the page. The game sends `text/html; charset=utf-8`.
- Reload the page (on iPhone, pull down to refresh).

**The port is already in use.**
On a laptop, the game tries the next ports automatically (8650, 8651…). Use the address shown in the black window. In Docker, choose another port: `./deploy.sh <url> 8650`.

**A phone keeps asking for the room code.**
The code changes every time the host clicks **New game**. Type the code shown at the bottom of the board (letters are not case-sensitive), or scan the QR code again. After several wrong codes, wait a minute and try again.

**The phones don't make a sound.**
Phone browsers only play sound after the first tap. Tap the screen once after joining.

---

## License

MIT. See [LICENSE](LICENSE). The game, questions and knot pictures are free to use and change for your unit.
