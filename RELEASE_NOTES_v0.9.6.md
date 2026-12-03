# NextMatch freelance 0.9.6 — Match centre and team crests

- Redesigned sports search results as match cards with home/away team badges, matchup, score/result when supplied, competition, date/time and location.
- Added match detail dialog with team crests and verified source fields; no invented lineups, statistics or highlights.
- Added direct “Registra questo service” action from match details.
- Team crests are resolved by team name using TheSportsDB public v1 API; badge URLs are cached locally for 30 days. Free API search rate limits apply. If a badge is missing, ambiguous or unavailable, the app displays a team-initial fallback.
- Search data remains sourced from SportsEvents24; team artwork is sourced separately from TheSportsDB. Attribution appears in the event search section.
- versionCode 15, versionName 0.9.6.
