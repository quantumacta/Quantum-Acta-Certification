# Release status — v0.2.0

## Included
- Preserved v2.3.8 HTML interface at repository root as `index.html`.
- Project documentation and workflow definition.
- Proposed database migration foundation.
- Verification API contract and security notes.
- Manual acceptance checklist.

## Not implemented or not verified
- Supabase project connection or migration execution.
- Authentication, reviewer roles, and enforced row-level security policies.
- Cloud persistence and synchronization.
- Server-side review and certificate issuance.
- Live public verification endpoint and working QR destination.
- Browser/device end-to-end tests.

The prior v2.3.8 QA report records syntax and source assertions, but no live browser interaction test. The existing certificate identifier is local; this release does not upgrade it into a publicly verifiable credential.
