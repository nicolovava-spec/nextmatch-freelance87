# NextMatch freelance 1.0.3 — Diretta.it match bubble

- Added a Diretta.it preview bubble directly below every sports fixture card and inside the fixture detail sheet.
- Bubble shows Diretta.it branding/official Open Graph preview artwork and a match-specific search link built from home team, away team, date and competition.
- If the event provider supplies a verified direct Diretta.it match URL (direttaUrl, matchUrl or url), that exact URL is used; otherwise the bubble clearly opens a targeted search for the match on Diretta.it via Google, not a fabricated direct match URL.
- Direct external page embedding is not used because Diretta does not provide a documented embed/API contract and its page may block iframe embedding. The bubble opens the official match page/search in an external browser.
- versionCode 22, versionName 1.0.3.
