# Manual test script

Setup: iPhone simulator, Proxyman proxying the simulator (SSL proxying on for
the API host), breakpoints enabled. "Fresh install" = delete the app first.

Rule behind the failure rows:
- **Abort the request** → the server never saw it; nothing changed there.
- **Abort the response** → the server did the work; only the app doesn't know.

| # | Path | Steps | Expected |
|---|---|---|---|
| 1 | Happy path | Fresh install → Start → answer all 5 (each question type) | Result: score ring, category title and message; Finish/Retake work |
| 2 | Client validation | Leave a required question empty, tap Submit | No request in Proxyman |
| 3 | Server validation (422) | Breakpoint on submit request, edit answer to an invalid value, Execute | Server message under the input; it clears when the answer is edited |
| 4 | Force quit (B) | Answer 2 questions, force quit, relaunch | Intro shows Resume → lands on question 3 |
| 5 | Lost start reply (A) | Fresh install, breakpoint on start **response**, Abort | Try again on Intro; tap Start → Proxyman shows the **same** sessionId → question 1 |
| 6 | Lost submit request | Breakpoint on submit **request**, Abort | Try again; tap Submit → next question normally |
| 7 | Lost submit reply (G) | Breakpoint on submit **response**, Abort, tap Submit again | Server answers 400 INVALID_QUESTION → app resyncs silently to the next question, no error |
| 8 | Session gone on submit (H) | Breakpoint on submit request, replace sessionId in URL with a new UUID | 404 → back to Intro with notice, Intro shows Start |
| 9 | Session gone on resume (D) | Mid-session relaunch, breakpoint on start request, replace sessionId | 404 → new session starts, "started over" notice |
| 10 | Double tap | Tap Submit twice quickly | One request in Proxyman (also covered by a unit test) |
| 11 | Completed (C/F) | Finish a session, force quit, relaunch | Intro shows Start (id cleared) |