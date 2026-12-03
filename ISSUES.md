# Issues

## Stage 3A — Pilot readiness (latest)
Closed from PRODUCT-READINESS.md: launcher unverified (now verified, plus a stop file); Host header not validated; cross-site upload accepted; file name saved as book label; no way to remove or swap a question; ambiguous true/false and matching; quick checks counted as retests; no start guide.

Open (new or still open):
- **Pilot with real parents, a teacher and a child has not happened** (9 × 7 = 63). Everything above is untested with people; the guide and wording especially.
- **Retests repeat the same question** (8 × 5 = 40): even a later retest can reflect remembering the report; a second question on the same fact is not built.
- **Child needs the parent's computer** (8 × 5 = 40): the app listens only on this computer, by design; a phone or tablet mode would need its own security work (PIN, local network).
- **Photographed-text checking time unmeasured** (7 × 6 = 42).
- **Phone photos must become a PDF first** (8 × 4 = 32): JPG/PNG upload not built.
- **Windows-only photo reading** (6 × 5 = 30).
- **Setup screen still shows a title taken from the file name** (3 × 2 = 6): display only, never saved.
- **The browser-opening line of the launcher was not exercised** (3 × 3 = 9): switched off in the check to avoid opening your browser.
- **Fewer true/false and matching questions on some books** (5 × 2 = 10): the price of removing ambiguity; the missing-word, meaning and reason types remain.
- **No licence file or README** (4 × 3 = 12): the quick-start guide covers parents; a developer README is not written.
- **Screen reader and keyboard coverage of the new review screen untested** (5 × 4 = 20).
- **Empty folder `rr-audit` in the Windows temp folder** left from Stage 1.5 (harmless; delete when convenient).

## Stage 2 — Priority 6
Done and verified: anonymous learner codes, local history outside OneDrive, test / retest / practice kept apart, topic and Recall-vs-Understanding progress, retest comparison (same objective and support level only, 3-question rule), dashboard, delete one / clear learner / remove learner / delete all, renamed diagnostic labels. One defect fixed (my API test wrote to the real folder).

Open:
- **Parent has not used the dashboard** (10 × 3 = 30): wording and layout untested with a real parent.
- **Short-term memory** (7 × 4 = 28): an immediate retest overstates retention; the report says so; a delay is only suggested.
- **Retests are same-form only** (6 × 3 = 18): a fact first missed by typing must be typed correctly to show as improved.
- **Only this computer** (6 × 3 = 18): no backup or move to another device; deleting the folder deletes the history.
- **Understanding comparison rarely reaches 3 questions** (7 × 2 = 14) on this chapter.
- **Book identified by its title** (4 × 2 = 8): a renamed file counts as a different book in the list.
- **No trend charts** (5 × 2 = 10); **codes not tied to children** (5 × 2 = 10); **no export** (3 × 2 = 6).

## Stage 2 — Priority 5
Done and verified: follow-ups for every missed fact, practice quiz covering all misses, labels (spelling only / recognised but not recalled / not known / right this time / right on the second try). One defect fixed on the way (half a name offered as an option).

Open:
- **One retry is thin evidence** (10 × 4 = 40): labels point the way but do not prove knowledge; the report says so.
- **Retried choice questions can be guesses** (6 × 3 = 18): labelled "may be a guess".
- **"Likely spelling" is a similarity rule** (4 × 2 = 8).
- **A few follow-ups fall back to typing** (1% on the real chapter) when too few fair options exist (8 × 1 = 8).
- **Follow-ups only when the parent starts practice** (6 × 3 = 18); no reminder or schedule (Priority 6).
- **Children have not used it** (10 × 3 = 30).

## Stage 2 — Priority 4
Done and verified: "What the book says" box for every missed answer (right answer, exact quotes with page, book reason or "does not explain why", word-list meaning, simpler words from book pieces, concept to revise, page photo). One defect fixed (definitions called unexplained facts).

Open:
- **Most explanations are just the quoted sentence** (8 × 3 = 24): the real chapter gives reasons for few facts. Richer explanations would need a teacher or an AI model.
- **"Revise" can name a weak word** (4 × 2 = 8) when the hidden word was weak.
- **Nearby-reason link is a word-overlap guess** (2 × 4 = 8); labelled "may explain it". None occurred on the real chapter.
- **Child-friendliness not tested with a child** (10 × 3 = 30).

## Stage 2 — Priority 3
Done and verified: word meaning, matching, true/false and "which reason" questions, labelled Recall or Understanding; Mixed / Missing-words-only choice; Recall/Understanding split in the report. Two defects fixed (trailing space in options; a dash sentence read as a word-list entry).

Open:
- **Understanding is only partly assessed** (10 × 5 = 50): "which reason" checks recognition of the book's reason; no explain-in-your-own-words or new-situation questions (would need a person or an AI model).
- **Patterns are narrow** (6 × 3 = 18): lists must look like "X and Y in the north"; many books will give few or no extra questions.
- **Wrong reason options may be partly true in real life** (3 × 4 = 12). The prompt asks for the book's reason; the parent preview shows them.
- **Matching is all-or-nothing in the score** (4 × 2 = 8); the report does show how many pairs were right.
- **Matching selects show "Choose…" as their accessibility name in one tool check** although each has a visible label (2 × 3 = 6). Screen reader not tested.

"Only recall questions" from Priority 2 is partly addressed.

## Stage 2 — Priority 2
Done and verified: whole names hidden together, unclear names left alone, one question per fact, spelling variants treated as one answer, fairer wrong options, parent-approved alternative answers (preview box and report button), "Please check these answers" list, no verdict from fewer than 3 questions. Two defects fixed on the way (false "same fact" for liquid/gas; "Earlier Indira" taken as a name).

Open:
- **Wrong options of a different kind that rules cannot see** (4 × 3 = 12): a town among countries, "Northern India" among place names.
- **Approved alternatives are not remembered after the quiz** (6 × 2 = 12). Needs saving (Priority 6).
- **"I checked it" trusts the parent completely** (3 × 6 = 18). A damaged line confirmed without fixing can become a question. Possible later step: ask again when a confirmed line still contains a doubtful word.
- **Only recall questions** (10 × 6 = 60). Priority 3.

Fixed earlier and still valid: "Same fact asked twice", "Half a name hidden" and "Wrong options that give the answer away (country among months)" from round 2 are closed.

## Stage 2 — Priority 1
Done and verified: page photo beside the text, doubtful-word highlighting, misread-heading hints, one-tap "I checked it", blur / very blurry / missing-text / cut-edge / order warnings, mixed PDFs. Two defects fixed on the way (heading dropped when spaced generously; first typed heading taken as title in mixed PDFs).

Open:
- **Parent checking time unmeasured** (10 × 4 = 40). Needs a stopwatch and a real parent.
- **Real words misread as other real words are missed** (4 × 7 = 28): "Mayor June". Only a person reading against the photo catches these.
- **About 11% of correct sentences are still marked** (5 × 2 = 10), mostly near photo edges. Target was 10%.
- **Quoted foreign words are doubted** (2 × 1 = 2): "mausim". Harmless; the parent glances and moves on.
- **Blur thresholds rest on 5 pages** (3 × 3 = 9). Should be rechecked with real blurry photos.
- **Photos only via PDF** (6 × 3 = 18). JPG/PNG upload not added.
- **Word list is English only** (3 × 5 = 15). Hindi or other languages would be doubted throughout.

## From real textbook validation, round 2
Awaiting owner:
- **Approve `STAGE-2-PLAN.md`** and answer its four decisions.
- **Check "15,467 km" on page 1 against the book**: its first digit sits on the cut edge of the photo.
- **Retake page 1** with the left edge inside the frame, and page 2 with the right edge inside, then re-upload. The cut-off letters cannot be recovered from the current photos.
- **Time a real parent** checking the 4 pages.

Open:
- **Unflagged OCR errors remain** (frequency 6 × severity 7 = 42): "Tamil fadu", "middleof", "Mayor June", a run-together sentence. Needs a word-list check (Stage 2, Priority 1).
- **Correct sentences flagged unnecessarily** (5 × 3 = 15): 5 of about 55 on this chapter.
- **Same fact asked twice** (4 × 4 = 16): the book spells one country two ways, so the app sees two different answers. Stage 2, Priority 2.
- **Half a name hidden** ("Sri _____", "Tamil _____") (5 × 3 = 15). Stage 2, Priority 2.
- **Plain words still hidden sometimes** ("blow", "country") (5 × 3 = 15).
- **Wrong options that give the answer away** (4 × 4 = 16): a country among months.
- **Sentences starting with "It" or "They" are skipped**, which loses facts such as the name "Kalbaisakhi" (4 × 3 = 12). Needs joining with the sentence before.
- **Short words cannot be hidden** (under 4 letters), so "loo" is never the answer in the main text (3 × 3 = 9). It is asked through the word list instead.
- **Too few questions per topic for a "weak concept" verdict** (8 × 4 = 32): 10 questions over 8 topics.
- **Stage 1.6 paused**: mixed PDFs and blur warnings not finished. `image-quality.js` is written but not connected.

Fixed this round: two new damage checks (no-vowel words, a line glued across columns), page numbers kept for corrected sentences, topic name and chapter subject no longer hidden, "There are…" and five-word facts usable, list-introduction lines skipped, report labels no longer suggest mastery.

Scores: how often it would happen (1–10) × how bad (1–10). Items below 5 are logged and left alone.
Last updated after Stage 1.5 validation.

## OCR for photographed pages — built; open items
OCR was built after the real textbook test (owner approved). The real chapter (`India_Location_and_Climate_Class5_Textbook.pdf`, 4 phone photos) now goes through the app. Open items found on that chapter:
- **A misread word that is still a real word cannot be detected** (frequency 5 × severity 8 = 40). Only the parent review catches it. The review screen says so; nothing forces the parent to read it.
- **Parent review time is unmeasured** (frequency 10 × severity 4 = 40). Checking 73 sentences may take far longer than the two-minute target. Needs a real parent.
- **Page 1 style layouts** (4 × 6 = 24): two short columns above a map came out jumbled and were not flagged. OCR also missed one line there.
- **Misread headings** (4 × 3 = 12): "Summer" was read as "Sununer" and "Time To Recall" as "Time To 0". The parent can rename topics.
- **A missed heading** (3 × 3 = 9): "Location and Extent" was not recognised, so its text sits under "Introduction".
- **Over-flagging** (5 × 3 = 15): when a cut-off line runs into its neighbours, the whole run is marked `??`, holding back some good sentences.
- **Hyphenated words at line ends are joined** (4 × 2 = 8): "north-" + "west" becomes "northwest" although the book prints "north-west".
- **Windows only, one language** (3 × 5 = 15): OCR uses the Windows display language. Other computers get the refusal message.
- **PDF only** (6 × 3 = 18): a parent with photos must first turn them into a PDF. Direct JPG/PNG upload is on the later list.
- **Tested on one real chapter only.**

What the OCR feature had to handle, learned from the first experiment on this chapter (kept for reference):
  - **Misread words become wrong facts.** The wind name "loo" was read as "100", which produced a question whose "correct" answer was 100. A parent review step before the quiz is essential.
  - **Text cut off at the photo edge** ("argest", "ounded" on page 1) and curved lines near the book's spine. Needs a warning and a "retake the photo" hint.
  - **Map labels, picture captions and page footers** were turned into 16 false topics alongside the 6 real headings. Needs noise filtering.
  - **Headings cannot be found by text size** in a photo; a different rule is needed.
  - **Activity and discussion boxes, bullet lists and the "New Words" word–meaning list** need their own handling.

## Blocked — needs the owner
- **Human check of the OCR result**: upload the real chapter with the file picker and read the "Check the text" screen against the book.
- **A real chapter with selectable text** (for example a publisher's or school's digital PDF) would let the existing reader be tested on real material now.
- **Actual file picker and drag-and-drop not exercised.** The automated browser cannot operate the Windows file dialog. Needs one manual upload.
- **Double-click launcher unverified** (`Start-Revision-Ready.cmd`). An automated check failed to launch it; not yet known whether the launcher or the check was wrong. `npm start` works. Checking was deferred by the owner.

## Open — design decisions, not quick fixes
- **Only factual recall is tested** (frequency 10 × severity 6 = 60). Every question hides one word in a sentence copied from the notes. Understanding and application are not assessed. See "Educational evaluation" in PROJECT-HANDOVER.md. Fixing this is Stage 2 work (new question types or an AI generator).
- **Synonyms are marked wrong** (frequency 5 × severity 4 = 20). Typing "constant" for "continuous" is marked incorrect. Mitigated by the parent override; a real fix needs a synonym list or AI marking.
- **Wrong options can still be a different kind of word** (frequency 2 × severity 2 = 4 on the science sample at 3.8%; frequency 3 × severity 2 = 6 on the geography sample at 13.5%). Much improved in Stage 1.5; the remainder needs real grammar tagging.
- **Easy level allows guessing** (frequency 10 × severity 2 = 20). With four options a child scores about 25% by chance. The report does not correct for this. Use Medium or Hard for a firmer picture.
- **Thin evidence per topic** (frequency 7 × severity 3 = 21). A 5 or 10 question quiz gives 1–3 questions per topic. The report warns below 3 questions, but 3 is still very little.

- **Mixed layouts** (5 × 4 = 20). A page that is partly one column and partly two (without a full-width heading between them) may still be read in the wrong order. Columns closer together than about 10 points may not be detected. Three or more columns are not handled.
- **Weak hidden words ending in "-ed"** (4 × 2 = 8). "experienced" was still hidden in one experimental question from the real chapter. Penalised, not removed.
- **Word–meaning lists are not understood** (5 × 3 = 15). A glossary line such as "Peninsula – A piece of land…" is treated as an ordinary sentence.

## Fixed after the real textbook test
- **Two-column pages were read straight across, gluing the columns together** (7 × 9 = 63). On a two-column PDF with real text this produced false sentences such as "The Sahara is the is called its mouth". The reader now detects the gap between columns and reads the left column, then the right; full-width titles restart the columns. Covered by 5 new tests. Verified on a synthetic two-column PDF only.
- **Finish had to be pressed twice** on the last question when it had just been answered (9 × 3 = 27). The blank-answer check used a list made before the answer was given. Fixed and verified in the browser; the blank-answer warning still works.
- **Scan/photo refusal message** now says plainly that the PDF contains pictures of pages and asks for one where the words can be selected.
- **Trivial or weak answers**: a word that appears throughout the chapter (for example "India" in a chapter about India) and "-ed" words are now less likely to be hidden.

## Fixed in Stage 1.5
- Adverbs and direction words ("beneath", "slowly", "together", "upwards") are no longer hidden. Measured 0.9% and 5.2% of questions before, 0% after.
- Wrong options are now drawn first from the notes' key terms and matched to the answer's kind of word. Mismatches fell from 30.6% to 3.8% (science sample) and 47.4% to 13.5% (geography sample).
- The same answer appearing twice in one quiz fell from 1.4% and 3.3% to 0.3% and 0%.
- Sentences starting "For example", "As a result" and similar are no longer used as questions (they lean on the sentence before).
- Easy level no longer promises "four options"; it says "a short list". A note explains that the level changes the help given, not the notes used.
- Printing from a device in dark mode now uses the light palette (was at risk of printing dark cards). Not confirmed on paper.
- Earlier: the "Left blank" badge was drawn with an underline.

## Logged, left alone
- **"Words to learn" keeps the capital letter** when the word started its sentence, e.g. "Glucose" (7 × 0.5 = 3.5). Lower-casing risks spoiling real names.
- **Thin-evidence note repeats on every topic** in a short quiz (4 × 1 = 4). Honest, but noisy.
- **A word from a skipped sentence can appear as a wrong option** (2 × 1 = 2), e.g. "shapes" taken from a question in the notes.
- **The printed report still says "You can change any mark under Every answer"** (3 × 1 = 3). Harmless on paper.
- **No export other than printing** (3 × 1 = 3). "Print this report" opens the browser's print dialog, where "Save as PDF" is available. There is no separate download button.


# Version 3 (Phase 1): found and logged on 2026-11-17

Scores are likelihood 1-10 times impact 1-10. Under 5: logged, code left alone.

| Issue | Likelihood x impact | Decision |
|---|---|---|
| **A photographed PDF peaks at about 331 MB for a few seconds** (app 200 MB + Windows reader helper 166 MB) on a computer with little free memory. Same code as v2.1; measured on the real chapter. | 7 x 3 = 21 | **Not fixed in Phase 1** (existing behaviour, outside the five upgrades). Next step: measure page by page and lower the page picture size or read pages one at a time; re-measure. |
| "Accept and remember" is offered for any typed word, including nonsense. A parent could remember a wrong word. | 2 x 3 = 6 | Left. It is a separate button, never the default, shown in the report as "remembered", and reversible under Progress, Answer key. Watch in the pilot; consider asking "Are you sure?" if parents slip. |
| "Might be right" can offer a related but different word (for example iron / irony). It is only a suggestion. | 2 x 2 = 4 | Logged, left alone. |
| The labelled set for "Might be right" was written by the rule author, so 100% recall is optimistic. | n/a (measurement caution) | Re-measure with real wrong answers from the pilot. |
| Facts that are "not due yet" have no quick-check button in the new list. The older "quick check now" on each saved result still works. | 3 x 1 = 3 | Logged, left alone. |
| The "saved progress file was damaged" banner stays until the app is restarted, even after a fresh start works. (Existing, seen while preparing test data.) | 2 x 1 = 2 | Logged, left alone. |
| One sentence = one fact: two different questions taken from the same sentence in different quizzes share one place on the ladder. | 3 x 2 = 6 | By design (a different word in the same sentence is the same fact). Watch in the pilot. |
| A "different question" is not known to be as hard as the first. | n/a (limit of the method) | Stated on screen and in the test record as "same fact, same kind of help". |

## Validation sprint 2026-11-18 (v3.0.0-alpha.2)
Fixed: long data-folder path widened the Progress page on a phone (3 x 6 = 18; fixed in styles.css).
Improved: photographed pages are now read one page at a time; the Windows reader's peak fell from about 156 MB to about 118 MB, same text.
Open:
- **Photographed PDFs peak near 285 MB (app 165 + reader 118), over the 150 MB target** (6 x 4 = 24). Lower page sizes lose about 2% of words and did not shrink the app's memory reliably. Would need a different engine or image path. Typed PDFs are within 150 MB.
- **Facts, not objectives, in the schedule (limitation 9)** (4 x 3 = 12): two hidden words in one sentence count as one fact, so one right answer can move both. Revisit after the pilot.
- **Print layout not seen on paper** (3 x 3 = 9).
- **New wording untested with parents** (7 x 5 = 35): Might be right, Answer key, Due for revision, stronger evidence (forms now ask).
- **Pilot with real people has not happened** (still 9 x 7 = 63).
