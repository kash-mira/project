# Revision Ready AI — Stage 2 plan

**Status (approved by the owner):** Priority 1 done and verified. Priority 2 done and verified. Priority 3 done and verified (fixed-rule types). Priority 4 done and verified (explanations quoted from the book). Priority 5 done and verified (follow-ups and practice). Priority 6 (saving, retesting and progress comparison) done and verified. All six Stage 2 priorities are built; what remains is testing with real parents and children. **Stage 3A (pilot readiness) is also done and verified**: working launcher and stop file, Host and origin checks, no file-name book labels, parent remove/replace/review of questions, no ambiguous true/false or matching, quick checks kept apart from later retests, and a one-page parent guide. See PROJECT-HANDOVER.md. See PROJECT-HANDOVER.md. Decisions made: fixed rules first with room for a local or paid AI later (nothing installed, nothing paid); local saving allowed with an anonymous learner code, date, topic, question type and scores only, plus delete and clear-history; mixed PDFs and blur warnings finished as part of Priority 1. Details of what was built are in PROJECT-HANDOVER.md.

Written after validating the app on one real chapter: Class 5 Social Studies, "India — Location and Climate" (4 photographed pages). Nothing in this plan has been built.

## Where the app stands today
- It reads PDFs with real text, and photographed pages through Windows OCR with a parent check.
- Every question is one sentence from the book with one word hidden. That tests **recall of a word**. It does not test understanding or application.
- The report says which words were missed and which lines to re-read. It keeps no history.

## Guiding rule for Stage 2
Educational accuracy first. A new question type is only added if every question can still be traced to a sentence in the book and shown to the parent. Nothing is added that could state something the book does not say.

## Priorities

### Priority 1 — Make the text trustworthy faster (reduces parent correction time)
Why first: every later feature depends on correct text, and checking 73 sentences by hand is too slow.
- Show the page photo beside the extracted text on the review screen, so the parent compares on screen instead of with the book.
- Highlight doubtful words, not whole lines, using a free offline English word list plus the names the chapter itself repeats.
- Let the parent accept a whole topic with one tap when nothing in it is highlighted.
- Give photo advice when a page is cut off or blurry ("retake page 1: left edge missing"). The blur measurement is already written but not connected.
- Accept photos directly (JPG/PNG, several at once), not only PDFs.

Acceptance criteria:
- On the real chapter, at least 90% of the sentences that differ from the book are flagged, and no more than 10% of correct sentences are flagged. (Today: about 80% and about 10%.)
- A real parent finishes checking the 4-page chapter in 5 minutes or less. Measured with a stopwatch, not estimated.
- No change is made to the text unless the parent makes it.

### Priority 2 — Accept alternative correct answers
Why: today "rain" for "rainfall" and "infertile" for "barren" are marked wrong, and "Sri Lanka" is asked as "Sri _____".
- Parent can add accepted answers to any question in the preview ("also accept: rain").
- Whole names are hidden together ("Sri Lanka", "Tamil Nadu", "Bay of Bengal").
- Spelling variants the book itself uses are accepted both ways (the book prints "Afganistan" and "Afghanistan").
- A second question on the same fact is not asked in the same quiz.

Acceptance criteria:
- A parent-added alternative is marked correct, and the report shows it was an accepted alternative.
- No question in a quiz hides only part of a name.
- No two questions in one quiz test the same fact (checked on the real chapter: the neighbours fact currently appears twice).

### Priority 3 — Questions about meaning, not only missing words
Why: this is the main educational gap. What can honestly be built depends on a decision (see "Decisions needed").
Buildable with fixed rules, traceable to the book:
- **Meaning questions** from the book's own word list: "What is a peninsula?" with the book's meanings as options, and the reverse.
- **Sorting and matching**: match each neighbour to its direction; match each season to its months.
- **True or false from lists**: "Nepal is to the north of India" (true, from the book's list) against a swapped version marked false. Only where the book gives a clean list.
- **Cause questions** where the book uses "as", "because" or "due to": "Why is the south less hot than the north?" with the book's own reason among the options.
Each question is labelled Recall, Understanding or Application, and the report counts them separately.

Not buildable by fixed rules: open "explain in your own words" answers, and true application questions (a new situation). These need a person to write them or an AI model.

Acceptance criteria:
- Every question shows its label and its source sentence with page number.
- On the real chapter, at least 3 of 10 questions are not fill-in-the-blank.
- The owner, as educator, rates at least 8 of 10 questions as fair and clear for Class 5.
- The report never describes recall results as understanding.

### Priority 4 — Follow-up questions and targeted practice
- After a miss, ask the same fact once more in an easier form (options instead of typing), to tell "cannot spell it" from "does not know it".
- Use the book's own repetition: the "Time To Recall" list restates facts from the chapter, so a missed fact can be re-asked from a different sentence.
- Practice quizzes target the missed facts first, then the rest of that topic.

Acceptance criteria:
- Each missed item in the report is labelled as one of: spelling only, recognised but not recalled, not known.
- A practice quiz contains every missed fact at least once.

### Priority 5 — Explanations from the book
- For each missed item show the book's sentence, the sentence before and after it, and the book's word-list meaning if there is one, with the page number.
- No written explanation that is not in the book, unless Priority 3's AI decision allows it and the parent approves each one.

Acceptance criteria:
- Every missed item has a book excerpt and page number. Nothing shown is absent from the checked text.

### Priority 6 — Retesting and progress
- Save each quiz result on this computer only, with no child's name unless the parent types one.
- Compare attempts fact by fact: missed then correct, still missed, newly missed.
- Suggest a retest after a few days.

Acceptance criteria:
- A second attempt shows a comparison for every fact asked in both.
- Saved results can be listed and deleted by the parent; deleting asks first.
- Wording stays cautious: "recalled on 2 of 2 attempts", never "mastered".

## Decisions needed from the owner
1. **Is this priority order right?** In particular: trust in the text (1) before new question types (3).
2. **How should understanding and application questions be produced?**
   - A. Fixed rules only (free, traceable, limited to the forms listed under Priority 3). Recommended first step.
   - B. A free AI model running on this computer (no fees, nothing uploaded, but a download of several gigabytes, slower on an ordinary laptop, quality unknown until tested, every question needs parent approval).
   - C. A paid online AI service (best quality likely, costs money, the chapter text leaves this computer). Not used without your permission.
3. **May the app save quiz results on this computer?** Needed for Priority 6. Today nothing is saved.
4. **Paused work from Stage 1.6**: PDFs mixing text pages and photo pages, and blur warnings. Finish these inside Priority 1, or drop them?

## What will not be claimed
- That a score shows mastery.
- That the app has been tested with children or parents, until it has.
- That results from one chapter apply to other books.
