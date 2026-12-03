# Revision Ready AI — Stage 2 product readiness review

Read-only review. Nothing was changed except this file. **Confirmed** = I ran it, read the code, or saw it in earlier verified runs. **Assumption** = judgement, not yet shown by evidence.

## Verdict
Ready for **supervised pilots** with a handful of parents, **not ready for public release**. The engine is honest and well tested: every question and every explanation comes from the uploaded book, marking is explained, and results stay on the computer. What is missing is evidence from real people (no parent, child or teacher has used it) and basics that decide whether a parent can use it at all: starting it, using it on the child's own device, and trusting every question without checking each one.

## Executive summary (under 200 words)
The product does what it promises: parents upload a textbook PDF (typed or photographed), check the text, give a quiz, and get a report that quotes the book. It avoids false claims: no "mastered", no verdicts from fewer than 3 questions, practice kept apart from progress, nothing sent online, history stored outside OneDrive. 105 tests passed at the last run, and the app was exercised end to end on one real chapter.

The risks are practical, not technical. Starting it needs Node and a terminal (the double-click launcher was never verified). The child cannot use their own phone, because the app listens only on the parent's computer. A parent cannot remove a bad question before the quiz. Photographed chapters need a manual check whose time has never been measured. A retest repeats the same question right after the report shows the answer, which can overstate learning. Only one real chapter has been tried, and no educator has rated the questions since the fixes.

Top five: (1) pilot with 3–5 parents and a teacher review; (2) one-click start and a README; (3) remove/swap a question; (4) accept phone photos directly; (5) privacy hardening and fairer retests.

## 1. What to keep (all confirmed)
| Keep | Why |
|---|---|
| Questions built only from the book's sentences, with page and quoted explanation | Tested: every question restores to a book sentence; 10 of 10 answers matched the book on the real chapter. |
| Parent check of OCR text, with page photo beside it, doubtful-word highlights and "I checked it" | Turns an unreliable step into a visible, parent-controlled one. |
| Evidence rules (3-question minimum, "may be a guess", no "mastered") | Prevents the most damaging claim an assessment tool can make. |
| Practice, test and retest kept apart; retest compares only the same objective at the same support level | Sound design, tested on disk. |
| Privacy design: no names, no typed answers, history outside OneDrive, no external requests | Client has no network calls, cookies or browser storage (searched); `npm audit`: 0 vulnerabilities; 2 direct dependencies. |
| Core/server split and the test suite (14 test files, about 2,100 lines for 5,000 lines of code) | Safe to change; core logic runs in browser and tests. |
| Alternatives, "Please check these answers" and parent overrides | Honest handling of what rules cannot judge. |

## 2. What to simplify
| Item | Evidence | Suggestion |
|---|---|---|
| Report page is long: score, retest card, outcomes, check list, save card, marking note, topics, what to revise, every answer with explanations | Confirmed by reading `viewReport` | Lead with a 3-line summary and one next step; fold the rest. (Assumption: parents will find it heavy.) |
| Jargon: Recall, Understanding, Recognised with support, Possible spelling error | Confirmed in labels | Keep the rigour, test the wording with parents. |
| Setup asks count, difficulty (4), question types (2) | Confirmed | Offer one "Quick check" default; hide the rest. |
| "Easy/Medium/Hard" actually change the answer format, not the content | Confirmed in `DIFFICULTIES` | Rename to describe the help given (Choose / Hint / Type). |
| `app.js` is one file of 1,475 lines; `isPractice` (6 uses) duplicates `mode` (16) | Confirmed | Split into view files later; remove the duplicate flag. Not urgent. |

## 3. What is genuinely missing
- **Real-world evidence:** no parent, child or educator has used it; one real chapter only (4 photographed pages, Class 5 Social Studies). Confirmed gap.
- **Remove or swap a question before the quiz:** the parent preview only allows "Also accept". Confirmed by reading the preview code.
- **Photo upload:** only PDFs are accepted, but parents hold phone photos. Confirmed.
- **Easy start-up:** no README, no licence file, installer or verified launcher; needs Node 22.13+ and `npm install`. Confirmed (`package.json` engines; launcher marked unverified in ISSUES.md).
- **Child's own device:** server listens on 127.0.0.1 only (confirmed in `start.js`), so a phone or tablet cannot connect.
- **Other platforms:** photo reading uses Windows OCR only. Confirmed.
- **Backup, export, printable progress summary, retest reminders, trend view.** Confirmed absent.
- **Languages:** English only (word list and OCR language). Confirmed.
- **Curriculum link:** no objectives, grades or syllabus mapping. Confirmed.

## 4. What could stop parents using it
1. Starting it (terminal, Node install, unverified launcher). Confirmed.
2. Checking photographed text: the real chapter gave 73 sentences with about 11% of correct ones still flagged; **time to check never measured** (target 5 minutes). Unmeasured, so the "about two minutes" goal is not shown for photographed books.
3. The child must use the parent's computer. Confirmed.
4. A bad question cannot be removed. Confirmed.
5. Questions repeat the book's own errors ("Afganistan", "Pakistan and Afganistan is the northwest"); the parent can only fix them during the text check. Confirmed in generated output.
6. Wording and report length (assumption).

## 5. Findings by area

### Educational accuracy and question quality
**Verified:** grounded answers (tests); no half names, repeats or month/country mixes over 400 questions from the checked chapter; word meanings and reason questions come straight from the book; 83–105 tests cover the logic.
**Not verified / risks:**
- **True/false from direction lists can be ambiguous.** The generated question "Myanmar is in the north" is marked false because the book lists it in the north-east, but a child can reasonably call that north. Confirmed from generated output.
- **Reason questions test recognising the book's reason, not explaining it.** About 3 of 11 extra questions on the real chapter; wrong reason options can be partly true in real life. Confirmed.
- Most explanations are only the quoted sentence ("the book does not explain why"). Confirmed (55 of 64).
- **Educator rating after the fixes: none.** My earlier 10-question rating (4 good, 4 weak, 2 poor) was before later fixes and made by me, not a teacher. Assumption either way.

### Learning-gap diagnosis
**Verified:** labels are cautious; spelling-versus-recognition uses one follow-up; "too few to judge" under 3 questions.
**Risks:** one retry is thin evidence; "Possible spelling error" is edit distance, not a diagnosis; Recall/Understanding groups rarely reach 3 questions on this chapter. Confirmed by design and data.

### Retest validity
**Verified:** same objective and support level only; practice excluded from progress.
**Main threat (confirmed by design):** the report shows the right answer and book sentence, and the retest repeats the same question and hidden word. A right retest answer can reflect remembering the report, not learning. The app warns about short-term memory but does not enforce a delay or vary the question. Evidence for knowledge over time needs a delay (a few days) and a second question on the same fact.

### Data privacy and security
**Verified:** history in `%LOCALAPPDATA%` and OneDrive folders refused; no typed answers or names saved; OCR page images in memory and a temporary folder removed afterwards (earlier run: none left); changes to history need a same-site header; static file traversal blocked (tests); no external requests; 0 npm vulnerabilities.
**Findings:**
- Host header is not validated. A request with `Host: evil.example` still returned the saved history (probe, confirmed). A malicious website using DNS rebinding could in theory read progress data. Local-only impact.
- The saved "book" label comes from the PDF title, or from the file name when no title is found (`structure.js:89`). A file named after a child would be saved. Confirmed by code.
- `/api/extract` accepts cross-site POSTs (confirmed, low impact: a site could make the computer process a file it supplies).
- The history file is plain, unencrypted JSON, readable by anyone using the computer (assumption: acceptable for a family PC).

### Accessibility
**Verified in code:** language attribute, skip link, visible focus, labels on inputs, headings, reduced-motion rule, large touch targets, dark mode, no layout overflow at 375 pixels, inline delete confirmation (no pop-ups).
**Not verified:** screen reader use (the matching dropdowns showed generic names in one browser check), full keyboard path through every new screen, colour contrast of every label, 200% zoom, dyslexia-friendly options, languages other than English. Confirmed untested.

### Child-friendly experience
**Verified:** one question per screen, progress bar, big buttons, no answers shown during the quiz, "another go" label in practice.
**Assumptions:** the quiz is text-heavy with the book's wording and no encouragement or variety; a 9-year-old may find it dull or hard to type on a keyboard. No child has seen it.

### Commercial readiness
**Verified:** works offline with no running costs; two small permissive dependencies; local privacy is a selling point.
**Gaps (confirmed):** Windows-only photo reading, technical install, no licence or README, no packaging, no support route, no backup, no multi-device use.
**Assumptions to test:** parents will pay for a revision check; photographed textbooks are the main input; handling copyrighted textbook photos locally is acceptable (not legally checked); competitors are not compared.

## 6. Findings table
Likelihood × impact, each 1–10. Under 5 = log only.

| # | Finding | Where | Status | L | I | Score | Action |
|---|---|---|---|---|---|---|---|
| 1 | No real user, parent timing or educator rating | whole product | Confirmed gap | 9 | 7 | 63 | Pilot (below) |
| 2 | Hard to start: Node, terminal, launcher unverified, no README | `Start-Revision-Ready.cmd`, `package.json` | Confirmed | 9 | 6 | 54 | Verify launcher, write a one-page start guide |
| 3 | Retest repeats the same question after the answer was shown | `progress.js`, `explain.js` | Confirmed by design | 8 | 6 | 48 | Enforce a delay; add a second question on the same fact |
| 4 | Child cannot use own phone/tablet | `start.js` binds 127.0.0.1 | Confirmed | 8 | 5 | 40 | Decide the device model before building |
| 5 | No way to remove or swap a bad question | `viewReady` preview | Confirmed | 7 | 5 | 35 | Add remove/swap in the preview |
| 6 | Photographed-text check time unmeasured | review screen | Unmeasured | 7 | 6 | 42 | Time 3–5 parents |
| 7 | PDF only; parents have photos | upload | Confirmed | 8 | 4 | 32 | Accept JPG/PNG, several at once |
| 8 | Windows-only OCR | `ocr-windows.js` | Confirmed | 6 | 5 | 30 | Decide target platforms |
| 9 | Report page long and jargon-heavy | `viewReport` | Suspected | 7 | 4 | 28 | Parent wording test; summary first |
| 10 | Screen reader / keyboard coverage untested | UI | Confirmed untested | 5 | 5 | 25 | One accessibility pass |
| 11 | True/false on direction lists can be ambiguous | `understand.js` | Confirmed | 4 | 5 | 20 | Drop true/false for overlapping directions or label "according to the book" |
| 12 | Saved book label may contain a name from a file name | `structure.js:89`, `saveResult` | Confirmed by code | 4 | 5 | 20 | Let the parent confirm a generic label |
| 13 | `app.js` is one 1,475-line file | `public/app.js` | Confirmed | 6 | 3 | 18 | Split views when next changed |
| 14 | Questions inherit the book's typos | generator | Confirmed | 5 | 3 | 15 | Parent edit step already exists; surface it |
| 15 | Host header not validated (DNS rebinding) | `server.js` | Confirmed (probe) | 2 | 6 | 12 | Check Host is localhost |
| 16 | Duplicate flag `isPractice` and `mode` | `app.js` | Confirmed | 3 | 2 | 6 | Log only |
| 17 | `/api/extract` accepts cross-site POST | `server.js` | Confirmed | 2 | 2 | 4 | Log only |

## 7. The five highest-value improvements
1. **Pilot with 3–5 real parents and a teacher** on 2–3 chapters, including at least one photographed. Measure: setup time, checking time, number of questions removed or doubted, parent understanding of the report, child reaction. Have the teacher rate every question. This replaces assumptions with evidence and decides everything else.
2. **Make it startable:** verify the double-click launcher, write a one-page "How to start" guide, add a licence, and decide whether the child will use the same computer or a phone (if a phone, add a protected local-network mode with a PIN; that needs its own security review).
3. **Let the parent remove or swap a question** in the preview, and surface "fix the book's typo" there. This is the cheapest way to build parent trust.
4. **Accept phone photos directly** (JPG/PNG, several at once) and reduce checking time, since the photographed book is the main use case and the check step is the main burden.
5. **Make retests mean something and tighten privacy:** require or strongly prompt a delay, ask a second question on the same fact instead of the identical one, check the Host header, and let the parent confirm a generic book label.

## 8. Separating what is known from what is assumed
**Verified this review:** file sizes and test file count; `npm audit` 0 vulnerabilities, nothing outdated; server binds 127.0.0.1; Host header not checked (probe); cross-site POST to extract accepted (probe); history changes require same-site header (code and earlier tests); CSP header present; no browser storage or external requests in the client (search); no README or licence file; accessibility attributes present (counts); title from file name (code); the true/false ambiguity example (earlier generated output).
**Taken from earlier verified runs, not repeated here:** 105 passing tests, the real-chapter measurements, browser journeys, OCR cleanup. I did not re-run the test suite because no code changed since the last full run.
**Assumptions:** parent and child experience, wording, willingness to pay, legal position on textbook content, how engaging the quiz is, how the app behaves on other computers.

## 9. What could not be checked
- Any use by a real parent, child or teacher.
- Screen readers and other browsers or devices.
- The double-click launcher.
- Behaviour with other textbooks, other layouts, handwriting or non-English text.
- Performance on slower computers; legal review; competitor comparison.

## 10. First fix
Run the pilot (improvement 1), but before it do the 20-minute basics that stop a pilot parent getting stuck: verify the launcher and write the one-page start guide.
