# Test results: Revision Ready AI v2.1 Pilot Edition

Recorded 2026-11-17 by running every test file on its own and then the whole suite (`npm test`).

**Whole suite: tests 119 · pass 119 · fail 0 · skipped 0.**
Sum of the separate runs: 119 passed, 0 failed.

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
| **Total** | **119** | **119** | |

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
