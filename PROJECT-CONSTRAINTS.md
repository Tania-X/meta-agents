# DSH Project Constraints

> This file constrains **every project built through DSH** — plugins, tools,
> services, apps alike. It comes from one full exploration of `dsh-notify-macos`
> (26 PRs / 111 commits / 61 AI review rounds). It is not advice: it is constraints
> paid for with rework. Read it before starting, and use it on Day 0 to produce the
> one page.

---

## The root cause, in one sentence

**Design was deferred into implementation: every round of implementation redesigned,
and every redesign rebuilt the verification.**

Every symptom follows from it: more fixing than building, AI review becoming the way
to discover direction, test code approaching product code, the author's local state
leaking into the product, release engineering left to the last hours.

---

## Hard constraints

### 1. Day 0 produces a one-page interaction contract (no longer than a page)

All six items must be answered. **If one cannot be written, do not start coding.**

| Item | Requirement |
|---|---|
| Who uses it | Concrete: "me / a friend / the team" — not "users". |
| The single task | One sentence, one problem solved. More than one → cut. |
| 3–5 manual acceptance scenarios | Runnable by hand, with an unambiguous right/wrong picture. **This is the entire basis of acceptance.** |
| Explicit non-goals | Written down. The most valuable column — it stops infinite scope growth. |
| Environment facts | Process model / permission model / platform differences / packaging and install paths (see 5). |
| Release shape | How someone else installs, runs and uninstalls it (see 6). |

**Change rule**: a requirement change edits that page first, then the code. Editing
the page re-runs the 3–5 acceptance scenarios.

### 2. Requirements that cannot be verified automatically get a prototype first

Look, feel, "did the window come to my front" — these never converge in prose.
Build a standalone prototype that demonstrates only that effect (not wired into the
product, no formal tests). Align on it, then land it.

> Counter-example, tuition paid: for the pure-perception requirement "make the fade
> more obvious", we tuned parameters, ran reviews and added tests, then deleted the
> whole block — the two sides had meant different things by "obvious" from the start.

### 3. Every layer of judgement must be auto-verifiable

If it cannot be, there are exactly two legal options:

- **Change the design** so the judgement is unnecessary (preferred);
- Register it as a **manual acceptance item**, naming who tests it and when.

Never quietly add a layer of guessing — whether the user saw it, what they meant,
whether to retry. Guessed complexity buys no value, only new failure surface.

### 4. Humans own direction, AI owns implementation; review only guards defects

| Role | Owns | Does not own |
|---|---|---|
| Human | goals, trade-offs, the non-goals list, manual acceptance verdicts | line-by-line verification |
| AI | design drafts, implementation, automated verification, evidence | product direction |
| AI review | **code defects** — security, boundaries, races, API misuse | **whether the feature should exist** |

Treat review as a steering wheel and you will polish a feature that should be deleted.

### 5. Environment facts are constraints, not details

Process model; permission model (who gets prompted, who owns the grant); temp
directories and path semantics; platform differences; packaging and distribution
(architecture, signing, quarantine flags); what breaks after a restart.

> Paid for in this project: grant ownership ("the launcher"), `$TMPDIR` vs `/tmp`,
> daemons killed silently by SIGHUP/SIGPIPE, single-instance semantics, arm64 vs
> universal, download quarantine — each one reworked the day it was discovered.

### 6. "Done" means someone else installs it with one command

LICENSE, README (usage first), CHANGELOG, version, install command, uninstall path,
privacy check (credentials, absolute paths, real IDs). These are on the list from day
one, not the last two hours.

> Counter-example: the final two hours went into paying exactly these debts; the
> sentence "send it to a friend" exposed that the product had never been defined as
> something someone installs.

### 7. Verification lands on the real object, not on "I think I changed it"

Three fakes, all hit within one day:

| Fake verification | The truth | The right way |
|---|---|---|
| Changed the source → behavior changed | The patch may never have matched (Python `replace` is a silent no-op), or the artifact is stale (SwiftPM cache) | Verify the **artifact**: compare binary hashes, or make the artifact report an embedded fingerprint |
| One piece of evidence → conclusion | "A deny record exists" may be from the **previous** run; `show` does not reply, so "no reply" proves nothing | Assertions must tell fake from real: query only the log window this run produced; probe with a command that **replies**; watch the fix fail before it passes |
| `git push` succeeded → the PR is updated | You may be on another branch; `push origin HEAD` pushes **the current branch** | After pushing, check that the PR head SHA moved, and name the branch explicitly. When CI does not trigger, suspect "where did the commit actually go" |

> Corollary: any "check passed" conclusion must answer *if it were broken, how would
> this check fire?* If you cannot answer, it is not a check. The same applies to
> tools: **a check must fail loudly on its own errors** — a poller silent on API
> failure disguises "cannot query" as "all good".

---

## Danger signals (stop and redesign)

- **More fixes than features**: every new behavior is creating a new defect surface.
- Test code approaching or exceeding product code: probably scaffolding for features
  that cannot be verified.
- **The same root cause across several PRs**: the definition was never written down
  ("what counts as the user no longer needing this card" spanned 4 PRs).
- Repeated tuning of look or parameters: the requirement was never aligned.
  Prototype first.
- Review deciding direction, or code changed to pass review.
- The author's absolute paths, real IDs or private config in docs: not productized.
- You, the human, asked to do verification that could be automated; or AI reports
  "verified" with no evidence chain.

---

## Fixed actions at kickoff (copy and run)

1. Write the page (six items, constraint 1).
2. List 3–5 manual acceptance scenarios, and agree who runs them and when.
3. Write the non-goals.
4. Collect environment facts (constraint 5); put the non-negotiable ones on the page.
5. Fix the release shape: install command, version rule, minimum docs (constraint 6).
6. Only then write the first line of code.
7. After **each perceivable behavior**, run the manual acceptance pass (about three
   minutes), then continue.

---

## What to deposit

- Decisions *not* to do something, and why, are recorded with care: they outvalue
  process logs.
- Process pitfalls may be recorded too, but kept apart from decision records, so the
  docs do not turn into a war diary.
- Each retro keeps **conclusions and constraints** only — no emotion, no blow-by-blow.
