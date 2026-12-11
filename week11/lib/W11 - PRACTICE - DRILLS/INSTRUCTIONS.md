# W11 Drills: basics, lists, text fields, forms

**Optional, not graded, about 1 h 30.** Nothing to submit.

- **Drills 1 to 6:** the basics Friday's practice uses everywhere: imports, setState, getters, conditions, enums, callbacks.
- **Drills 7 to 9:** W10 catch-up (a long list, a text field controller) and two W11 skills that Friday's practice doesn't ask you to code (`onSubmitted`, `Form` with validators, including comparing two number fields).

## How to run

1. Open **this folder** in VS Code (File > Open Folder).
2. Terminal: `flutter pub get`
3. Terminal: `flutter run -d chrome`
4. Pick a drill: in `lib/main.dart`, change `const String run = 'drill_2b';` to the drill you want (`'drill_3b'`, `'drill_7a'`...), save, then press `R` in the terminal (hot restart).

The web files are already in this folder: skip `flutter create`.

## The drills (`lib/drills`)

| Drill | Skill | Files |
| ----- | ----- | ----- |
| 1 | Import a class from another file | drill_1a, drill_1b |
| 2 | A value that changes on screen (`setState`) | drill_2a, drill_2b |
| 3 | Getters: a value computed from the state | drill_3a, drill_3b |
| 4 | Conditions: `if` and `? :` to show one widget or another | drill_4a, drill_4b |
| 5 | Loop on an enum, use its fields | drill_5a, drill_5b |
| 6 | A callback that sends a value to the parent | drill_6a, drill_6b |
| 7 | A long list | drill_7a |
| 8 | Text fields: controller, Enter key | drill_8a, drill_8b |
| 9 | A Form with validators | drill_9a, drill_9b |

- Go in order. Already sure about a skill? Skip to the next one.
- The first lines of each file are **the problem**.
- **Problem says "red line": done = no red line.** No need to run it, and its red line doesn't stop the other drills.
- **Any other problem: run the drill first** and see the problem with your own eyes. **Done = the app does what the problem says.**
- Stuck? Read the **hint** (drills 7 to 9 have 2: read Hint 1 first). Still stuck after 5 minutes: ask your partner, or bring your question on Friday.
- When it works, write one line under the problem: `// Fix:` what you changed, and why, in your own words.
- **AI may explain things to you, but it must not write your code.** On Friday I may ask you why your fix works.

Lost in a file? Format it, it shows you the bug: **Shift+Alt+F** (Windows) / **Shift+Option+F** (Mac).

Red word you didn't write wrong? Click on it, then on the **💡** (or **Ctrl+.** / Mac: **Cmd+.**): VS Code proposes a fix, like "Import library". Always read what it proposes before you click.
