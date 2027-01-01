# Public verification API contract (planned)

**Route:** `GET /functions/v1/verify-certificate?token=<opaque-token>`

**Possible responses:**
- `200`: valid and active certificate with only approved public fields (learner display name, credential title, pathway, issue date, certificate number, status).
- `404`: token not found or not publicly verifiable.
- `410`: certificate revoked, with a minimal revoked status if policy permits.
- `429`: rate limit exceeded.

The route is a specification only in v0.2.0. No live endpoint is deployed, and the existing HTML QR preview must not be described as functional online verification.
