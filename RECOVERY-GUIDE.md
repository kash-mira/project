# Recovery guide: when something goes wrong

Written for a parent or pilot organiser. No technical knowledge needed. Nothing here deletes your saved progress unless it says so.

## First, the quick fixes
| What you see | What to do |
|---|---|
| Double-clicking the start file does nothing, or a window flashes and closes | Make sure the folder was fully extracted from the zip file (not opened from inside it). Try again. If it still closes, go to "Reinstall the program from the backup" below. |
| "Node.js is not installed" or "too old" | Install the **LTS** version from nodejs.org, then double-click the start file again. |
| The browser page says "can't reach this page" | The black window may have been closed. Double-click `Start-Revision-Ready.cmd` again and wait 5 seconds. |
| "Port 3310 is already in use" | Another copy is open. Double-click `Stop-Revision-Ready.cmd`, wait 3 seconds, then start again. |
| A blank white page | Press **Ctrl + F5** in the browser. If still blank, stop and start the app. |
| "This PDF contains pictures of the pages…" | The PDF is photos and the photo reader could not run. Check the computer's display language is English (Settings → Time & language → Language). |
| Photo text is mostly wrong | Retake the photos: flat page, good light, whole page in view with a margin, no shadows. |
| The app is slow | Close other programs. Photographed pages take about 1.5 seconds each. |

## Stop everything
Double-click `Stop-Revision-Ready.cmd`. If that fails, close the black window.

## Where your saved progress is
`C:\Users\<your name>\AppData\Local\RevisionReadyAI-v3\history.json`
It is **outside** the program folder and **outside OneDrive**, so reinstalling or restoring the program does not touch it. To look inside: press **Windows key + R**, type `%LOCALAPPDATA%\RevisionReadyAI-v3` and press Enter.

## Back up your progress (separate from the program backup)
Copy the file `history.json` to a USB stick or another safe place. It contains learner codes, dates, topics, scores and the questions that were missed, but **no names and no typed answers**. Treat the copy as private.

## Restore your progress
1. Stop the app.
2. Put your copy of `history.json` into `%LOCALAPPDATA%\RevisionReadyAI-v3` (create the folder if needed). Replace the file there only if you are sure you want to.
3. Start the app and open **Progress**.

## "The saved progress file was damaged"
The app sets a damaged file aside and starts empty. Nothing is deleted. In `%LOCALAPPDATA%\RevisionReadyAI-v3` you will find a file named like `history.damaged-1700000000000.json`. If you have a good backup, restore it as above. If not, send that file to the person running the pilot; it is plain text and can often be repaired.

## Delete saved progress on purpose
Version 3 also keeps `answerkey.json` (words you asked the app to remember) in the same folder. Progress, then **Answer key**, has Remove and Clear; **Delete all saved data** clears it too. Open the app → **Progress** → choose the learner → **Delete this result**, **Clear all results**, **Remove learner**, or **Delete all saved data**. Each asks "Yes, delete" first. Or stop the app and delete the folder `%LOCALAPPDATA%\RevisionReadyAI-v3`.

## Reinstall the program from the backup
1. Make a new folder on the computer (not inside OneDrive is best), for example `C:\RevisionReadyAI-v3`.
2. Right-click the backup file `RevisionReadyAI-v3.0-alpha.2-2026-11-18-source.zip` → **Extract All** → choose that folder.
3. Install Node.js (LTS) from nodejs.org if it is not installed.
4. Double-click `Start-Revision-Ready.cmd`. The first time it downloads the PDF reader (needs internet once).
5. Your saved progress is still there if the same computer user is used (see above).

To check the backup file was not damaged: in PowerShell run
`Get-FileHash .\RevisionReadyAI-v3.0-alpha.2-2026-11-18-source.zip -Algorithm SHA256`
and compare with the number in the `.sha256.txt` file next to it.

## Reinstall only the PDF reader (program files are fine)
Delete the folder `node_modules` inside the program folder, then double-click `Start-Revision-Ready.cmd`. It reinstalls the reader.

## Move to another computer
1. Extract the backup there and start it once.
2. Stop the app. Copy your `history.json` into `%LOCALAPPDATA%\RevisionReadyAI-v3` on the new computer.

## Run the self-check
Open a terminal in the program folder and run `npm test`. You should see **119 pass, 0 fail**. This uses temporary folders only and does not touch saved progress.

## What not to do
- Do not put the program or the progress folder inside OneDrive, Google Drive or Dropbox: the app refuses to save inside OneDrive.
- Do not share `history.json` publicly.
- Do not use the app on a shared computer without a separate learner code for each child.

## Still stuck
Write down what you did, what you saw (a photo of the screen is fine, with no names visible), and the time. Give it to the person running the pilot.
