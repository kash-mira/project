# Test results: Revision Ready AI v3.0.0-alpha.1 (Phase 1)

Recorded 2026-11-17 by running every test file on its own and then the whole suite (`npm test`).

**Whole suite: tests 201 · pass 201 · fail 0 · skipped 0.**
Sum of the separate runs: 201 passed, 0 failed.

## How to run them again
Open a terminal in the project folder and run `npm test`. It takes under a minute. It uses only temporary folders, so it never touches saved progress (checked: the real progress folder is not created by the tests).

## What the tests are and are not
- They are automatic checks that the rules behave as designed, using made-up notes, made-up learners and made-up photo pages (and one real run of the Windows photo reader on a made-up page image).
- They do **not** show that questions suit a Class 5 child, that parents find the app easy, or that the marking is "accurate" for real children. That is what the pilot is for (see `pilot/`).

## By file
| File | Tests | Passed | What it covers |
|---|---|---|---|
| evaluate-report.test.js | 7 | 7 | Marking rules and the learning-gap report, parent overrides |
| generate.test.js | 12 | 12 | Missing-word questions: grounded in the book, fair options, difficulty, counts, no weak words |
| layout.test.js | 5 | 5 | Reading order for one and two columns |
| ocr.test.js | 11 | 11 | Photographed pages: noise removal, damaged-text flags, parent review, real Windows OCR |
| pipeline.test.js | 7 | 7 | Real PDFs through the reader and the web server, wrong uploads, whole journey |
| priority1.test.js | 9 | 9 | Blur and missing-text warnings, mixed PDFs, doubtful words, "I checked it" |
| priority2.test.js | 9 | 9 | Whole names, no repeated facts, alternative answers, "please check" list, evidence labels |
| priority3.test.js | 5 | 5 | Word meaning, matching, true/false and reason questions; Recall or Understanding labels |
| priority4.test.js | 8 | 8 | Explanations quoted from the book, "no reason given" stated honestly |
| priority5.test.js | 8 | 8 | Follow-up questions and practice covering every missed fact |
| priority6.test.js | 13 | 13 | Saving, reopening, comparing and deleting progress; the history API |
| stage3a.test.js | 13 | 13 | Host and cross-site checks, book labels, remove/replace questions, quick checks, launcher and guide files |
| structure.test.js | 6 | 6 | Finding topics, titles, paragraphs and page numbers in PDF text |
| text.test.js | 6 | 6 | Sentence splitting, answer cleaning, simple plurals, word positions |
| v3-m1-ai.test.js | 17 | 17 | NEW in v3: AI switch off by default, MOCK provider only, 20+ invented quotes refused, personal details removed, consent and budget, no outside connection anywhere in the source |
| v3-m2-answerkey.test.js | 16 | 16 | NEW in v3: approved alternatives remembered by book fact (kept after restart, removable, no learner data, same security checks, damaged file) |
| v3-m3-closeness.test.js | 9 | 9 | NEW in v3: "might be right" suggestions on a 146-pair labelled set; marks never change; speed and memory |
| v3-m4-schedule.test.js | 25 | 25 | NEW in v3: 2, 4, 8, 16, 32-day ladder (13 rule cases, 12-week simulation), practice and quick checks excluded, 60-question cap, 500-result speed |
| v3-m5-retest.test.js | 15 | 15 | NEW in v3: different question about the same fact, fact-level comparison in separate groups, rotation, coverage |
| **Total** | **201** | **201** | |

## Every test

### evaluate-report.test.js
- Pass: typed answers: exact, case, spacing and simple plural are correct
- Pass: typed answers: a small spelling slip is flagged as "near", bigger errors are incorrect
- Pass: blank answers and numbers
- Pass: multiple choice must match exactly
- Pass: report: a child who misses one topic gets that topic flagged with lines to re-read
- Pass: report: all correct means no gaps; nothing answered means every topic is a gap
- Pass: report: a parent can overrule the automatic mark in both directions

### generate.test.js
- Pass: the same seed gives the same quiz; a different seed gives a different one
- Pass: no invented facts: every question is a sentence from the material with its own word hidden
- Pass: multiple-choice options are unique, include the answer once, and come from the material
- Pass: difficulty controls the answer format
- Pass: question count is respected, capped by the material, and spread across topics
- Pass: practice quizzes stay inside the chosen topics and prefer unseen sentences
- Pass: sentences that cannot stand alone are not used
- Pass: adverbs and direction words are never the hidden word
- Pass: wrong options are mostly the same kind of word as the answer, and answers rarely repeat
- Pass: sentences that lean on the previous one are skipped
- Pass: the topic name shown on screen is not the hidden word, and the chapter subject is avoided
- Pass: material with nothing usable gives an empty quiz, not a crash

### layout.test.js
- Pass: two columns are read down the left column, then down the right
- Pass: the order does not depend on the order the fragments arrive in
- Pass: a full-width heading between two blocks of columns restarts the columns
- Pass: a single column is left alone, including short lines and word-by-word fragments
- Pass: PDF reader: a two-column PDF keeps every sentence whole

### ocr.test.js
- Pass: noise rules: map labels, garbled labels, scales and footers are dropped; study text is kept
- Pass: a photographed two-column page: right order, headings found, caption, label and footer dropped
- Pass: text cut off at the edge of the photo is flagged, kept out of quizzes, and can be repaired by a parent
- Pass: parent review: rename a topic, remove a topic, delete and add sentences
- Pass: parent review: a corrected sentence keeps the page it came from
- Pass: a word list is read as "term – meaning" and the term is the hidden word
- Pass: words with no vowel are treated as damage, except units and ordinals
- Pass: a lone line glued across two columns is flagged with the block above it, and a warning is raised
- Pass: picture-only PDF: goes to OCR, is marked as OCR, and warns about cut-off edges
- Pass: picture-only PDF without an OCR engine, and an empty PDF, give clear messages
- Pass: REAL Windows OCR: a synthetic page image is read back as the text that was drawn on it

### pipeline.test.js
- Pass: PDF reader: the sample PDF comes back with the same title, topics and sentences that went in
- Pass: PDF reader: bold body-size headings are found too
- Pass: PDF reader: clear errors for a non-PDF, a damaged PDF and a PDF with no text
- Pass: server: the page, its scripts and the sample PDF are served
- Pass: server: files outside the public folders cannot be fetched
- Pass: server: wrong uploads get a helpful message, not a crash
- Pass: whole journey: upload PDF -> quiz -> child answers -> gap report -> targeted practice

### priority1.test.js
- Pass: sharpness: a crisp page scores high, a blurred copy scores low
- Pass: mixed PDF: text pages are read directly, only the picture page goes to OCR, page numbers stay right
- Pass: mixed PDF on a computer without OCR: text pages are kept and the parent is told a page was left out
- Pass: blur and missing-text warnings are raised for the right pages
- Pass: doubtful words: misread words are found; real words, names, numbers and months are not
- Pass: marking doubtful words touches photo pages only, and flags misread headings
- Pass: "I checked it: all correct" removes a topic's marks, and only that topic's
- Pass: questions are made from the corrected text, never the misread text
- Pass: REAL Windows OCR on a mixed PDF: the picture page is read and its photo is returned

### priority2.test.js
- Pass: whole names are hidden together, never half a name
- Pass: an ordinary word that starts a sentence is not joined to the name after it
- Pass: half of a name is never offered as a wrong option beside a one-word answer
- Pass: a whole-name answer gets whole names as options and a word-count hint
- Pass: the same fact is not asked twice in one quiz, and a slightly different spelling counts as the same answer
- Pass: wrong options are the same kind of thing: months with months, no near-copies of the answer
- Pass: an alternative answer approved by the parent is marked correct and shown as such
- Pass: marks the rules are unsure about are listed for the parent to check first
- Pass: no verdict from too few questions: the label only says what happened

### priority3.test.js
- Pass: the three sentence patterns are read from the book
- Pass: every new question is grounded in the book, labelled honestly, and skips damaged text
- Pass: mixed quiz: about 4 in 10 other types, no sentence used twice; "missing words only" has none
- Pass: marking: matching needs every pair; choices are exact; the report splits Recall and Understanding
- Pass: Stage 3A: overlapping directions are never turned into ambiguous true/false or matching questions

### priority4.test.js
- Pass: a reason in the same sentence is pointed out, and the sentence is quoted with its page
- Pass: a reason in a neighbouring sentence about the same thing is quoted, not reworded
- Pass: when the book gives no reason it says so, and nothing is made up
- Pass: the book's own word meaning is added when the answer or a key word is in its word list
- Pass: reason, matching and true/false questions: "simpler words" use only the book's own pieces
- Pass: every quotation in every explanation is the book's exact wording; damaged lines are never shown
- Pass: a missing word in a word-list line is not described as an unexplained fact
- Pass: if the source sentence was removed during checking, the explanation says so instead of guessing

### priority5.test.js
- Pass: a missed answer close to the right word is "likely spelling"; anything else is open
- Pass: practice contains every missed fact, typed ones as "choose the word", and the right answer is an option
- Pass: when the book states the fact twice, the follow-up uses the other sentence
- Pass: a practice quiz is as long as the number of misses even when that is more than the requested count
- Pass: fresh questions fill the rest of the practice and never repeat a missed sentence
- Pass: outcomes after the follow-up: spelling only, recognised but not recalled, not known, or a retry of a choice question
- Pass: the first report labels each missed answer; right answers get no label
- Pass: practice works on any material and never crashes with nothing left to ask

### priority6.test.js
- Pass: objective codes are stable, support levels follow the question format, and statuses never claim mastery from help
- Pass: an assessment keeps no typed answers, keeps what was missed, and practice keeps no missed list
- Pass: retest comparison: only the same objective at the same support level is compared
- Pass: fewer than 3 comparable questions in a group are counted but given no verdict
- Pass: progress by topic uses tests and retests only, and the latest result of each objective wins
- Pass: right answers from options are "supported", never "recalled without help"
- Pass: storage refuses a OneDrive folder
- Pass: save, reopen, compare, delete: the whole history cycle on disk
- Pass: what is written to the file: no typed answers, no stray fields, bad input refused
- Pass: a damaged history file is set aside, not lost, and the app starts empty
- Pass: two quick saves at once are both kept
- Pass: API: add learner, save, list, delete; changes from another website or without the header are refused
- Pass: the other saved-result fields still cover what the report shows (Recall and Understanding split)

### stage3a.test.js
- Pass: the server only listens on this computer
- Pass: only requests addressed to this computer are answered (blocks DNS rebinding)
- Pass: changes from a page on another website are refused, including uploads
- Pass: the printable parent guide is served with its own style rule, and every other page keeps the strict one
- Pass: a title taken from the file name is marked as such, so it is never saved without the parent seeing it
- Pass: remove: the question goes, the rest are renumbered, and the change is counted
- Pass: replace: a different sentence from the same checked notes, preferring the same topic and kind
- Pass: replace uses only usable text, and says so when the notes have nothing else
- Pass: follow-up questions cannot be replaced (that would drop a missed fact), but a parent may remove them
- Pass: a retest within 2 days is a quick check and does not count as progress
- Pass: the gap and kind of a retest survive saving and reopening, and cannot be faked into other values
- Pass: the start file checks Node, installs once, avoids a second copy, opens the browser; the stop file only stops this app
- Pass: the parent guide is one self-contained page that explains starting, stopping and privacy

### structure.test.js
- Pass: larger lines become topics, and a lone first heading becomes the title
- Pass: a short bold line at body size is treated as a topic heading
- Pass: wrapped lines are joined, hyphenated words are repaired, and pages are tracked
- Pass: a long document without headings is split into parts
- Pass: a bigger gap or a bullet starts a new paragraph
- Pass: empty input gives no topics rather than an error

### text.test.js
- Pass: splitSentences splits on sentence ends but not on abbreviations or decimals
- Pass: splitSentences handles empty input
- Pass: normalizeAnswer ignores case, accents, punctuation and extra spaces
- Pass: stem matches simple plurals only
- Pass: levenshtein counts single-letter edits
- Pass: tokenize keeps numbers and hyphenated words whole

### v3-m1-ai.test.js
- Pass: features: AI is off by default and only the mock can ever be switched on
- Pass: features: the label says clearly whether the helper is off or a mock
- Pass: provider: "none" answers not available for every task
- Pass: provider: an unknown provider name is treated as none (no real provider exists)
- Pass: provider: the mock is clearly labelled and refuses unknown tasks
- Pass: grounding: exact quotes (case and punctuation aside) are accepted
- Pass: grounding: at least 20 invented or altered quotes are all rejected
- Pass: grounding: a material without sentences rejects everything
- Pass: grounding: keepGrounded keeps good items and counts the refused ones
- Pass: redact: removes learner codes, file names, e-mail, phone numbers and given names
- Pass: redact: leaves ordinary book text alone and does not cut inside other words
- Pass: guard: off, no consent and the monthly budget each refuse a call
- Pass: askHelper: refuses when off, answers when allowed, and drops ungrounded items
- Pass: askHelper: the provider only ever sees redacted text
- Pass: no outside connection: source has no web addresses, network modules or outbound calls
- Pass: no outside connection: the server still listens on this computer only
- Pass: no outside connection: the page loads nothing from other websites (CSP)

### v3-m2-answerkey.test.js
- Pass: cleanWord keeps only safe words
- Pass: only typed, non-number questions can be remembered, and never the book's own answer
- Pass: applyAnswerKey merges remembered words into later quizzes of the same fact, and marks them as remembered
- Pass: the same fact in a different quiz (new seed, new ids) gets the remembered word
- Pass: a saved assessment does not copy remembered words into the saved questions (so removing one really removes it)
- Pass: the report counts remembered alternatives
- Pass: API: add, list, restart, and the word is still there (disk test)
- Pass: API: removing a word restores the old marking
- Pass: the file holds no learner data, no names and no typed answers
- Pass: API: bad words, numbers and unknown facts are refused
- Pass: API: the same guards as the history API (header, other websites, wrong host)
- Pass: "Clear the answer key" and "Delete all saved data" both empty it
- Pass: a damaged file is set aside and the key starts empty (same as history)
- Pass: entries that are not well formed are ignored when read
- Pass: the answer key refuses a OneDrive folder, like the progress file
- Pass: a restated question (same answer, another sentence of the book) gets the remembered word; a different hidden word does not

### v3-m3-closeness.test.js
- Pass: the labelled set has at least 120 pairs
- Pass: ZERO suggestions for months, numbers, names, copies, phrases and wrong near-miss words
- Pass: at least 80% of the valid word-family and spelling-variant pairs are suggested (recall recorded)
- Pass: the reason is plain words a parent can read
- Pass: empty, identical and very short answers give nothing
- Pass: spelling pairs: every pair is two different lower-case words and works both ways
- Pass: speed: well under 5 ms per answer, and no memory growth worth measuring
- Pass: the report lists a suggestion for the parent but never changes a mark
- Pass: scoring is identical with suggestions on and off across many quizzes and wrong answers

### v3-m4-schedule.test.js
- Pass: the ladder is 2, 4, 8, 16, 32 days
- Pass: 1. a miss puts the fact on rung 1, due in 2 days
- Pass: 2. missed, then right with no help: rung 2, due 4 days later
- Pass: 3. a streak climbs 2, 4, 8, 16, 32 days exactly
- Pass: 4. right again at the top rung means "settled for now" and leaves the list
- Pass: 5. a miss after a streak sends the fact back to rung 1
- Pass: 6. right only from options or a hint: same rung, half the days (never less than 2)
- Pass: 7. a supported right at the top rung does not settle the fact
- Pass: 8. right on the first test and never missed: not scheduled, not "settled"
- Pass: 9. right first, missed on a later test: rung 1
- Pass: 10. settled, then missed in a later test: starts again at rung 1
- Pass: 11. several misses in a row stay on rung 1, due 2 days after the latest
- Pass: 12. a supported right on a fact that was never missed does not put it on the ladder
- Pass: 13. no results at all give nothing
- Pass: dated 12-week simulation: each fact moves exactly as the table says
- Pass: practice and quick checks never move a fact
- Pass: settled facts are counted and not listed
- Pass: "Start due retest" picks due facts only, most overdue first, at most 10
- Pass: the order of saving does not matter: results are read by date
- Pass: speed: 500 saved results (about 6,000 answers) are scheduled in well under 1 second
- Pass: a test keeps the missed questions; a later retest keeps right answers that are still on the ladder
- Pass: practice and quick checks keep no watch list
- Pass: the schedule can find the question to ask again for every fact on the ladder
- Pass: store: the watch list is capped at 60, keeps only known question fields, and practice keeps none
- Pass: disk test: a later retest saved through the store moves the schedule on

### v3-m5-retest.test.js
- Pass: a fact is the book sentence: another hidden word in it is the same fact, another sentence is not
- Pass: a variant is a different question about the same fact, in the same format, from the book
- Pass: variants rotate: the next retest does not repeat a form that was just used
- Pass: questions that cannot have a variant are asked again and labelled weaker evidence
- Pass: buildRetestQuestions numbers the questions; with variants off it is exactly the saved questions (version 2.1 behaviour)
- Pass: MEASURE: a variant exists for at least 60% of typed facts on the synthetic book
- Pass: results record the fact and whether the question was a different one
- Pass: comparison works fact by fact, so a different question about the same fact is compared
- Pass: a different-question retest and a same-question retest are counted in separate groups
- Pass: older saved results (no fact code) still compare by objective
- Pass: still not comparable when the kind of help differs (typed vs options)
- Pass: quick checks and practice still never count, and the schedule follows the fact through a variant
- Pass: progress shows "stronger evidence" only for a different question or a gap of 7 days or more
- Pass: a missed variant keeps the fact code, so the next retest and the schedule stay on the same fact
- Pass: restated: the same answer is asked in another sentence of the book that states the same fact

## What was measured (2026-11-17, this computer: Core i3-1005G1, 7.7 GB RAM, Windows 11, Node 24.22.1)

### Memory of the app (target: 150 MB)
The app server was started on its own, then given the same work in both versions: 25 PDF readings (the made-up science notes) and 400 saved-progress reads. Figures are for the one `node` process that runs the app.

| Moment | v2.1 working set | v2.1 private | v3 working set | v3 private |
|---|---|---|---|---|
| Just after start (3 s) | 80.6 MB | 75.4 MB | 77.0 MB | 75.5 MB |
| After the work | 108.6 MB | 131.2 MB | 96.6 MB | 131.4 MB |
| Peak seen | 109.6 MB | 133.0 MB | 97.8 MB | 133.9 MB |

- **Result: within the 150 MB target for normal use** (peak 134 MB of private memory, 98 MB of working set), and no higher than v2.1 on the same work.
- No model is loaded and nothing runs in the background. The new code adds no packages.
- **Photographed PDFs are different, and not changed by v3.** Reading the real photographed chapter (Windows photo reader) peaked at **200 MB** for the app plus **166 MB** for the Windows reader's helper process: **about 331 MB together, for roughly 6 seconds**. That is over 150 MB. The code that does this is identical to v2.1, so this is existing behaviour, not something v3 added. Logged in `ISSUES.md`.
- The computer had little free memory (about 0.8 GB at the last check), so a photographed PDF is the case to watch in a pilot.

### Speed and size of the new rules
| Item | Result | Target |
|---|---|---|
| "Might be right" check, per answer | 0.007 ms | under 5 ms |
| "Might be right" check, memory growth over 2,920 answers | none measurable (heap change within noise, under 5 MB) | under 5 MB |
| Revision schedule for 500 saved results (about 6,000 answers) | 9 ms | under 1,000 ms |
| New code files | 11 small source files, no new packages, no downloads | none |

### Quality measures (these are measurements on made-up or checked-once data, not promises)
| Item | Result | Target | Caution |
|---|---|---|---|
| "Might be right" on a labelled set of 146 pairs | **0 wrong suggestions** among 82 pairs that must never be suggested (months, numbers, names, copies, phrases and 33 look-alike wrong words); **64 of 64** valid word-family and spelling pairs suggested | 0 wrong; at least 80% | The set was written by the same person who wrote the rules, so it is likely too friendly. Real children's answers will find cases the set does not contain. Suggestions are only suggestions; the parent decides. |
| Different question about the same fact, made-up science notes | 96 of 96 typed facts (100%); all by changing the hidden word | at least 60% | Made-up notes have no restating sentences. The "same answer in another sentence" route is tested on a constructed example only. |
| Different question, real photographed chapter (Class 5, 73 sentences) | **41 of 42 distinct typed facts (98%)**: 36 by changing the hidden word, 5 by a restating sentence, 1 asked again | at least 60% | Used the raw reading of the photos, before a parent checks the text, and measures that a question *exists*, not that it is as hard as the first one. |

### Walk-through in a real browser (a separate v3 copy on port 3310, temporary data folder)
Done and seen working: sample notes → hard quiz → report with "Might be right: same word family" on a wrong answer → "Accept and remember" → report counts it as remembered → save → Progress shows "Due for revision" (6 facts, overdue after the saved test was moved 5 days back) and the Answer key list → "Start due retest" → the retest screen says the questions are different ones about the same fact → report compares them with the first test and labels them "stronger evidence" → save → Progress shows nothing due today and six facts "not due yet" on step 1 or 2 with dates. No errors in the browser console. The launch and stop files were checked through the same steps as in v2.1 (start, second start, stop, stop when not running; listens on 127.0.0.1 only; the real progress folder was not created).

A side effect worth knowing: while preparing that test data, a history file saved with a leading invisible character was set aside as "damaged" and the app started empty, exactly as designed (nothing deleted).

### Not tested
- Screenshots of the new Progress sections on a phone-width screen and on paper (the browser pane could not draw a screenshot reliably). The new parts reuse the existing card and list styles.
- Any real child, real parent, or real 2-to-32-day waiting period. All dates were simulated.
- The Windows photo reader through the new "different question" path with a parent-checked chapter.
- Whether a "different question" is as hard as the first. "Equivalent" here means: same fact, same kind of help.

## Validation sprint, 2026-11-18 (version 3.0.0-alpha.2)
**Whole suite, run once at the end: tests 201 · pass 201 · fail 0.** The 82 V3 tests were also run alone during the sprint (82 of 82). Only synthetic data was used; the real v3 data folder was never created; the v2.1 backup zip still matches its checksum.

### OCR optimisation (real 4-page photographed chapter, this computer, fresh process per run)
Page size is the long side in pixels. "Batch 1" reads one page at a time. Memory = peak seen, polled every 0.3 s.
| Setting | Time | App memory | Windows reader memory | Text agreement with the 2,000 px reading |
|---|---|---|---|---|
| 2,000 px, all pages at once (old) | 6.1 to 7.6 s | 162 to 168 MB | 155 to 157 MB | reference |
| **2,000 px, one page at a time (kept)** | 8.6 to 9.8 s | 166 to 168 MB | **114 to 123 MB** | identical (100%) |
| 1,600 px, one page at a time | 9.0 s | 176 MB | 114 MB | 98.4% |
| 1,400 px | 6.9 s | 169 MB | 108 MB | 97.7% |
| 1,200 px | 7.3 s | 140 MB | 99 MB | 98.0% |
| 1,000 px | 6.1 s | 139 MB | 101 MB | 97.2% |
**Decision:** kept 2,000 px, one page at a time. It cuts the Windows reader's peak by about a quarter at the same text, for about 2 s more on four pages. Lower sizes lose about 2% of words against the 2,000 px reading (that figure is agreement, not truth: no typed original of this chapter exists) and did not reduce the app's own memory reliably, so accuracy was not traded away.
**150 MB target: not reachable for photographed PDFs.** Combined peak is now about 285 MB (was about 325 MB). The app alone is 72 MB after loading, and about 165 MB while the PDF reader draws and decodes a photographed page; that is inside pdf.js and the picture library. Typed PDFs stay under 150 MB (134 MB peak private, measured earlier). Reaching 150 MB would need a different engine or a lower-level image path: logged in ISSUES.md.
The photo preview shown beside the text is made from the same drawing, so it is only reduced when the page size is reduced (not the case at 2,000 px).
One test double in `priority1.test.js` was adapted: it chose its "unreadable page" by position in one batch, which no longer applies when pages are read singly.

### User experience
- **Phone width (375 px), real browser, Progress screen with synthetic data:** one defect found and fixed: the long data-folder path made the page wider than the screen (498 px). Now 375 of 375 px, no sideways scroll. "Due for revision", "Answer key" and "Where things stand" read correctly in the narrow layout.
- **Print:** the print rules (light colours, buttons hidden, cards kept whole) cover the new sections because they reuse the same classes. **Not verified:** no printed or print-preview page was seen; the browser pane cannot show print preview.
- **Parent guide and pilot papers updated for v3:** guide (hints, remembered words, Due for revision, different-question retests, privacy), feedback form (new section B2 and three new rating rows), pilot protocol (version note), teacher checklist (hint and variant checks). Not tested with a real parent. The guide now has more text and may run to two printed pages.

### Print check (2026-11-18)
Progress and a full report (synthetic learner and sample notes) were printed to PDF from the real pages with Edge's print engine: 3 and 8 pages, all text inside the margins, no sideways overflow, no print defect found, nothing changed. Real printer not tried.
