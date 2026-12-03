# Pilot ready: Revision Ready AI v3.0.0-alpha.2

**Accepted for supervised pilot testing on 2026-11-18.** Run by the developer or a trusted adult beside the family. Not for unsupervised use, not for public release.

## How to run it
- **Start:** double-click `Start-Revision-Ready.cmd` (port 3310). It needs Node.js 22.13 or newer; on first run it installs the PDF reader and needs the internet once. **Stop:** close the black window, or double-click `Stop-Revision-Ready.cmd` (stops only this app's own server). Saved progress is kept.
- Saved data: `%LOCALAPPDATA%\RevisionReadyAI-v3\` (never shared with v2.1, which uses port 3210).
- Use `pilot/PILOT-PROTOCOL.html`, the parent guide and the feedback form and checklist.
- Recovery and backup: `RECOVERY-GUIDE.md`. Backup: `backups/RevisionReadyAI-v3.0-alpha.2-2026-11-18-source.zip` with its checksum.

## Known limitations (read before each session)
1. **Memory with photographed PDFs (accepted provisionally).** A photographed PDF peaks near **285 MB** (app about 165 MB plus the Windows reader about 118 MB) for a few seconds, over the 150 MB target. Typed PDFs stay under 150 MB. Close other programs; use up to 20 photographed pages; watch for slowness and note it on the form. To be revisited after the pilot.
2. **Nobody real has used v3.** The wording of "Might be right", "Answer key", "Due for revision" and "stronger evidence" is untested with parents or children.
3. **"Different question about the same fact" is not measured difficulty.** It means the same fact and the same kind of help. A teacher should judge fairness (see the checklist).
4. **The schedule works on facts, not single questions.** Two hidden words in one sentence count as one fact.
5. **Dates are simulated in tests.** No real 2 to 32 day waiting period has run.
6. **Print layout:** checked 2026-11-18 by printing to PDF with synthetic data: Progress (3 pages) and a report (8 pages) stay inside the page margins with buttons hidden and no cut-off text; the parent guide prints on 2 pages. Not tried on a real printer.
7. **Windows only for photographed pages;** phone photos must first be saved as a PDF; the child needs the parent's computer (the app listens only on this computer).
8. **Remembered answers are shared by every learner on this computer** and are reversible under Progress, Answer key.
9. **No real AI.** The optional helper is off and only a pretend test provider exists. Nothing is sent online.
10. **Question quality for a real chapter is only as good as the text.** Photographed text must be checked by a parent first.

Open issues with scores: `ISSUES.md`. Test record: `V3-TEST-RESULTS.md` (201 of 201 pass).
