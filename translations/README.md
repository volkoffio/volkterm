# VolkTerm translations

The texts of [VolkTerm](../README.md) for macOS, Windows and Linux, one file a language:

- `de.json`: German
- `ru.json`: Russian
- `zh-Hans.json`: Simplified Chinese

If a text reads wrong or unnatural in your language, please correct it. You need no tools and no programming: open the file
here on GitHub, press the pencil, change the line and propose the change: GitHub makes the pull request for you. An issue with the wrong text and a better one is just as good.

Each line is the English text, then its translation:

```json
"New Session": "Новая сессия",
```

Rules:

1. Change only the right side. The left side is how the app finds the text.
2. Keep what the program fills in: `%@`, `%lld`, `%d`, `{name}`. Each one must be there, and in the same order.
   For another order, number them: `%2$@ … %1$@`.
3. Keep `\n` (a new line) and `\"` (a quotation mark).
4. An empty right side means there is no translation yet, and the app shows the English text.
5. German addresses the person as "Sie", Chinese as 您, Russian as «вы».
6. Names such as VolkTerm, Claude Code, Codex and commands in Latin letters stay as they are.

A correction appears in the next version of the app. The files are written anew with each release, texts of the coming version among them. For a new language, open an issue first: the app has to learn about it as well.

The phone apps and the pages of the bundled mini-apps are not here yet.
