# AI usage log

Tool: **Claude Code** (Anthropic), run in the terminal on this Mac.

Below is every prompt I gave the AI for this project, in order, word for word. Where a prompt was in Bangla, an English translation follows it.

---

## Prompt 1

The full "Notice 101" assessment brief, pasted as is (the goal, screens, states, UI/UX requirements, must-haves, bonus, data, stack and rules, deliverables, mock API table and the mock JSON), followed by:

> তুমি এটা তৈরি করো, ঠিক আছে? যেহেতু অলরেডি আমাদের ফ্লাটার সব কিছু সেট আপ দেওয়া আছে, এখানে আইফোন আছে আমাদের, এখানে যেভাবে আছে রিকোয়ারমেন্ট সেম টু সেমভাবে করে দাও, ওকে?

*Translation:* "Build this, okay? Flutter is already fully set up and we have an iPhone here. Do it exactly the way the requirements say, okay?"

**What the AI did with it**

- Created the project.
- Chose the architecture described in the README.
- Wrote the code, the tests and the mock data. It fixed the Bangla text from the brief, whose letters had been split apart when the PDF was copied.
- Ran `flutter analyze`, `dart format` and `flutter test`.
- Ran the app on an Android emulator to take the screenshots and the recording.

While checking the app on the emulator, the AI found two real bugs and fixed them, each with a test:

1. "Reload from scratch" kept showing old data. Riverpod 3 keeps the previous data inside the loading and error states.
2. An `AnimatedSwitcher` crashed when its children had the same (null) key.

---

## Later prompts

<!-- Add each further prompt here, one by one, in the same format:

## Prompt N

> exact prompt text

*Translation (if needed):* ...

**What changed:** ...
-->
