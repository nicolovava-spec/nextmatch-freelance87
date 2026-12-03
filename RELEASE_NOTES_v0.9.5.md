# NextMatch freelance 0.9.5 — Sports fixtures search

- Replaced the generic Google-only date search with a structured fixture search.
- Search by date, sport, competition text and city text for Italy.
- Supports automatic fixture lookup for football, basketball, volleyball and rugby through SportsEvents24 public beta API.
- Shows teams, date/time, tournament and location when supplied by the data source.
- Import action pre-fills a new NextMatch work record with event title, date/time, sport, competition and source venue/location; user can add company, role, fee and verify venue before saving.
- Graceful fallback to web search when the service is unavailable.
- API limitations: public beta, no signup/key, up to 100 requests/day per IP, 5,000 returned rows/month, 10 requests/minute, date window from 7 days in the past to 30 days ahead. Coverage depends on the provider's published fixtures.
- versionCode 14, versionName 0.9.5.
