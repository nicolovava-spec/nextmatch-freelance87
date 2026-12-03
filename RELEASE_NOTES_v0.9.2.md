# NextMatch freelance 0.9.2 — hotfix

- Fixed a JavaScript startup error: `selectedCalendarDay` was initialized before the `today()` function's `const` declaration. This temporal-dead-zone error stopped the entire app script, including all navigation tabs.
- Moved selected-day initialization after the `today()` declaration.
- Kept the 0.9.1 calendar, web search, section navigation and biometric changes.
- versionCode 11, versionName 0.9.2.
