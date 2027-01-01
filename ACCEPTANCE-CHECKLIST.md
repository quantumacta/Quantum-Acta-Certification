# Acceptance checklist

## Existing interface
- [ ] Open `index.html` on desktop and Android tablet.
- [ ] Confirm Arabic text and RTL layout.
- [ ] Submit a certificate request and confirm it remains pending.
- [ ] Confirm pending requests do not expose the certificate preview.
- [ ] Approve locally and confirm preview/print behavior.
- [ ] Confirm existing local-storage keys remain compatible.

## Backend — after implementation
- [ ] Learner cannot approve own request.
- [ ] Reviewer authorization enforced server-side.
- [ ] Only approved requests can issue certificates.
- [ ] Public verification returns minimal data.
- [ ] Invalid, revoked, and rate-limited tokens handled safely.
- [ ] RLS tested for every role and table.
- [ ] No secrets included in repository or browser bundle.
