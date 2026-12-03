# Revision Ready AI v3: Phase 1 implementation plan

**Status: a proposal for your approval. Nothing in this plan has been built.** Version 2.1 Pilot Edition and its backup are untouched. Written 2026-11-17 from `V3-INTELLIGENCE-PLAN.md` and the existing code. No installs, no network requests, no paid services were used to write it.

## 1. What Phase 1 delivers (in plain words)
Five small upgrades that make marking fairer, retests more meaningful and revision automatic, **without adding any AI service, any download or any cost**:

| # | Upgrade | What the parent sees |
|---|---|---|
| U1 | **Offline meaning-matching** | Under "Please check these answers", the app says *why* an answer might be right ("same word family as the book's word") so the parent decides faster. It never marks anything correct by itself. |
| U2 | **Verified alternative answers** | When a parent accepts "rain" for "rainfall", the app **remembers it for that fact**, so it is accepted next time and in retests. A short "Answer key" list in Progress shows and can remove them. |
| U3 | **Spaced revision schedule** | Progress shows "Due for revision" with dates, and one button starts a retest of what is due. Simple, explainable steps (2, 4, 8, 16, 32 days). |
| U4 | **Fairer retesting** | A later retest asks about the **same fact in a different question** where possible, labels weaker evidence honestly, and nudges the parent to wait until a fact is due. |
| U5 | **Optional AI, switched off** | Only the plumbing and safety checks for a future AI helper, tested with a pretend provider. No real AI, no internet code. |

**Not in Phase 1:** any real AI provider, any model download, hosting, accounts, phone mode, new question types, a new look.

## 2. This computer, measured today
| Measure | Value | Source |
|---|---|---|
| Computer | Intel Core i3-1005G1, 2 cores, 7.7 GB RAM, no graphics card | Measured |
| Memory free right now | **0.8 GB** of 7.7 GB (the computer is already busy) | Measured |
| The app's memory today | **48 MB** (100 MB private) | Measured |
| Installed size | `node_modules` 76 MB | Measured |
| Making 20 quizzes (including starting Node) | 0.3 seconds | Measured |

**Budget for v3 (limits I will test against):** app memory **150 MB or less** (three times today's, still small); **no model loaded** unless a parent turns something on; no background processes or timers; all new work runs only when a parent presses a button; the test suite stays under about 90 seconds. Anything that breaks a limit is dropped or made optional.

## 3. How we keep v2.1 safe
1. **v2.1 stays exactly where it is** (`Revision-Ready-AI`, plus the checksummed zip in `backups/`). Pilot sessions use it.
2. **v3 is built in a new folder** `Revision-Ready-AI-v3`, made by unzipping the v2.1 backup. The first thing done there is `npm test` (must show 119 passing before any change). Dependencies are reused from the existing `node_modules` by a link, so Phase 1 needs no new installation (except the optional spike in section 5, U1-B, which needs your separate approval).
3. **Progress files stay compatible.** New information goes in **new files** (`answerkey.json`) or **new fields** inside saved results. Reason: v2.1 rewrites `history.json` and would silently drop any new top-level section, so nothing new is put there. v2.1 can still open data saved by v3.
4. **Automatic safety copy:** the first time v3 opens a history file it copies it to `history.before-v3.json` in the same private folder.
5. **Feature switches:** each upgrade can be switched off in one place (`src/core/features.js`), so a faulty one can be disabled without removing code.
6. **Rollback:** delete the v3 folder; v2.1 and all saved progress are unaffected.

## 4. Rebuilder view: what to keep, change, leave alone
| Keep as it is | Change a little | Leave out for now |
|---|---|---|
| Rule-based questions grounded in the book; page quotes; parent checks; labels and evidence rules; the store, API and privacy checks; the 119 tests | `evaluate.js` (an extra "suggestion" result, never an automatic mark); `progress.js` (fact-level comparison); `followup.js`/`generate.js` (variant questions); report and Progress screens | AI providers; embeddings (until a measured spike passes); FSRS (a swap-in later behind the same interface); phone or tablet mode; splitting `app.js` |

## 5. The five upgrades in detail

### U1. Offline meaning-matching
**Principle:** the app may *suggest* that an answer could be right; **only the parent can accept it** (that becomes a verified alternative, U2). This avoids the dangerous cases (months, numbers, names) entirely.

**U1-A: rule-based closeness (no new package, ships in Phase 1).** New file `src/core/closeness.js`. It looks at the child's word and the book's word and returns a reason or nothing:
- same **word family** (rain / rainfall / rainy / raining; peninsula / peninsular; evaporate / evaporation), by shared stem or a contained word of 4+ letters plus a short list of safe endings (-ing, -ed, -ion, -ation, -ful, -ness, -ment, -ly, -al);
- **spelling variants:** north-east / northeast / north east; colour / color and a short British–American list (maybe 40 pairs, held in a small data file);
- **order and spacing** in names ("Bay Bengal" is not accepted; "Bay of Bengal" typed as "bay of bengal" already is).
- **Never suggested:** numbers, months, days, anything capitalised in the middle of the book's sentence (names), words of 3 letters or fewer, and any word that already appears in the visible part of the same question (copying).
- Output feeds the existing "Please check these answers" box as "Might be right: same word family as the book's word". It replaces today's crude "starts with the same 4 letters" test (`looksClose`).

**U1-B: tiny embedding model: a spike, decided by measurement (optional).** Idea from the research: compare the book's sentence with the sentence with the child's word substituted, using the 23 MB MiniLM model run through transformers.js. **It needs one package installed, so it is not started without your separate approval.** It would be tried in a throwaway copy and kept only if **all** of these hold on this computer:
| Gate | Limit |
|---|---|
| Added disk | 300 MB or less |
| Added memory while loaded | 200 MB or less |
| First load | 5 seconds or less (and only when the parent opens "Please check") |
| One answer | 100 milliseconds or less |
| Quality (on a labelled set of at least 100 word pairs: valid alternatives, near-miss wrong words, months, numbers, names) | Never ranks a month, number, name or the Arabian/Arabic type of near-miss as "might be right"; agrees with the labels at least 90% on valid alternatives |
If any gate fails, U1-B is dropped and U1-A stays. Even if it passes, it only changes the *order and wording* of suggestions.

**Files:** new `src/core/closeness.js`, `src/data/spelling-variants.json`; edit `src/core/report.js` (`needsCheck`), `public/app.js` (reason text). **Size:** M.
**Acceptance (all automated unless stated):**
1. A labelled set of at least 120 pairs (written for the tests: valid alternatives, near-misses, months, numbers, names, copies) gives **zero** suggestions for months, numbers, names and copies, and suggests at least 80% of the valid word-family and spelling-variant pairs.
2. No mark ever changes without a parent action (test: scoring identical with U1 on or off).
3. Existing 119 tests still pass.
4. Added memory under 5 MB, added time under 5 ms per answer (measured).

### U2. Verified alternative answers
**Behaviour:** pressing "Accept “rain” as correct" gets a second choice "…and remember it for this fact" (on by default, explained). Remembered words are applied to every later quiz and retest of the same fact, for any learner on this computer.
**Data:** new private file `answerkey.json` next to the history file: `{ obj, word, addedOn, by: "parent" }`. Facts are identified by the existing objective key (a fingerprint of the book sentence and answer). **No learner code, no name, no child's other answers.** Words are lower-case, letters and hyphens only, 2 to 40 characters; numbers are not stored. A `by` field leaves room for "teacher" later.
**Screens:** Progress gets a short "Answer key" section: each remembered word with the fact it belongs to, and **Remove**. "Delete all saved data" also clears it; there is also "Clear the answer key".
**Marking:** at quiz creation, remembered words are merged into each question's existing `accepted` list. Marking code does not change. Report shows "Accepted alternative (remembered)".
**Safety:** a wrong approval is reversible; the answer key is shown in the report only as "remembered" so it is never silent.
**Files:** new `src/server/answerkey.js` (small store, same atomic-write and OneDrive refusal as `store.js`), routes in `server.js`, merge step in `src/core/quizedit.js` or `generate.js`, small UI in `public/app.js`. **Size:** M.
**Acceptance:**
1. Accept once, restart the app, create a new quiz and a retest of the same fact: the word is accepted and labelled "remembered" (disk test).
2. Removing a word restores the old marking.
3. Nothing about a learner is written to `answerkey.json` (test searches the file for learner codes and typed answers).
4. A damaged file is set aside and the app starts empty (same as history).
5. The history API, Host and cross-site checks cover the new routes (test).

### U3. Spaced revision schedule
**Rule (a simple "boxes" ladder; easy to explain to a parent):**
| What happened (test or **later** retest only) | Next step |
|---|---|
| Missed | Box 0, due in **2 days** |
| Right, typed with no hint | Move up one box. Due in 2, 4, 8, 16, 32 days for boxes 1 to 5 |
| Right only from options or with a hint | Stay in the same box, due in half the usual time (supported recall is weaker evidence) |
| Missed again | Back to box 0 |
Practice and quick checks never move a fact. A fact in box 5 and right again is "settled for now" and leaves the list.
**Where it lives:** computed from saved results (no new storage of scores) by a pure function `buildSchedule(assessments, today)` in new `src/core/schedule.js`. To re-ask a fact later the app needs its question, so each saved test or retest now also keeps `watch`: the questions for facts still on the ladder (missed, or right on a later retest and not yet settled), capped at 60 per saved result.
**Screens:** Progress shows "Due for revision", grouped by topic, with each fact's due date, and "Start due retest" (up to 10 facts, due ones first). "Not due yet" facts can still be asked as a quick check.
**FSRS later:** `schedule.js` has one entry point (`nextDue(history of one fact)`). Swapping in FSRS (ts-fsrs) later changes only that function. It is not added now because it needs an install and more data than a pilot will produce.
**Files:** new `src/core/schedule.js`; edit `progress.js` (`watch`), `server/store.js` (sanitise `watch`), `public/app.js` (Progress). **Size:** M.
**Acceptance:**
1. A simulation test of 12 weeks of dated results moves facts through boxes exactly as the table says (at least 12 cases, including a miss after a streak and a supported-only right).
2. Practice and quick checks leave the schedule unchanged (test).
3. "Start due retest" asks only due facts, in their original form, and a retest saved afterwards updates the schedule (disk test).
4. The `watch` field cannot exceed 60 questions or smuggle other fields (store test).
5. Dashboard with 500 saved results renders in under 1 second (measured).

### U4. Fairer retesting
Problems found in the product review: a retest repeats the *same* question right after the report showed the answer.
**Changes:**
1. **Same fact, different question (variant).** A fact is identified by its book sentence; today's objective is sentence + hidden word. A retest of a typed missing-word fact asks for **a different word in the same sentence**, or the same fact from its restating sentence (the "Time To Recall" box) when one exists. Comparison is made **at fact level** and only at the same support level. Chosen with the same word-selection rules, avoiding the old answer.
2. **Honest labels:** "different question about the same fact" (stronger evidence) or "same question again" (weaker; used when a sentence has no second good word), shown in the retest report and Progress. A fact counts as **"Recalled without help"** only if the later retest was at least 2 days after the test and unassisted; it is marked **"stronger evidence"** if a variant was used or the gap was 7 days or more.
3. **Do not retest too early:** each retest button shows "due in 3 days" if the fact is not due; the parent can still run a quick check (kept apart, as now).
4. **Wording:** the existing "right again / now right" wording stays; the report adds one line: "Two or three right answers do not show a fact is learned."
**Files:** edit `src/core/followup.js` and `generate.js` (variant builder reusing `scoreCandidates`), `progress.js` (`factKey`, fact-level compare), `report`/`app.js` wording. **Size:** L (the biggest part).
**Acceptance:**
1. On the checked real-chapter text and the synthetic book, a variant exists for at least 60% of typed facts (measured; the rest fall back to "same question again" and say so).
2. A variant never has the old hidden word as its answer, and every variant is a sentence from the book (existing "no invented facts" test, extended).
3. Comparison counts a variant retest and a same-question retest in separate groups (test).
4. Quick checks and practice still never count as progress (existing tests).
5. In the browser: test, then a later retest (dates set in the test data) shows the new labels.

### U5. Optional future AI integration: plumbing only
**Built:** `src/ai/provider.js` with one contract (generate questions, judge an answer, explain a miss, suggest a misconception): plain data in, plain data out, every item carrying **sentence numbers and a quote**. Two providers only: **`none`** (default; returns "not available") and **`fake`** (canned answers for tests). Also:
- `redact()` to strip names, learner codes and file names before anything could be sent;
- `verifyGrounded(output, material)`: rejects any output whose quote is not found word for word in the book;
- an `ai.enabled=false` setting, a per-upload consent text (shown in tests, not in screens yet), and a monthly budget guard that refuses calls over a limit (tested with the fake provider).
**Deliberately not built:** a real provider, an API key field, any `fetch` to the internet, any model runner.
**Files:** new `src/ai/` (3 small files), `src/core/features.js`. **Size:** S to M.
**Acceptance:**
1. With AI off (default), a test proves **no code path can reach a non-local address** (the source contains no outbound web addresses or network calls other than the app's own server; checked by a test that scans the source).
2. `verifyGrounded` rejects at least 20 invented or altered quotes and accepts exact ones (fixtures).
3. `redact` removes names from test text, learner codes and file names.
4. The app behaves identically to v2.1 when AI is off (existing tests plus a new switch test).

## 6. Order of work, checkpoints and test targets
| Step | Work | Output | Check before moving on |
|---|---|---|---|
| M0 | Create the v3 folder from the v2.1 zip, link existing dependencies | `Revision-Ready-AI-v3` | 119 of 119 pass; memory and speed measured again |
| M1 | U5 plumbing and the "no outside connection" test | `src/ai/`, `features.js` | Tests pass; app identical when off |
| M2 | U2 verified alternatives (answer key) | `answerkey.js`, routes, UI | Acceptance 1 to 5 |
| M3 | U1-A closeness suggestions | `closeness.js` | Labelled-set results recorded |
| M4 | U3 schedule and "Due for revision" | `schedule.js`, Progress | Simulation tests; browser walk-through |
| M5 | U4 variants and fair labels | `followup.js`, `generate.js`, `progress.js` | Variant coverage measured; browser walk-through |
| M6 | Docs, `V3-TEST-RESULTS.md`, a v3.0-alpha backup and checksum | docs, zip | All gates below met |
**Estimated new tests:** about 55 (answer key 10, closeness 12 plus the 120-pair set, schedule 14, variants 10, AI plumbing 9). **Target:** 119 old + new, all passing. After each step the full test suite and a short browser check are run, and the handover and issues files updated (as in earlier stages).
**Stop points for your approval:** after M0 (folder created), after M3 (before schedule work), and before any optional spike.

## 7. Verification plan (how each claim will be proved)
| Claim | Evidence |
|---|---|
| v2.1 untouched | Checksum of the backup zip and a file-by-file comparison of the v2.1 folder before and after |
| Nothing marks itself | A scoring test with U1 on and off gives identical scores and marks |
| Remembered answers persist | Disk test across a fresh store object and a fresh server |
| No learner data in the answer key | Test searches the file for codes and typed answers |
| Schedule is right | Dated simulation tests; one hand-checked example in the handover |
| Retests are fairer | Variant coverage figure; comparison groups tested; wording checked in the browser |
| No outside connections | Source-scan test; server still bound to 127.0.0.1; Host and cross-site tests extended to new routes |
| Fits this computer | Measured memory (150 MB cap), speed and install size, recorded in `V3-TEST-RESULTS.md` |
| Parent comprehension | Not testable by me: added to the pilot feedback form (items on "Answer key" and "Due for revision") |

## 8. Risks and how they are handled
| Risk | Handling |
|---|---|
| A parent accepts a wrong alternative | Reversible Answer key; shown as "remembered"; never silent |
| Closeness rules suggest something misleading | Suggestions only; excluded classes (months, numbers, names); measured on a labelled set |
| The ladder is too rigid | Explainable now; one function to swap for FSRS later; parents can always do a quick check |
| Variants are less natural than the original | Fall back to the original question and say "same question again (weaker evidence)" |
| New data breaks v2.1 files | New fields and files only; automatic copy `history.before-v3.json` |
| The computer runs out of memory | 150 MB cap; no models loaded; nothing runs unless a button is pressed; spike has hard gates |
| Scope grows | The list in section 1 is the whole of Phase 1; anything else waits for a new plan |

## 9. What I need you to decide
1. **Approve this scope** (U1-A, U2, U3, U4, U5 plumbing) and the order in section 6?
2. **Approve creating the v3 folder** from the v2.1 backup (M0), leaving v2.1 as the pilot version?
3. **Leaving out the embedding model (U1-B) for now**, to be considered only after the pilot shows rule-based suggestions are not enough? (It would need one install and your separate approval.)
4. **Boxes ladder now, FSRS later**: agreed?
5. **Remember accepted alternatives for all learners on this computer** (not per child): agreed? (An accepted word is about the book fact, not the child.)

## 10. Assumptions and unknowns
- The 2/4/8/16/32-day ladder is a reasonable starting point (assumption; not tested on children). It is configurable in one place.
- 60% variant coverage is a guess; M5 measures the real figure and the plan accepts a lower figure if the fallback is clearly labelled.
- Memory limits were set with the computer 0.8 GB free at the moment; results will vary with what else is open.
- I have not checked whether the pilot will have real parents' overrides to learn from; the labelled set for U1-A is synthetic plus whatever the pilot provides.


---

## Approval and changes (added 2026-11-17)

**Approved by the owner on 2026-11-17** with these conditions: independent v3 folder; v2.1 and its verified backup preserved; v3 learner data kept apart; rule-based suggestions confirmed by a parent; approved alternatives saved by source fact; the 2, 4, 8, 16, 32-day schedule; fairer retests with equivalent questions; optional AI as a clearly labelled MOCK only; no embedding model and no FSRS; 150 MB memory target measured; 119 existing tests preserved; no curl, no paid APIs, no unnecessary installs, no antivirus or global changes.

### Section 9, decision by decision
| # | Decision | Status |
|---|---|---|
| 1 | Approve scope and order (U1-A, U2, U3, U4, U5 plumbing) | Covered by the approval |
| 2 | Create the v3 folder from the v2.1 backup | Covered ("independent Version 3 folder") |
| 3 | Leave out the embedding model (U1-B) | Covered ("no embedding models") |
| 4 | Boxes ladder now, FSRS later | Covered (2/4/8/16/32 and "no FSRS") |
| 5 | Remember accepted alternatives for all learners on this computer, by fact | Covered ("saved by source fact") |

### Not covered by the approval: decided by the developer, please confirm
1. **Dependencies were copied** (76 MB `node_modules`) from v2.1 instead of linked, so deleting either folder cannot break the other. Costs 76 MB of disk (and OneDrive sync) twice.
2. **Port 3310 and data folder `RevisionReadyAI-v3`** (v2.1 keeps 3210 and `RevisionReadyAI`). v2.1 history is **not** imported; v3 starts empty. The plan's `history.before-v3.json` copy is unnecessary for the same reason.
3. **The v3 folder is inside OneDrive** (like v2.1). Saved data is not (it is refused there).
4. **Version name** `3.0.0-alpha.1`; a dated source backup is made next to the code.
5. **Stop points** after M0 and M3 were passed without waiting, because the approval asked for the whole of Phase 1 and incremental verification. Each step's tests were run before the next began.
6. **"Equivalent" retest questions** means same fact and same kind of help, not a measured difficulty. Said on screen as "different question about the same fact".
7. **Spelling pairs** are a JavaScript file (`src/core/spelling-variants.js`), not JSON, so the browser can load it from the same place as the other rules.
8. **The answer key stores** the book's answer word and the topic name beside each remembered word (for the Progress list). That is book text, not learner data, but it is a small extract of the book.
9. **A schedule on facts, not objectives**: a different hidden word in the same sentence is the same fact.
10. The **parent guide, pilot forms, pilot protocol** were not rewritten for v3.
11. **OCR memory** (about 331 MB for a few seconds) exceeds 150 MB; unchanged from v2.1, logged, not fixed.
12. The owner must click **Block** on any leftover antivirus prompt for the earlier curl research; nothing in v3 or its tests uses curl.
