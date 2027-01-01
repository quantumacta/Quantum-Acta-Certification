# System architecture

## Components
1. Learner interface (`index.html`): existing v2.3.8 experience, retained without replacing its local-storage workflow.
2. Supabase Auth: planned identity provider; not configured in this release.
3. PostgreSQL: proposed normalized records for learners, learning paths, competencies, activities, evidence, requests, reviews, and issued credentials.
4. Review service: planned authenticated reviewer workflow. Approval must be a server-authorized decision, not a learner-controlled browser flag.
5. Verification service: planned public, read-only lookup using a high-entropy verification token.

## Trust boundaries
- Learner-submitted evidence is untrusted input.
- Learners must not approve their own requests or write issued certificate records.
- Public verification must expose only the minimum certificate fields intended for public display.
- Service-role credentials must remain server-side and must never be shipped in HTML or committed to Git.

## Integration approach
Keep the existing front end working while the backend is developed separately. Define and test data contracts before migrating local records. Do not silently treat localStorage records as server-verified achievements.
