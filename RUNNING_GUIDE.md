# Running Guide — what to type, phase by phase

Copy the prompts in the grey boxes exactly. Claude does the technical work; you approve, test, and answer questions.

---

## The daily loop

**1. Open the project folder in Claude Code.**

**2. Continue where you stopped:**
```
Continue from docs/PROGRESS.md.
```

**3. Claude shows a plan → you reply:**
```
go
```

**4. Claude finishes the phase and shows proof → you check it, then:**
```
Run the reviewer on this phase.
```
```
approved
```

**5. Claude proposes a git commit → say yes.**

**6. Start fresh for the next phase:**
```
/clear
```
Then back to step 2. Nothing is lost: progress is saved in `docs/PROGRESS.md`.

---

## Very first session (one time only)

Check that the kit loaded:
```
/context all
```
`CLAUDE.md` must appear under "Memory files". If it doesn't, the files are in the wrong folder.

Then start:
```
Start Phase 0. I'm not a developer, so explain each step simply and ask me one question at a time.
```

---

## Phase by phase: what to expect

| Phase | What Claude does | What YOU do | Done when |
|---|---|---|---|
| 0. Kickoff | Asks the 15 setup questions one by one, writes a message for the company | Answer; send the company message | All questions answered or marked ASK COMPANY |
| 1. PC setup | Checks every tool, tells you what to install | Install tools, connect your phone | Every check is green |
| 2. Spec | Reads the API docs, writes `docs/SPEC.md`, explains it simply | Confirm it matches what the company wants | You agree with the spec |
| 3. Backend skeleton | Creates the empty backend and a test page | Open the test page link, click `/health` | You see "OK" |
| 4. Database | Creates the tables from code | Run the secret command Claude gives you; check tables in SSMS | Tables visible |
| 5. Business rules | Builds the rules with tests | Read the "rule → test" list | All tests pass |
| 6. API + login | Builds every endpoint and login | Follow Claude's click-by-click test | Login works, protected calls need a token |
| 7. Backend review | Final checks, writes a review document | **Send it to the company reviewer** and bring back feedback | Company review done |
| 8. App skeleton | Creates the Flutter app, connects it to the backend | Run it on the emulator | App shows "OK" |
| 9. App features | One feature at a time | Test each on the emulator AND your real phone | Every screen works on the phone |
| 10. Full test | Writes a full test script | Run it on your phone, report failures with screenshots | Every step passes |
| 11. Security | Security checks, writes a security document | **Send it to the company reviewer** | Company review done |
| 12. Release | Prepares the server handoff and the signed app | Create and BACK UP the signing key; install the release app | App works with the real server |

---

## Prompts for common situations

| Situation | Type this |
|---|---|
| You don't understand | `Explain that again simply, like I'm not technical.` |
| Something is broken | `This is broken:` then paste the error or a screenshot |
| You want to test it yourself | `Tell me exactly what to click to test this.` |
| You doubt it's done | `Show me the proof it works.` |
| Before approving a phase | `Run the reviewer on this phase.` |
| The company replied | `The company answered:` then paste the reply, then `Update DECISIONS.md and SPEC.md.` |
| You have a new feature idea | `Add this to the open questions in SPEC.md, don't build it yet:` then your idea |
| You want a status update | `Where are we? Summarize progress in 5 lines.` |
| You're ending for the day | `Update docs/PROGRESS.md with what we did and what's next.` |

---

## When Claude goes in circles

If Claude tries the same fix twice and it still fails:

1. Press `Esc` (stops Claude immediately, work is kept).
2. Type `/clear`.
3. Type:
```
Continue from docs/PROGRESS.md. The last problem was: <describe it in one sentence>. Find the cause before changing code.
```

If a change made things worse:
```
/rewind
```
Pick the point before the bad change.

---

## Keyboard and commands

| Command | What it does |
|---|---|
| `Esc` | Stop Claude right now |
| `Esc` `Esc` or `/rewind` | Go back to an earlier point |
| `/clear` | Fresh conversation (use between phases) |
| `/rename phase-4` | Name this session |
| `/context all` | See which rule files are loaded |

---

## Never do these
- Never paste passwords, keys, or connection strings into the chat. Claude gives you commands to run yourself.
- Never skip the company review at Phase 7 and Phase 11.
- Never approve a phase without seeing proof.
- Never lose the Android signing key (`.jks` file and its passwords). Back it up in two places.
