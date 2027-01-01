# Quantum Acta Certification

**Foundation package v0.2.0**

Bilingual learner-facing Mini Certificate interface and the documented foundation for a reviewed, evidence-based certification service.

## Current contents
- `index.html` — preserved Quantum Acta interface based on v2.3.8.
- `database/migrations/001_certification_foundation.sql` — proposed Supabase schema foundation; not yet applied.
- `supabase/functions/verify-certificate/` — verification endpoint specification and implementation boundary.
- `docs/` — architecture, workflow, security, and release status.
- `tests/` — manual acceptance checklist.

## Important status
The current HTML uses browser-local storage. This repository package does **not** claim cloud accounts, cloud synchronization, reviewer authentication, server-side approval, public certificate verification, or operational QR verification. Those capabilities require Supabase configuration, deployed server functions, policies, and end-to-end tests.

## Run the current interface
Open `index.html` in a modern browser. Some browser storage behaviors may differ when opened as a local file.

## Next implementation phase
Review and apply the SQL migration in a non-production Supabase project, configure authentication and role policies, then implement and test the verification function. Never commit secrets or service-role keys.
