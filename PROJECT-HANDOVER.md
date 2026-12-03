# Revision Ready AI v3.0.0-alpha.1: handover (read this first)

This folder (`Revision-Ready-AI-v3`) is the Version 3 work. It was made on 2026-11-17 from the verified v2.1 backup. The folder `Revision-Ready-AI` (v2.1 Pilot Edition) and its backup zip were not changed. v3 uses its own port (3310) and its own data folder (`%LOCALAPPDATA%\RevisionReadyAI-v3`), so the two can never mix learner data.

## What Phase 1 added (all rules, no AI, no new packages)
| Upgrade | Files | One-line behaviour |
|---|---|---|
| U1 "Might be right" | `src/core/closeness.js`, `spelling-variants.js`, `report.js` | Suggests word-family or spelling variants in the "Please check" box. Never changes a mark. Never months, numbers, names, copies. |
| U2 Answer key | `src/core/answerkey.js`, `src/server/answerkey.js`, routes in `server.js`, `app.js` | "Accept and remember" keeps an approved word by book fact. File `answerkey.json`. Remove, Clear, cleared by Delete all. |
| U3 Schedule | `src/core/schedule.js`, `progress.js` (`watch`), `store.js` | Ladder 2/4/8/16/32 days. `nextDue()` is the only place the rule lives (swap it to try FSRS later). Progress: "Due for revision", "Start due retest". |
| U4 Fairer retests | `src/core/retest.js`, `generate.js` (`otherWordQuestion`, `restatedQuestion`), `progress.js` (`factKey`, `evidence`, fact-level compare) | A different question about the same fact when possible; else "same question again (weaker evidence)". |
| U5 AI plumbing | `src/ai/*`, `src/core/features.js` | AI off. MOCK provider only. Redaction, quote checking, consent and budget guard. No network code (a test scans the source). |

## Decisions you should know about
- **A "fact" is a book sentence.** Another hidden word in the same sentence, or the same answer in a restating sentence, is the same fact. Schedule and comparison work per fact. Results saved by v2.1 have no fact code and are still compared by their old objective code.
- **The ladder:** miss, rung 1 (2 days). Unaided right, up a rung (4, 8, 16, 32). Right only from options or hint: stay, half the wait (never under 2 days). Unaided right at rung 5: "settled for now". Right on the first test and never missed: not scheduled. Only tests and later retests (2 or more days) count.
- **Remembered words are not copied into saved questions**, so removing a word from the answer key really removes it.
- **Retest questions need no PDF.** The restating sentence is kept (`alsoStated`) when a quiz is made, because a retest has no book in memory.
- `watch` (at most 60 questions per saved result) keeps questions answered right that are still on the ladder.

## Files and numbers
- Tests: `npm test` runs 201 tests (119 from v2.1 unchanged and passing, 82 new). Record and measurements: `V3-TEST-RESULTS.md`.
- Memory: peak 134 MB private / 98 MB working set for the app on the standard workload (target 150 MB, same as v2.1). Photographed PDFs peak at about 331 MB for a few seconds with the Windows reader's helper process (unchanged from v2.1; see `ISSUES.md`).

## What is not done or not decided
- Embedding model and FSRS: not built, by decision. Real AI provider: not built, by decision.
- Parent quick-start guide, pilot forms and the pilot protocol still describe v2.1.
- No real child or parent has used v3. Wording of "Due for revision", "Answer key" and "stronger evidence" is untested with parents (add to the pilot feedback form).
- Stop points in the plan (after M0 and after M3) were passed in one run because the approval asked for the whole of Phase 1 to be built and verified step by step.

---

# Earlier handover (v2.1 and before)

# Revision Ready AI — Project Handover (Stage 1 prototype)

## What it is
A local web app for parents of children aged 9–14. Upload a study PDF, pick question count and difficulty, the child takes a quiz made from that PDF, and the parent gets a learning-gap report with lines to re-read and a targeted practice quiz.

- Riskiest assumption being tested: a quiz made automatically from a parent's own PDF is good enough to show where a child needs practice.
- Core action: PDF in, gap report out, in about two minutes of parent time.

## How to start it on Windows
1. Open PowerShell in this folder.
2. First time only: `npm install`
3. Start: `npm start`
4. Open `http://localhost:3310` in a browser (this is the v3 port; v2.1 uses 3210).
5. Stop with Ctrl+C. If the port is busy: `$env:PORT = 3311; npm start`

Tests: `npm test`. Rebuild the sample PDF: `npm run make-sample`.

`Start-Revision-Ready.cmd` is a double-click launcher. **It has not been verified** (see "Not tested").

## What is real, what is rules, what is AI
| Part | Kind |
|---|---|
| Reading text from the PDF (pdf.js, runs locally) | Real |
| Finding topics from headings (font size, bold, numbering) | Deterministic rules |
| Questions: a sentence from the PDF with one key word hidden | Deterministic rules |
| Marking: compare the answer with the hidden word; near-miss spelling flagged | Deterministic rules |
| Gap report and re-read suggestions (quoted from the PDF) | Deterministic rules |
| Reading words from photographed or scanned pages (OCR) | **Genuine machine reading.** Uses the OCR built into Windows, which is a machine-learned recogniser from Microsoft running on this computer. It makes mistakes, so a parent must check the text first. |
| Cleaning OCR output (dropping map labels, captions, footers; flagging cut-off lines; finding headings) | Deterministic rules |
| Parent review and editing of the text | Done by the parent; nothing automatic |
| Genuine AI for questions, marking or the report | **None.** Questions, marking and the report still use fixed rules only. The only trained model in the app is the Windows OCR reader. |
| Simulated | Nothing is faked in the app. The "child" in the automated tests is simulated. |

Nothing is sent to the internet and nothing is kept; a refresh clears everything. For photographed PDFs the page pictures are written to a private temporary folder while Windows reads them and removed straight afterwards (checked: none left behind). No names or personal details are collected.

## Layout
- `src/core/` — shared logic, runs in browser and tests: `text.js`, `structure.js` (lines to topics), `generate.js` (questions), `evaluate.js` (marking), `report.js`, `rng.js`
- `src/server/` — `server.js` (static files + `POST /api/extract`), `extract-pdf.js`, `start.js`
- `public/` — `index.html`, `styles.css`, `app.js`
- `scripts/` — synthetic sample PDF maker; `samples/` — the sample PDF
- `src/server/layout.js` — reading order for one and two columns
- `src/server/ocr-windows.js` + `windows-ocr.ps1` — the OCR engine (Windows built-in). To use another engine, write a module with the same `recognisePages(images)` shape.
- `src/server/ocr-layout.js` — cleaning rules for photographed pages
- `src/core/review.js` — the parent's editable copy of the text
- `samples/sample-photo-page.pdf` — synthetic picture-only PDF for trying the OCR route
- `src/server/wordcheck.js` — doubtful-word check (offline word list)
- `src/server/image-quality.js` — blur measurement
- `src/core/understand.js` — word meaning, matching, true/false and reason questions
- `src/core/explain.js` — explanations for missed answers, from the book's text
- `src/core/followup.js` — follow-up questions, practice quiz, miss labels
- `src/core/progress.js`, `src/server/store.js` — saved progress, retest comparison, local file
- `src/core/quizedit.js` — remove / replace a question before the quiz
- `Start-Revision-Ready.cmd`, `Stop-Revision-Ready.cmd`, `PARENT-QUICK-START.html` — start, stop and the one-page guide
- `tests/` — 119 tests
- `STAGE-2-PLAN.md` — proposed next stage, awaiting approval

## Photographed and scanned pages (OCR) — added after the real textbook test

**How it works for a parent:** upload the PDF as before. If it holds pictures instead of text, the app reads the words with OCR (about 6 seconds for 4 pages here) and opens a "Check the text" screen. Each topic has a name box and its sentences, one per line. Lines that look damaged start with `??` and are left out of quizzes unless the parent fixes them and deletes the `??`. The same screen is available for ordinary PDFs through "Edit the text".

**Result on the real chapter** (`India_Location_and_Climate_Class5_Textbook.pdf`, 4 phone photos), run through the app's own code and compared with the page images by eye:

| Check | Result |
|---|---|
| 1. Text extraction | Works. 73 sentences read. Most body text is correct, including "loo" (misread as "100" in the earlier lower-resolution experiment). Still wrong: page 1 where the photo cuts off the left edge, the curved lines at the top of page 2, and small slips such as "fadu" for "Nadu", "middleof", "Mayor June". |
| 2. Heading and paragraph order | Pages 2, 3 and 4 are in the right order, including the two columns. The top of page 1 (two short columns above a map) is jumbled, and OCR missed one line there entirely. |
| 3. Important concepts | Covered: neighbours, Palk Strait, the three seasons, summer, winter, monsoon, the recall list and the word list. Largely lost unless the parent retypes it: the size, distance and coastline facts on page 1. |
| 4. Topic classification | 8 topics: 5 real headings found (India and its Neighbours, Climate of India, Summer, Winter, Monsoon), plus Introduction, the recall box and the word list. "Location and Extent" was missed. Two names were misread ("Sununer", "Time To 0") and need fixing on the review screen. 35 map labels, captions and footers were correctly left out (the earlier naive experiment made 16 false topics). |
| 5–6. Ten questions (easy, seed 1) | All 10 answers match the book. 9 read cleanly; 1 contains a misread word ("Tamil fadu"). Wrong options are plausible for most (months with months, countries with countries). This was before any parent correction. |
| Damage flagging | 17 sentences flagged `??`, nearly all on page 1 and the right edge of page 2. Two jumbled sentences at the top of page 1 were not flagged. |

This is one chapter. It does not show how OCR behaves on other books, handwriting, poor light or other languages.

**Not yet done by a human:** uploading this PDF through the real file picker, and reading the review screen against the printed book.
- `scripts/audit-questions.mjs` — question-quality audit (`npm run audit -- "C:\path\to\file.pdf" --list`)
- To add a real AI generator later: write a module with the same `generateQuiz(material, options)` shape as `src/core/generate.js`.

## v2.1 Pilot Edition — frozen 2026-11-17
No application features were changed to make this release. Added: `VERSION.md` (what is in it, requirements, exact dependencies, what the backup contains and omits), `TEST-RESULTS.md` (119 of 119, per file and every test name, from a real run), `RECOVERY-GUIDE.md`, `pilot/` (supervised pilot protocol, parent feedback form, teacher assessment-quality checklist; each prints cleanly), and a dated source backup in `backups/` with a checksum and file list. `package.json` and `package-lock.json` now say version 2.1.0. Saved learner progress lives outside the project and is never part of the backup.

## Stage 3A — Pilot readiness (verified)
Answers the blockers in `PRODUCT-READINESS.md`. 119 automated tests pass (105 + 14 new in `tests/stage3a.test.js`, plus 1 updated test).

1. **One-click start.** `Start-Revision-Ready.cmd` now checks Node (22.13 or newer) with a plain-English message if missing, installs the PDF reader once, does not start a second copy (it just opens the browser), and opens the browser. `Stop-Revision-Ready.cmd` stops only the Node process running this app's `start.js` on its port ("nothing was stopped" if something else owns the port; "not running" if idle). **Verified by running both exactly as a double-click would (hidden window, full path):** started, page served, listening only on 127.0.0.1, second launch detected, stop worked, stop when idle worked. The earlier "launcher failed" result was a fault in my test (the file was run by name from the wrong folder), not the launcher. Not exercised: the automatic opening of the web browser (switched off in the check so it would not open your browser); the command is unchanged from before.
2. **Privacy and security.** The server answers only requests addressed to `localhost`, `127.0.0.1` or `[::1]` (blocks DNS rebinding; a foreign `Host` gets 403 on every page and API, checked live), refuses any change request carrying an `Origin` from another website (now including PDF uploads), and listens on 127.0.0.1 only (one `HOST` constant, tested). The saved book label is no longer taken from the file name: the report's save card shows an editable "Label for this book" defaulting to the PDF's own title or "Study notes", with a reminder not to use a child's name. Checked in the browser with a file named `Riya_Sharma_science_notes.pdf`: the name appears nowhere in the saved file. Learner codes unchanged.
3. **Parent question control.** The "ready" screen is now "Check the quiz before you start": every question with its answer, page, topic and kind; **Remove** (any question; removing a "ask again about a missed fact" question says that fact will not be asked) and **Replace** (another question from the same checked notes: a new sentence, the same topic and kind when possible; never damaged lines; not offered for missed-fact follow-ups or retests, which have no notes to draw on); a one-line summary ("You removed 1 and replaced 1"); and the start button shows the final count. Checked in the browser: replace changed question 1, remove changed the count 5 → 4, focus returned to the list heading, the button read "Start the quiz (4 questions)".
4. **Fairer assessments.** True/false and matching no longer use places that overlap ("north" with "north-east"): only places that cannot both be true are used, a fact with no clear alternative is skipped, and the prompt says "According to the book, true or false?". On a chapter whose directions are all north / north-west / north-east this removes matching and some true/false questions; that is the intended cost. A retest less than **2 days** after its test is a **quick check**: kept apart, labelled "short-term memory, not progress", never changes "where things stand". Only a retest 2 or more days later counts, and says how many days later it was. Wording says "right again" for quick checks, and "one retest is a pointer, not proof" for later ones. Still the identical question is asked (see ISSUES).
5. **Parent guide.** `PARENT-QUICK-START.html`: one printable A4 page (checked: prints to 1 page) that also opens by double-click, linked from the app footer and served at `/parent-quick-start.html` with its own tight security rule. Covers start, stop, upload, checking photographed text, setup, checking the quiz, handing over, the report, practice and retest timing, what the report cannot tell, and privacy.

**Not done / limits:** the child still needs the parent's computer (no phone mode, by design for now); photographed text still needs a manual check whose time is unmeasured; retests repeat the same question; the guide and wording have not been tried by a parent; Windows only.

## Stage 2 — Priority 6: saved progress, retests and comparison (verified)
New: `src/core/progress.js` (comparison rules), `src/server/store.js` (local file), history API in `server.js`, a "Progress" button in the header, a "Save to progress" card in every report, and a Progress dashboard.

**Privacy.** Data lives in `%LOCALAPPDATA%/RevisionReadyAI-v3/history.json` (on this computer, **not** in OneDrive; a OneDrive folder is refused). Saved: an anonymous learner code made by the app (like LRN-7F3K), date, book title, topics, question types, scores, and the questions that were missed (so they can be asked again). Not saved: names, the child's typed answers, files, page photos. Nothing leaves the computer. Changes through the API need a same-site request with a special header, so another website cannot save or delete anything. A damaged file is set aside, not deleted. Deleting: one result, all of a learner's results, a learner, or everything, each with "Yes, delete / Cancel".

**Three kinds of result, kept apart.** *Test* (an ordinary quiz), *Retest* (the missed questions asked again in exactly the same form, from the saved copy; no PDF needed) and *Practice*. Practice is listed separately and never counts as progress.

**Honest comparison.** Each question has an objective code (fingerprint of the book sentence and answer) and a support level: typed with no hint, typed with a hint, or chosen from options. A retest is compared with its test only for the same objective at the same support level; anything else is reported as "not compared". Groups with fewer than 3 comparable questions show counts only ("too few to judge"). The retest card shows how many missed facts are now right, split into Recall and Understanding, says how many right answers came from options or hints ("recognition with support, not recall without help"), and warns that a retest soon after a test can reflect short-term memory.

**Dashboard.** Per learner: where things stand (latest test or retest per fact; Recall and Understanding; per topic), saved tests and retests with scores and the comparison, practice listed apart, and the data controls. Labels: **Recalled without help** (typed, no hint), **Recognised with support** (options or hint; may be a guess), **Possible spelling error**, **Needs further revision**. Nothing says "mastered".

**Tested:** 105 automated tests pass (92 + 13 new: codes and levels, no typed answers saved, comparison rules, the 3-question rule, practice excluded from progress, options never counted as recall, OneDrive refusal, save → reopen → retest → compare → replace → delete → clear → remove on disk, unknown fields dropped, bad input refused, damaged file recovered, simultaneous saves, API refusing cross-site and header-less changes). In the browser at phone width (separate copy on a temporary folder): made a code; saved a test (6/10) with no typed answers on disk; retested its 4 missed facts (same typed form; 3 right, 1 still missed; comparison shown; saved); saved a practice quiz (listed apart; "where things stand" counted 10 facts, not 18); delete asks first, Cancel keeps the result, then deleted one result, cleared a learner's results, removed the learner; no overflow. **Defect found and fixed in my own tests:** the API test was writing to the real progress folder; tests now use one temporary folder and assert it (checked: running all tests no longer creates the real folder).

**Limits:** retests are same-form only (a fact first missed by typing is typed again, stricter than the practice follow-up); an immediate retest shows short-term memory; the dashboard has not been tried by a parent; no charts over time; the book is identified by its title, so a renamed file counts as a different book; saved questions contain the book's own sentences, kept locally; the Understanding comparison needs at least 3 comparable questions and this chapter gives few; codes are not tied to any child, so the parent must remember which is whose; no backup or export.

## Stage 2 — Priority 5: follow-up questions and targeted practice (verified)
New file `src/core/followup.js` (fixed rules, no AI); `choiceVersion` added in `generate.js`. "Practise the missed facts" (replaces "Practise the weak topics") builds a practice quiz that starts with **every** missed fact asked again, then fresh questions from the weak topics up to the usual length (never fewer than the number of misses).
- A missed **typed** question comes back as "choose the word" about the same fact; if the book states the fact in a second sentence (e.g. the "Time To Recall" box) that sentence is used. A missed **choice, matching, true/false, meaning or reason** question is asked again with reshuffled options.
- The first report says, per miss, "Likely spelling only" (typed answer close to the right word) or "Practise to find out why".
- The practice report adds "Another go" per question and a summary: **Possible spelling error**, **Recognised with support**, **Needs further revision**, **Right with support (may be a guess)** (retried choice question), **Right on the second try** (a name or month that could not be turned into fair options is typed again). The report says one more try points the way and does not prove what the child knows.
- Quiz screen shows "· another go" on follow-ups.

**Also fixed:** half of a name ("Lanka", "Strait") is no longer offered as a wrong option beside a one-word answer (seen on the real chapter in a practice question).

**Tested:** 92 automated tests pass (83 + 9 new: spelling-versus-open, every missed fact present in practice over 20 seeds, typed → choose-the-word, restated sentence used, practice longer than requested when misses are many, no repeated sentence, outcome labels and parent overrides, name halves, practice on a whole book). On the checked real chapter, 40 quizzes where the child missed everything: 400 of 400 misses covered; of 240 typed misses 237 became choose-the-word and 3 fell back to typing; 30 used a different sentence of the book. In the browser at phone width: first report labelled misses; practice started with 2 follow-ups plus 6 fresh; after answering one right and one wrong the report showed "Recognised but not recalled: 1" and "Not known: 1"; no errors.

**Limits:** one extra try per fact is thin evidence; a retried choice question can be a lucky guess; "likely spelling" is a similarity rule, not a diagnosis; follow-ups happen only when the parent starts practice; nothing is saved between sessions yet (Priority 6).

## Stage 2 — Priority 4: explanations from the book (verified)
New file `src/core/explain.js` (fixed rules, no AI). In the report, every missed or partly right answer has an open "What the book says" box with:
- **Right answer.**
- **The book's sentence(s), quoted exactly**, marked "From the book · page N".
- **A reason, only if the book gives one**: in the same sentence ("Reason (in the sentence above): it is surrounded by sea"), or in a sentence right next to it about the same thing (shown as "A nearby sentence in the book that may explain it", because that link is a guess).
- **The book's own word-list meaning** of the answer or a key word, quoted.
- **"In simpler words"** (dashed line): only for reason, matching and true/false questions, built only from pieces of the quoted sentences (for matching, just the pairs that were wrong).
- **"The book states this fact but does not explain why."** when there is no reason. Not shown for word-list definitions.
- **"Revise: “term” in Topic (page N)"** and a **"Show page N photo"** button when the page was photographed.
Damaged (`??`) lines are never quoted; if the source sentence was removed during checking, it says so.

**Tested:** 83 automated tests pass (75 + 8 new: quotes are the book's exact words across 15 mixed quizzes, same-sentence and nearby reasons, an unrelated neighbour is not offered, "no reason" stated honestly, word meanings, simpler-words from book pieces only, definitions, removed sentences). On the checked real chapter (64 distinct questions): 1 had a reason in the book, 5 had a word-list meaning, 4 had a restatement, 55 correctly said the book gives no reason, 0 nearby-sentence links. In the browser at phone width: 7 explanation boxes for 7 missed answers on a synthetic text PDF; 5 boxes with working "Show page 1 photo" on the photographed sample; no console errors. Defect fixed while testing: definitions were wrongly described as unexplained facts.

**Limits:** this chapter rarely gives reasons, so most explanations are the quoted sentence plus "does not explain why"; "Revise" can name a weak word when the hidden word was weak (e.g. "remains"); the nearby-reason rule is a word-overlap guess; explanations are shown to the parent in the report, not to the child during the quiz.

## Stage 2 — Priority 3: other question types from the book (verified)
New file `src/core/understand.js` (fixed rules, no AI). Setup now has "Question types: Mixed / Missing words only" (Mixed is the default). In a Mixed quiz up to 4 in 10 questions are of these types, only where the book supports them:

| Type | Built from | Labelled |
|---|---|---|
| Word meaning ("What does “Peninsula” mean?") | the book's "term – meaning" word list | Recall |
| Matching (item → place) | parallel list sentences ("China, Bhutan and Nepal in the north.") | Recall |
| True or false | the same lists; a false statement swaps in another place from the same list, so it is false according to the book | Recall |
| Which reason does the book give? | sentences with "because", "as it/they/the", "due to" | Understanding |

Labels follow what is checked, not the format: only "which reason" links ideas (cause and effect); picking a definition, a match or a true/false fact is remembering the book. Every question shows its type, label and page in the parent preview and report. The report shows "Recall: x of y · Understanding: x of y". A sentence used for one question is not reused in the same quiz. Damaged (`??`) lines are never used. Choice questions are marked exactly and never need a manual check; typed questions keep alternative answers and "Please check". Matching counts as correct only when every pair is right; the report shows how many pairs were right.

**Tested:** 75 automated tests pass (71 + 4 new). On the checked real chapter the rules found 3 reason, 4 meaning, 1 matching and 3 true/false questions, all with answers matching the book; a sample 10-question quiz had 4 such questions, 2 of them Understanding. In the browser at phone width with a synthetic text PDF: preview labels shown, matching selects labelled by item, a partly wrong matching answer marked incorrect with pairs listed, Recall/Understanding split shown, no console errors. Defects fixed while testing: a trailing space in reason options; "flows – slowly – to the sea" misread as a word-list entry.

**Limits:** reason questions test recognising the book's reason, not explaining it; true/false and matching need list sentences in a simple "X and Y in the north" shape; word meanings need at least 3 entries, reasons at least 3 sentences; wrong reason options can occasionally be partly true in the real world (the question asks which reason the book gives); the synthetic sample notes have too few of these patterns, so they give missing-word questions only. Not tested with a real child or teacher.

## Stage 2 — Priority 2: better question selection and fairer marking (verified)

**What changed for the parent and child**
- Whole names are hidden together: "_____ is our nearest neighbour in the sea → Sri Lanka", "The _____ passes through the middle of India → Tropic of Cancer". No more "Sri _____". Multiple-choice options for a name are other names from the book; the typing hint says "2 words".
- When it is unclear where a name begins (a sentence starting "Earlier Indira Point…"), no part of it is hidden.
- The same fact is asked only once per quiz, even when the book restates it in a recall box, and an answer spelt two ways in the book ("Afganistan" / "Afghanistan") counts as one answer.
- Wrong options are fairer: months only appear with months, a near-copy of the answer is never an option, and the chapter's own subject ("India") is not offered.
- **Alternative answers:** in "For parents: preview the questions and answers", each typed question has an "Also accept" box. In the report, a refused typed answer has an "Accept “…” as correct" button. Accepted alternatives are marked "Accepted alternative" and counted in "How this was marked".
- **Please check these answers:** a box at the top of the report lists marks the rules are unsure about (possible spelling slips, and refused answers that start like the book's word, such as "rain" for "rainfall"). The parent decides each with one tap.
- **No verdict from too few questions:** with fewer than 3 questions on a topic the label is "Missed so far" or "No misses so far", in grey. "Recalled well / Partly recalled / Needs practice" appear only with 3 or more.

**Tested:** 71 automated tests pass (63 + 8 new: whole names, unclear names, name options and hints, repeated facts and spellings, option kinds, approved alternatives, the "please check" list, and the evidence labels). On the checked real chapter, 40 quizzes (400 questions): 0 half-names, 75 whole names hidden correctly, 0 repeated facts, 0 repeated answers, 0 month/non-month mixes, "India" never offered as a wrong option. In the browser at phone width with the sample notes: an alternative typed in the preview was accepted, a spelling slip and a close answer appeared under "Please check", "Accept as correct" raised the score from 8 to 9 out of 10 and removed it from the list, and topic labels followed the 3-question rule. Layout measured: cards keep a 16-pixel margin at 375 pixels wide (one screenshot looked cropped; the page measurements show it was a capture glitch).

**Defects found and fixed while testing:** two different facts sharing many words ("A liquid…" / "A gas…") were first judged to be the same fact; "Earlier Indira" was first treated as a name.

**Limitations still present**
- Wrong options can still be a different kind of thing in ways the rules cannot tell apart, for example a place offered among countries ("Kanyakumari" with "Afghanistan"), or "Northern India" among place names.
- Accepted alternatives last for the current quiz only; they are not saved (saving comes with Priority 6).
- "I checked it: all correct" trusts the parent. If it is pressed without fixing a damaged line, that line can be used for questions.
- Every question is still recall of one word or name. Understanding questions are Priority 3.

## Stage 2 — Priority 1: faster, more accurate checking of photographed text (verified)
Approved by the owner with decisions: fixed rules first, local saving allowed later, finish mixed PDFs and blur warnings only where they help.

**What changed for the parent**
- Each topic on "Check the text" now says what needs checking (for example "1 line marked ?? (text cut off at the edge of the photo)" or "Words to check: fadu, middleof"), or "Nothing unusual found".
- A "Show page N photo" button shows the page photo right above the text, so there is no need to fetch the book.
- An "I checked it: all correct" button clears a topic's `??` marks in one tap after the parent has compared and fixed it.
- Topic names that look misread ("Sununer", "Time To 0") are pointed out.
- Clear page warnings for blurry photos, very blurry photos, pages where almost nothing could be read, cut-off edges (with "retake with a margin" advice) and possible wrong order.
- PDFs that mix typed pages and photographed pages now work: typed pages are read exactly, only photographed pages go through OCR, and the check screen opens.

**How the doubtful-word check works:** each word read from a photo is looked up in a free offline English word list (`word-list` package, MIT licence, about 274,000 words including British spellings; 2.8 MB, installed with npm, nothing online at run time). Words not found are highlighted. Names inside sentences, numbers with "th/nd", months and capitalised names at the start of a sentence are not doubted. The app never changes the text itself.

**How blur is measured:** a sharpness score from pixel contrast (`src/server/image-quality.js`). Thresholds were set by blurring the 4 real pages and 1 synthetic page by known amounts and checking how many words OCR still read: score 22–147 kept 95–100% of words, 9–16 kept 82–94%, 4–6 kept 19–39%, 3 kept none. Warnings start below 18 ("looks blurry") and below 8 ("very blurry"). Five pages is a small sample.

**Measured on the real chapter** (compared with the page photos by the assistant, not by a teacher):
| Measure | Round 2 | Now | Target in plan |
|---|---|---|---|
| Wrong sentences that are marked for checking | about 11 of 20 | about 19 of 20 | 90% — met on this chapter |
| Correct sentences marked unnecessarily | 5 of about 55 | about 6 of about 55 (5 near a photo edge, 1 with a quoted foreign word "mausim") | 10% or less — about 11%, just missed |
| Misread headings pointed out | 0 of 2 | 2 of 2 | — |
| Time to check the chapter | not measured | **not measured** | 5 minutes, by a real parent |

Still missed: "Mayor June" (book: May or June), because "mayor" is a real word.

**Defects found and fixed while testing**
- A heading with generous space under it on a photographed page was dropped as a caption, so its text ran into the topic before. Found with the real Windows OCR on a mixed PDF.
- In a mixed PDF the first typed heading was taken as the document title. The title rule now needs a clearly larger heading.

**Tested:** 63 automated tests pass (54 earlier + 9 new: sharpness, mixed PDFs with and without OCR, blur and missing-text warnings, the word check, the confirm button, questions using corrected text, and one real Windows OCR run on a mixed PDF that also checks the uploaded bytes are unchanged). In the browser at phone width with the synthetic photographed sample: warnings shown, page photo opened, damaged line corrected, "I checked it" pressed, quiz created, and all 10 preview questions used the corrected text. The real chapter went through the running app: 6.5 seconds, 4 page photos (about 780 KB, held in memory only), no temporary files left, PDF fingerprint unchanged.

**Not tested:** a real parent's checking time; the real chapter on the check screen in the browser (the browser tool cannot use the file picker, so the chapter was sent to the app directly); a real blurry or real mixed PDF (only synthetic ones); Windows without an English OCR language.

**Not done on purpose:** loose JPG/PNG uploads (left for later to avoid extra complexity); a "confidence" figure (Windows OCR does not give one, so the app uses the word check and edge checks instead).

## Real textbook validation, round 2
Chapter: Class 5 Social Studies, "India — Location and Climate", file `India_Location_and_Climate_Class5_Textbook.pdf` (4 phone photos). The owner's brief named the file with "(1)" in it; only this one exists in the project, with the same fingerprint as before. It was not modified.

### Earlier claims re-checked
| Claim | Result now |
|---|---|
| 50 tests pass | Confirmed at the start; now 54 of 54 after this round's additions |
| Chapter processed by OCR in about 6 seconds | Confirmed: 5.3 to 5.5 seconds for 4 pages |
| Source PDF unchanged | Confirmed by fingerprint |

### Step 1 — OCR text compared with the four pages (by eye, by the assistant, not by a teacher)
Of 73 extracted sentences:
- About 50 match the book (ignoring spacing and line-end hyphens).
- 11 were wrong and correctly marked `??`: the paragraph on page 1 cut off at the left edge, the curved lines at the top of page 2, and line ends cut off on page 2.
- About 9 were wrong and **not** marked. After this round's fixes 5 of them are now marked. Still unmarked: "Tamil fadu" (book: Tamil Nadu, and the word "Cape" is missing), "middleof", "Mayor June" (book: May or June), a run-together sentence in the recall list, and stray characters after one line.
- 5 correct sentences were marked `??` unnecessarily (right-edge lines on page 2, one line on page 3).
- Missing from OCR entirely: one line at the top of page 1 ("India is located both in the Northern…"), and single words ("Cape", "or", "We").
- Numbers on page 1 (3214 km, 2933 km, 7517 km) were read correctly. **15,467 km needs the owner's check**: its first digit sits on the cut edge of the photo.
- Headings: "Summer" read as "Sununer"; "Time To Recall" as "Time To 0"; "Location and Extent" not recognised as a heading.
- Word list: 4 of 5 entries read correctly; "winds" came out as "wi nds" (now flagged).
- The letters lost at the left edge of page 1 are missing from the photo itself. They were **not** filled in by guesswork.

### Step 2 — Ten questions from verified text
The assistant played the parent: corrected only what is clearly readable on the photos (14 lines replaced, 5 false flags removed, 7 unusable lines removed, 3 topics renamed) and left the cut-off page 1 paragraph flagged. Ten questions were then made by the app (mixed level, seed 1).
- Correct answers: 10 of 10 match the book.
- Source page: 10 of 10 correct after a fix (before it, corrected sentences lost their page number).
- Topic: 10 of 10 under a sensible topic.
- Duplicates: none by wording, but two questions test the same fact (the north-west neighbour), spelt two ways as in the book.
- Quality, judged for Class 5: 4 good (Tropic of Cancer, Palk Strait, Floods, temperature), 4 acceptable but weak (hides a plain word such as "blow" or "country"), 2 poor (options that give the answer away; the repeated neighbour fact with unclear wording).
- OCR-related errors in the questions: none, because the text had been checked.
- All ten are recall of a single word.

### Step 3 — Marking and gap report (simulated child, not a real one)
- Marking: capitals, full stops, number commas and one-letter slips are handled as designed. "Kanniyakumari" for "Kanyakumari" is accepted as a spelling slip. "Park" for "Palk", "July" for "June" and "Arabian" for "Arabic" are correctly refused.
- Not handled: "rain" for "rainfall" and "infertile" for "barren" are marked wrong. The parent can overrule.
- Weak concepts: the report names the missed word and quotes the book's sentence with its page. With 10 questions over 8 topics every topic has only 1 or 2 questions, so it can point at a missed fact but not at a weak concept.
- Mastery claims: the labels were "Secure / Developing". Changed to "Recalled well / Partly recalled / Needs practice", and "No misses so far" when a topic had fewer than 3 questions. The report now states that it checks recall, not understanding.
- Parent corrections: overruling a mark updates score, topics and advice.
- Guidance: limited to "re-read these lines". No explanation, no follow-up question.

### Fixed in this round
- Two more kinds of damaged text are flagged: words with no vowel ("rm", "nds") and a lone line glued across two columns (the page 1 jumble). A page warning is shown for the second.
- A corrected sentence keeps its page number.
- The topic name shown on screen is no longer the hidden word.
- The chapter's own subject ("India") is no longer hidden.
- "There are…" facts and five-word facts are now usable; the "Climate of India" topic had no questions before.
- Lines that only introduce a list ("India has eight neighbouring countries –") are no longer used.
- Report wording no longer suggests mastery.

### Paused work
A Stage 1.6 brief (mixed text-and-photo PDFs, blur and confidence warnings) was started and then replaced by this validation. Left in place and harmless: `src/server/image-quality.js` (blur measurement with thresholds from real pages, not yet connected) and `analyseLayout` in `layout.js`. Windows OCR does not report a confidence figure, so any "confidence" warning would be an estimate.

### Next
See `STAGE-2-PLAN.md`. It is a proposal awaiting the owner's approval; nothing in it has been built.

## Stage 1.5 validation

### Task 1 — real textbook test: the app could not read the chapter
File tested: `India_Location_and_Climate_Class5_Textbook.pdf` (4 pages, Class 5 Social Studies, supplied by the owner; not modified — its fingerprint was checked before and after).

| Check | Result in the app |
|---|---|
| 1. PDF text extraction | **Failed: 0 characters.** The PDF is four phone photographs of pages. It contains no text and no fonts, only pictures. The app refuses it with a clear message, which is the correct behaviour for this version. |
| 2. Heading and paragraph order | Could not be checked in the app. |
| 3. Important concepts covered | Could not be checked in the app. |
| 4. Topic classification | Could not be checked in the app. |
| 5–6. Ten questions, answers, relevance | Could not be produced by the app. |

**What this means:** the app works on PDFs that contain real text, and does not work on photographed or scanned pages. A parent with a printed textbook will usually have photos, so this is the most important gap found so far.

**Experiment outside the app (not a product feature).** To learn what it would take, copies of the four page images were read with the OCR built into Windows and the result was passed through the app's topic and question rules. Compared against the page images by eye:
- Reading the words: most body lines were read correctly. Errors seen: "loo" read as "100"; first letters lost where the photo cut off the left edge of page 1; garbled words on curved lines near the spine on page 2; a missing full stop; map labels read as text.
- Headings: all 6 real headings were found (Location and Extent, India and its Neighbours, Climate of India, Summer, Winter, Monsoon), but 16 false topics were also created from map labels, captions and boxes.
- Order: with the column fix (below), pages 2 and 3 came out in the right order. The top of page 1 (two short columns above a map) did not.
- Concepts: the main ideas on pages 2–4 (neighbours, the three seasons, summer, winter, monsoon, the recall list) appeared as usable sentences. Much of page 1 (size, distances, seas) was damaged by the cut-off edge.
- Ten experimental questions: 3 fair, 3 usable but weak, 2 with a correct fact but damaged text, 1 nonsense (a page footer joined to a sentence), and **1 factually wrong** (answer "100" instead of "loo").

Conclusion at that point: OCR is feasible with what is already on this computer, but must not be bolted on as-is. It needs noise filtering, a cut-off warning and a parent review step first. **This has since been built — see "Photographed and scanned pages (OCR)" above for the current result.**

**Application errors this test exposed, now fixed:**
- Two-column pages were read straight across, gluing columns into false sentences. The reader now reads the left column and then the right. Verified on a synthetic two-column PDF with real text (4 correct topics, 19 intact sentences) and by 5 new tests. Not yet verified on a real two-column textbook PDF with selectable text.
- The Finish button needed two presses on the last question. Fixed.

Still not done for Task 1: uploading through the actual file picker (the automated browser cannot operate the Windows file dialog).

### Task 2 — question quality audit: done on the two synthetic PDFs
Measured over 40 quizzes per PDF with `npm run audit`:

| Measure | Science sample, before → after | Geography sample, before → after |
|---|---|---|
| Hidden word is an adverb or direction word | 0.9% → 0% | 5.2% → 0% |
| Wrong option is a different kind of word from the answer | 30.6% → 3.8% | 47.4% → 13.5% |
| Same answer twice in one quiz | 1.4% → 0.3% | 3.3% → 0% |
| Same sentence twice in one quiz | 0 → 0 | 0 → 0 |
| Easy question without four options | 0% → 0% | 0% → 0% |

- Missing context: sentences starting with "It", "This", "They" and similar were already skipped; "For example", "As a result" and similar are now skipped too.
- Ambiguous answers: not measurable by rule. Reading every generated question, the main case is typed answers where a synonym would be just as right ("constant" for "continuous"). That remains open.
- Difficulty labels: Easy/Medium/Hard change only the help given (options, hint, no hint). The setup screen now says so.
- These numbers come from simple word-ending rules on synthetic notes. They are not a measure of educational quality and may differ on a real textbook.

### Task 3 — functional checks
| Check | Result |
|---|---|
| Quiz completion (10 mixed questions, including one wrong, one blank, one misspelt) | Pass |
| Score calculation (expected 8/10, got 8/10) | Pass |
| Parent override (wrong → correct gave 9/10; correct → incorrect gave 8/10; undo restored) | Pass |
| Report updates after override (topic levels and "What to revise" changed to match) | Pass |
| Light and dark mode on the report | Pass, viewed in the built-in browser |
| Keyboard: Tab reaches every control on upload and setup with a visible outline; arrows move between choices; Space and Enter answer and submit | Pass |
| Print layout | Viewed by applying the print styles on screen: buttons, step bar and footer are hidden and the report reads cleanly. **Not printed on paper or through the real print dialog.** |
| Export | There is no export feature. The print dialog's "Save as PDF" is the only route, and it was not exercised. |

### Task 4 — educational evaluation
| Kind of learning | Assessed now? | Notes |
|---|---|---|
| 1. Factual recall | Partly | Only recall of one word inside the exact sentence from the notes. Easy is recognition (about 25% by guessing). Medium is recall with a first-letter hint. Hard is recall with no hint. |
| 2. Concept understanding | No | No question asks why or how, or rewords an idea. A child can score well by remembering the wording without understanding it. |
| 3. Application of knowledge | No | No question uses a new situation, a calculation or a diagram. |

- "Reliably" cannot be claimed for any of the three yet: no real child has taken a quiz and no score has been compared with a teacher's judgement.
- What the report can honestly say: "these words from these sentences were missed in this quiz". It cannot say a topic is mastered, and a "Secure" label on two or three questions is a hint only.
- A missed answer can also come from spelling, reading difficulty or a valid synonym rather than a gap in knowledge.

### Still needs a human
- Upload the real chapter with "Choose a PDF", then check the "Check the text" screen against the printed book and time how long the checking takes.
- Supply a real chapter PDF that has selectable text, to test the existing reader on real material.
- Upload through the real file picker and by drag and drop.
- Print a report, and try "Save as PDF".
- Try it on a real phone and in another browser (Edge, Chrome, Safari, Firefox).
- Try it with a screen reader.
- Run the trial script below with at least one parent and child.
- Double-click `Start-Revision-Ready.cmd` once to see whether it works.

## Verified
- OCR route in a browser with the synthetic photographed sample: read, review screen shown, cut-off line marked `??`, line fixed, topic removed and restored, topic renamed, quiz created.
- `npm test`: 50 of 50 pass (OCR cleaning rules, damaged-text handling, parent review, one real run of Windows OCR on a synthetic image, column reading order, text rules, topic detection, question generation, marking, report, PDF reader, web server, whole journey including targeted practice).
- "No invented facts" is tested: every question restores to an exact sentence from the material, and every option is a word from it.
- Walked through in a browser with the sample notes: upload, setup, quiz (multiple choice and typed), blank-answer warning, report, changing a mark, practice quiz.
- Wrong inputs: non-PDF, fake PDF, empty upload, over 20 MB, PDF with no text all give clear messages.
- Layout viewed at 375, 768 and 1280 px wide; no sideways scrolling. Keyboard: Tab, Space and Enter work through a quiz question.
- A second PDF made by Microsoft Edge (serif justified text, numbered headings, bullets) was read correctly.
- One defect found and fixed: the "Left blank" badge was drawn with an underline (class name clash).

## Partly done
- Question quality: improved in Stage 1.5 (see the table above) but only measured on two synthetic PDFs.
- Wrong options in multiple choice are now mostly real subject words from the notes; a small share are still a different kind of word.

## Not tested
- `Start-Revision-Ready.cmd`: an automated test of it failed to launch; whether the launcher or the test was at fault is not known, and checking was deferred. Use `npm start` until it is checked.
- Any real textbook PDF with selectable text. The one real chapter supplied was photographs and could not be read; all passing tests use synthetic PDFs.
- Real children or parents. Marking accuracy has not been measured with real answers, so do not treat scores as accurate.
- Real printing, screen readers, real phones, browsers other than the built-in Chromium one.
- Selecting a file with the actual file picker or drag and drop (uploads were tested through the sample button and scripted uploads).

## Known limitations
- Photographed or scanned pages are read by OCR on Windows only, up to 20 pages, in the Windows display language (English here). OCR errors that still make real words cannot be detected; only the parent can catch them. Single photos (JPG/PNG) are not accepted yet, only PDFs. Password-protected PDFs are refused.
- When a cut-off line runs into its neighbours, the whole run is flagged `??`, so some good sentences are held back until the parent separates them.
- Two clear columns are read in order. Pages mixing one and two columns, three or more columns, or very narrow gaps may still be read in the wrong order. Tables, diagrams and formulas are ignored.
- Only fill-in-the-blank questions. They test recall of words, not understanding.
- Marking cannot recognise a synonym or a correct answer worded differently; a one-letter slip can occasionally accept a different real word (for example affect/effect). The parent can change any mark.
- With few questions per topic the report says "treat as a hint". Use 15–20 questions for a firmer picture.
- A child could read answers through browser developer tools. No history is kept between sessions.

Open and low-priority items are tracked in `ISSUES.md`.

## Later list (cut on purpose)
- Genuine AI question writing and marking (a local model keeps it free; none is installed) — needs the rule-based version tested first.
- Uploading photos directly (JPG/PNG, several at once); pasting text instead of a PDF; OCR on computers that are not Windows.
- Saved history and progress over time; accounts; multiple children.
- More question types (true/false, short answer, matching).
- Choosing which topics to include before the first quiz.

## Trial script
Ask a parent to bring a PDF of their child's current notes and say only: "Find out what your child needs to revise." Watch for:
1. Time from opening the page to handing the device over (target: about two minutes).
2. Whether the topics list matches the PDF's real headings.
3. How many questions the parent would reject as unfair or silly (use the preview).
4. Whether the child gets stuck on any screen.
5. Whether the parent agrees with the report, and how many marks they change.
Success: the parent says the report matches what they know about their child, and would use it again.

## Open-source approaches looked at
- Gap-word selection per sentence, as in `malcolmgreaves/auto-gfqg` (found by search; its code was not read).
- pdf.js `getTextContent()` per page, with headings inferred from font size.
- LLM-based PDF quiz projects were set aside because they need paid APIs.

## Update 2026-11-18 (version 3.0.0-alpha.2, validation sprint)
- Photographed pages are read one page at a time (`OCR_BATCH_PAGES` in `src/server/extract-pdf.js`; page size `OCR_LONG_SIDE_PX` stays 2000). Both can be overridden per call (`ocrBatch`, `ocrLongSide`) for experiments. Results: `V3-TEST-RESULTS.md`.
- Progress screen no longer scrolls sideways on a phone (`.small` wraps long text).
- Guide, feedback form, protocol and teacher checklist rewritten for v3.
- Tests: 201 of 201 pass. v2.1 and its backup zip untouched (checksum matches). A new dated source backup (alpha.2, 2026-11-18) was made at acceptance; see `PILOT-READY.md`.
- Stopped at the final acceptance checkpoint: no pilot, no publishing.
