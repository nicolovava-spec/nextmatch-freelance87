# NextMatch freelance 0.9.7 — Sports archive and post-match updates

- Added a persistent "Archivio partite" section inside Agenda, separate from the public fixture search.
- Imported sports fixtures are saved as sports-linked work records with SportsEvents24 event ID, date, home/away teams, competition, sport and venue.
- Archive filters: all, upcoming, completed. Cards include team crests (TheSportsDB when available), saved service/company/role, result and scorer list.
- Added per-match and archive-wide result refresh.
- On app launch and foreground return, NextMatch checks up to five past imported fixtures that have not been refreshed in the last six hours.
- SportsEvents24 is queried for recent published results (API date window: last 7 days to next 30 days). TheSportsDB is used to match football fixtures by teams/date and retrieve the match timeline for goal scorers.
- Result and scorer data are shown only when supplied by the sources. Coverage, match matching and scorer detail vary by competition; no automatic result is fabricated. If sources have no data, the archive indicates that the result is awaiting an update.
- Automatic checks run when the app opens/returns to foreground; this is not a guaranteed background push notification while the app is closed.
- versionCode 16, versionName 0.9.7.
