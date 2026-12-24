# Changelog

## 0.1.4 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.3 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.2 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.1 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.0 (2026-12-21)

- First public release. Turns a thesis (.docx) or a Markdown outline into defense slides: pages planned from the speaking time, the thesis's own figures, tables and equations, your school's PowerPoint template or a built-in theme, a check of every number against the thesis, and an editable PPTX with speaker notes plus a Word file with the script and likely questions. Files are processed on your computer.
- All figures and tables of the thesis can be placed on request; two small ones share a slide when time is short, and DefenseDeck warns when there are more slides than minutes.
- In VS Code the files are saved next to the thesis and one click shows them in their folder. Exporting again updates the same files unless you edited them.
