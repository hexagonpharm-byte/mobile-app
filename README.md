# Claude Code Build Kit — ASP.NET Core 10 API + SQL Server + Flutter (Android)

This kit turns Claude Code into a step-by-step guide that builds the company app with you, end to end:
first a C# backend (ASP.NET Core 10, Entity Framework Core 10, SQL Server, N-Tier), then a Flutter Android app that uses it.

**You don't need to know how to code.** You do need to read what Claude explains, test what it asks you to test,
answer its questions, and approve each phase before it moves on.

> **Daily use:** open `RUNNING_GUIDE.md`. It has every prompt you need to type.

---

## 1. How it works (the big picture)

```
You type a prompt
      │
      ▼
Claude Code reads CLAUDE.md automatically (its rules)
      │
      ▼
Claude reads docs/PROGRESS.md  → finds the current phase
Claude reads docs/BUILD_GUIDE.md → the steps for that phase
      │
      ▼
Claude shows you a PLAN  ──►  you say "go"
      │
      ▼
Claude builds in small steps and checks each one
      │
      ▼
GATE: proof it works + reviewer check  ──►  you say "approved"
      │
      ▼
Git commit, PROGRESS.md updated, /clear, next phase
```

The work is split into **13 phases** (0–12). Claude can't skip a phase or start the next one without your approval.

---

## 2. What's in the kit

```
your-project/
├── README.md              ← this file: explains everything
├── RUNNING_GUIDE.md       ← the prompts to type, phase by phase
├── CLAUDE.md              ← Claude's rules (loaded automatically every session)
├── docs/
│   ├── BUILD_GUIDE.md     ← the 13 phases Claude follows
│   ├── DECISIONS.md       ← company setup questions (answered in Phase 0)
│   ├── PROGRESS.md        ← where you are (Claude updates it)
│   ├── SPEC.md            ← what to build (Claude fills it from the API docs)
│   └── api/               ← PUT THE COMPANY API DOCUMENTATION HERE
└── .claude/               ← hidden folder: keep it!
    ├── settings.json      ← safety: blocks reading keys/secrets, asks before risky commands
    ├── rules/
    │   ├── backend.md     ← C# coding rules (load only when Claude edits backend code)
    │   └── mobile.md      ← Flutter coding rules (load only when Claude edits app code)
    └── agents/
        └── reviewer.md    ← a read-only reviewer that checks each phase
```

| File | Who it's for | What it does |
|---|---|---|
| `README.md` | You | Explains the kit (you're reading it) |
| `RUNNING_GUIDE.md` | You | Prompts to copy, what to expect in each phase, what to do when stuck |
| `CLAUDE.md` | Claude | How to work with you: explain simply, plan first, prove it works, stop at each gate. Also the stack, commands, secrets rules, and known traps |
| `docs/BUILD_GUIDE.md` | Claude | Detailed steps, checks, and gates for each phase |
| `docs/DECISIONS.md` | Both | 15 questions about the company setup (hosting, login, users, reviewer...) |
| `docs/PROGRESS.md` | Both | Status of every phase and a session log, so any session can continue |
| `docs/SPEC.md` | Both | Tables, endpoints, business rules, and screens; the single source of truth |
| `.claude/settings.json` | Claude Code | Rules Claude can't break: no reading signing keys or secrets; asks you before pushing code, resetting, or deleting the database |
| `.claude/rules/*.md` | Claude | Coding standards for the backend and the app |
| `.claude/agents/reviewer.md` | Claude | A second check that can read but not edit, used at the gates |

---

## 3. The 13 phases

| # | Phase | Result |
|---|---|---|
| 0 | Kickoff | Company questions answered; hard stops checked (AI approval, API docs) |
| 1 | PC setup | All tools installed and working |
| 2 | Spec | `SPEC.md` written from the API docs and agreed |
| 3 | Backend skeleton | Empty N-Tier backend runs; API test page works |
| 4 | Database | Tables created in SQL Server from code (Code First) |
| 5 | Business layer | Business rules built, each with a test |
| 6 | API + login | Every endpoint working, login with tokens |
| 7 | Backend review | **Company developer reviews the backend** |
| 8 | App skeleton | Flutter app talks to the backend on the emulator |
| 9 | App features | Every screen built and tested on a real phone |
| 10 | Full test | Complete test script passes on a real phone |
| 11 | Security | **Company developer reviews security** |
| 12 | Release | Signed Android app + server handoff document |

Backend first, app second: the app can only be as good as the API it calls.

---

## 4. Before you start (one time)

1. **Windows 10/11 PC**, 16 GB RAM recommended, plenty of free disk space (the Android tools alone want around 60 GB).
2. **A Claude plan that includes Claude Code.**
3. **Written company approval** to use AI on this project (an email is fine). Claude stops at Phase 0 without it.
4. **The company API documentation** (PDF, text, Postman or Swagger files work best).
5. **An Android phone** for testing (with a USB cable).

## 5. Setup (about 10 minutes)

1. Create an empty folder, e.g. `C:\dev\AppName`.
2. Copy everything from this kit into it, **including the hidden `.claude` folder**.
   (In File Explorer: View → Show → Hidden items.)
3. Put the API documentation in `docs\api\`.
4. Install Claude Code (claude.com/product/claude-code), and Git for Windows if Claude Code asks for it.
5. Open the folder in Claude Code: the Claude desktop app → Code → open the folder, OR open a terminal in the folder and type `claude`.
6. Follow `RUNNING_GUIDE.md` → "Very first session".

---

## 6. Rules that protect you

1. **Never paste passwords, keys, or connection strings into the chat.** Claude gives you commands to run yourself.
2. **Never skip the company reviews** at Phase 7 and Phase 11. AI-written code needs a human developer's eyes before real users touch it.
3. **Never approve without proof.** Ask: "Show me the proof it works."
4. **Back up the Android signing key** (`.jks` file and passwords) in Phase 12, in two safe places. If it's lost, updating the app becomes very hard.
5. **New ideas go into the spec first,** not into the middle of a phase.
6. **Say yes to git commits.** They're your real undo button.

---

## 7. FAQ

**Can I write to Claude in Arabic?**
Yes. Claude replies in your language. Code and files stay in English.

**What if I don't know the answer to a question in Phase 0?**
Say so. Claude marks it "ASK COMPANY" and writes a message for you to send.

**I closed Claude Code in the middle of a phase. Did I lose my work?**
No. Files stay on disk, and `docs/PROGRESS.md` remembers where you were. Type `Continue from docs/PROGRESS.md.`

**Claude keeps failing on the same error.**
Press `Esc`, type `/clear`, then use the "goes in circles" prompt in `RUNNING_GUIDE.md`.

**The company changed the requirements.**
Paste the change to Claude and say: "Update SPEC.md with this first, then tell me which phases are affected."

**Can I change the stack (e.g. use something other than Flutter)?**
No. The stack is fixed by the company and written into `CLAUDE.md`.

**How long will it take?**
It depends on the size of the API documentation. Expect Phase 1 to take up to a day, and the backend (Phases 3–7) to be the biggest part.

---

## 8. Limits to know

- Rules in `CLAUDE.md` are followed nearly always, but not guaranteed. Only the items in `.claude/settings.json` are enforced.
- The kit can't replace a developer's review. It makes the work organized and checkable; the company reviewer makes it safe.
- Where the API will be hosted, and who sets up HTTPS, is a company decision (asked in Phase 0).
