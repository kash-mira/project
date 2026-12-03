# Revision Ready AI v3.0.0-alpha.2 (Phase 1)

| | |
|---|---|
| **Version** | 3.0.0-alpha.2 (`package.json`) |
| **Date** | 2026-11-18 |
| **Status** | **Accepted for supervised pilot testing (2026-11-18)** with the known limitations in `PILOT-READY.md`. Not for unsupervised use or public release. The frozen pilot version is v2.1 (separate folder `Revision-Ready-AI`). |
| **Tests** | 201 of 201 pass: the 119 from v2.1 unchanged, plus 82 new (see `V3-TEST-RESULTS.md`) |
| **Where it runs** | One Windows computer, offline. Nothing is sent online. |
| **Address and data** | http://localhost:3310 and `%LOCALAPPDATA%\RevisionReadyAI-v3\` (v2.1 uses port 3210 and `RevisionReadyAI`; the two never share data) |

## What is new compared with v2.1
1. **"Might be right" suggestions.** When a typed answer is marked wrong but is another form of the book's word (rain / rainfall, evaporate / evaporation, colour / color, northeast / north-east), the "Please check" box says so. It is only a suggestion: no mark changes unless the parent decides. Months, numbers, names, words copied from the question and look-alike wrong words (Arabic / Arabian) are never suggested.
2. **Answer key.** "Accept and remember it for this fact" keeps an approved alternative for that book fact (not for a child) in `answerkey.json`, for every later quiz and retest. Progress shows the list with Remove and Clear. "Delete all saved data" also clears it.
3. **Revision schedule.** Missed facts come back after 2 days; each unaided right answer lengthens the wait to 4, 8, 16, then 32 days. Answers right only from options or with a hint wait half as long. Practice and quick checks never change it. Progress shows "Due for revision" and "Start due retest".
4. **Fairer retests.** A retest asks a different question about the same fact when the book allows (another hidden word in the sentence, or the same answer in a restating sentence). When it cannot, it says "the same question again (weaker evidence)". Results are compared fact by fact, in separate groups.
5. **Optional AI plumbing, off.** A clearly labelled MOCK helper exists for tests only. No real AI service, no key, no network code. A test scans the source to prove it.

## Not in this version
No embedding model, no FSRS, no real AI. Parent guide, pilot forms and recovery guide were not rewritten for the new screens (the recovery guide's folder names and port were updated).

## Requirements, start, stop, test
Same as v2.1: Windows 10 or 11, Node.js 22.13 or newer (checked on 24.22.1), the same two packages. **Start** `Start-Revision-Ready.cmd`; **Stop** `Stop-Revision-Ready.cmd`; **Test** `npm test`. Dependencies were copied from v2.1 (`node_modules`), not reinstalled.

## Where things are
| Thing | Place |
|---|---|
| Program | `src/` (rules and server; new: `src/ai/`), `public/` (screens) |
| Saved progress | `%LOCALAPPDATA%\RevisionReadyAI-v3\history.json`, answer key `answerkey.json` beside it. Outside this folder and outside OneDrive |
| Plans | `V3-INTELLIGENCE-PLAN.md`, `V3-IMPLEMENTATION-PLAN.md` (with "Approval and changes" at the end) |
| Test record and measurements | `V3-TEST-RESULTS.md` |
| Source backup | `backups/RevisionReadyAI-v3.0-alpha.2-2026-11-18-source.zip` and its `.sha256.txt` (the alpha.1 backup of 2026-11-17 is kept beside it) |
| v2.1 and its verified backup | the folder `Revision-Ready-AI` next to this one, untouched |

## 3.0.0-alpha.2 (2026-11-18)
Validation sprint on alpha.1: one-page-at-a-time photo reading, phone-width fix on Progress, guide and pilot papers updated for v3, 201 of 201 tests. The 150 MB memory target is met for typed PDFs and not for photographed PDFs (about 285 MB combined). See `V3-TEST-RESULTS.md` and `ISSUES.md`.
