# Security requirements

- Never commit `.env`, API secrets, Supabase service-role keys, private signing keys, or personal learner exports.
- Enable Row Level Security on every exposed table before deploying an API.
- Use authenticated, role-checked server operations for review and issuance. A client-side role flag is not authorization.
- Do not grant learners direct insert/update access to reviewer decisions or issued certificates.
- Store a cryptographically random verification token; store only a hash where practical. Rate-limit public lookups and return minimal public data.
- Validate and constrain all user-supplied text and URLs.
- Review privacy, retention, consent, and deletion requirements before collecting real learner data.
