# W12 Drills: form validation, numbers, checkboxes, navigation

**About 1 h 30.**

- **Drills 1 to 4:** forms. Check what the user typed or ticked before you use it.
- **Drills 5 to 7:** navigation. Tabs, push and pop, and choosing the next screen.

## How to run

1. Open **this folder** in VS Code (File > Open Folder).
2. Terminal: `flutter pub get`
3. Terminal: `flutter run -d chrome`
4. Pick a drill: in `lib/main.dart`, change `const String run = 'drill_1b';` to the drill you want (`'drill_2b'`, `'drill_5a'`...), save, then press `R` in the terminal (hot restart).

The web files are already in this folder: skip `flutter create`.

## The drills (`lib/drills`)

| Drill | Skill | Files |
| ----- | ----- | ----- |
| 1 | Validation with a `Form` | drill_1a, drill_1b |
| 2 | Validation with a simple controller (no `Form`) | drill_2a, drill_2b |
| 3 | Read an integer, handle a wrong number (`parse`, `tryParse`) | drill_3a, drill_3b |
| 4 | Checkboxes: 2 boxes must be ticked | drill_4a, drill_4b |
| 5 | Add a tab to an existing navigation bar | drill_5a, drill_5b |
| 6 | Open a screen and come back (`push`, `pop`) | drill_6a, drill_6b |
| 7 | Choose the next screen, then go back to Home | drill_7a, drill_7b |

- Go in order. Already sure about a skill? Skip to the next one.
- The first lines of each file are **the problem**.
- **Problem says "red line": done = no red line.** No need to run it, and its red line doesn't stop the other drills.
- **Any other problem: run the drill first** and see the problem with your own eyes. **Done = the app does what the problem says.**
- Use the **exact texts** given in the problem (`'Enter a title'`, `'Check the 2 boxes'`...).
- Stuck? Read the **hint** (some drills have 2: read Hint 1 first). Still stuck after 5 minutes: ask your partner, or bring your question to class.
- When it works, write one line under the problem: `// Fix:` what you changed, and why, in your own words.
- **AI may explain things to you, but it must not write your code.** In class I may ask you why your fix works.

Lost in a file? Format it, it shows you the bug: **Shift+Alt+F** (Windows) / **Shift+Option+F** (Mac).

Red word you didn't write wrong? Click on it, then on the **💡** (or **Ctrl+.** / Mac: **Cmd+.**): VS Code proposes a fix. Always read what it proposes before you click.
