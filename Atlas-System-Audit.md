# Atlas Gym OS — Verification Report

Date: 6 November 2026. Scope: client requirements and the current application, **excluding attendance workflows, biometric hardware and camera operation**, as requested. Earlier attendance/hardware results are historical and were not recertified in this audit.

## Result

**31 automated checks passed; zero failures in the final selected run. Type checking and the standalone frontend build passed.** Browser checks exercised the main business workflows in a separate fictional database. No live member records, real payments or external WhatsApp messages were used for browser testing.

The application is improved and the tested local workflows pass. This is not a claim of perfection or certification of a live production deployment. External hosting, provider delivery, hardware compatibility, large-scale load and a year of actual backup operation are not established by local tests.

## Issues found and corrected

1. Dashboard membership/expiry counts depended on a directory page. Counts now cover the whole authorized workspace independently of search and pagination. Automated fixtures covered 105 members; the browser verified a 114-member workspace.
2. Monthly registration and renewal counters used UTC month boundaries. They now use each gym’s local calendar dates, including the Asia/Karachi month boundary.
3. Cash-closing exports ignored selected dates. They now filter completed closings by their local closing date and reject reversed ranges/unsupported formats.
4. Receipt/export and webhook errors escaped the API’s error handler. They are now awaited so invalid/unauthorized requests return appropriate application errors rather than rejected promises.
5. Training records accepted a non-trainer account as their trainer. Explicit assignments now require an active trainer; trainer access remains restricted to their own assigned members and records.
6. Currency could be changed after financial records existed. This is now rejected to protect historical balances from being relabeled in another currency.
7. Membership plan management only created plans. Owners can now edit names/prices and archive/reactivate availability. Price changes affect new sales and preserve existing invoices and membership amounts.
8. The standalone and Cloudflare runtimes omitted the WhatsApp app secret and verification-token environment settings. Both now pass these to the provider adapter.
9. A repeated-request result could be returned before permissions were checked. Actions now check permissions first, and saved results belong to the original operator. An additive migration records that operator.
10. A member outside the first directory page could be omitted from a preselected action form. The selected member is now included. The browser verified that “Beyond Page Example” remained selected in renewal with 101 options, rather than selecting another member.
11. Payment dropdown labels could be identical for different invoices. Labels now include the invoice date and an identifier suffix. The renewal-to-invoice-to-payment workflow was exercised in the browser.
12. Hosted forwarding lacked an explicit trusted public origin. The standalone server now supports ATLAS_PUBLIC_URL for correct origin checking and secure cookies through a configured HTTPS frontend, plus HOST for hosted binding. Local binding remains loopback by default.

## Requirement coverage and evidence

| Area | Verification and result |
|---|---|
| Owner signup and independent gym workspaces | Valid/invalid signup, unique usernames/workspace addresses, first-owner provisioning behavior, separate sessions and cross-gym boundaries: passed. |
| Secure login and accounts | Password validation, invalid login, rate limiting, session expiry, password hash exclusion from user data: passed. |
| Staff management | Create staff, reset password, reject old password, revoke sessions, disable/enable login, protect owner account and reject foreign-gym changes: passed through service/API checks. No passwords were entered through the browser. |
| Roles and access | Owner, receptionist and trainer restrictions, protected exports/receipts, original-operator repeated requests and platform administration: passed. Browser role views were checked. Role bundles remain predefined; a custom permission editor is not included. |
| Member registration and profiles | Unique permanent IDs under concurrent registration, required WhatsApp/consent handling, profile updates, trainer assignment, deactivation and retained financial/membership history: passed. Camera capture was excluded. |
| Plans and daily charges | All five periods and date calculations, price edits, archives, new-sale pricing and preservation of prior invoices: passed. Daily plan price editing was also verified in the browser. |
| Renewals and membership history | Overlap prevention, concurrent renewals, preserved periods and new invoices: passed. Browser renewal created another period and invoice. |
| Freeze | Separate approver, rolling three-month limit and clamped month-end eligibility: passed. Browser reception request approved by owner; November 7 freeze showed next eligible February 7 and preserved the extended expiry. No attendance scan was performed. |
| Extensions and discounts | Authorized approval, stored adjustments, correct balances and income treatment: passed. Browser extension approval was verified. |
| Collections, refunds and dues | Partial/full payments, original-payment refund limits/method, duplicate submissions, concurrent overpayment prevention: passed. Browser payment reduced dues and updated cash/receipts. |
| Expenses, cash and P&L | Cash/bank separation, expense recording, movements, counted/expected variance, closing, selected-period income/expense/P&L: passed. Browser showed cash $565 after payment, $555 after a $10 expense, then closed the drawer; a one-day report showed $125 collections, $75 expenses and $50 profit at that stage. |
| Training | Assigned members, workout, assessment and schedule records; trainer privacy and correct trainer assignment: passed. A fictional assessment was saved in the browser. Trainer duty-attendance was excluded with other attendance workflows. |
| Dashboard and red follow-up list | Whole-workspace counts, local dates, seven-day boundary, personalized names/dues, no trainer finance list: passed. Browser renewal removed the expiry reason, retained older dues, then full settlement cleared the alert/list. |
| WhatsApp reminders and messaging | Required opt-in, encrypted credentials, signed callback validation, inbound reply deduplication/STOP and drafts awaiting human review: passed using local test payloads. Actual provider sending/delivery was not performed. |
| Excel/PDF and receipts | Real files parsed, scoped data/permissions, private receipts and cash date filtering: passed. PDF currently uses a basic Latin font and substitutes unsupported characters; multilingual PDF typography needs a font upgrade. Excel retains text values. |
| Backups and restoration | Encrypted archive, minimum 12-month retain-until policy, isolated restore with private-file fixture, rejection of wrong keys, daily repeat control and visible database failure records: passed. Browser manual backup succeeded with a 2027-11-06 retain-until date. Off-machine copies remain deployment work. |
| Platform administration | Non-admin denial, admin workspace suspension/reactivation and suspended access denial: passed through API checks. |
| ZIP handover | Package script checks every file’s extracted bytes/CRC and hashes, excludes operating data and limits each ZIP to less than 24,000,000 bytes. Updated ZIP generated with the audit and deployment guide. |

## Browser test isolation

Browser: http://localhost:4185, with records stored only in .sites-runtime/audit-browser-data. The existing user workspace at http://127.0.0.1:4173 uses its separate .data directory. The temporary audit tab was closed. Audit data, generated keys and test backups are excluded from the handover ZIP.

## Reproducing this audit

From the extracted atlas-gym directory after npm ci:

```
node --experimental-strip-types --test --test-isolation=none --test-skip-pattern "Visits support|Device endpoint|Live reader enrollment|Absence is day-boundary|An approved freeze pauses" tests/business.test.ts tests/integrations.test.ts tests/followups.test.ts tests/audit.test.ts
npm run typecheck
npm run build:standalone
```

The selected run contains 31 checks. Five existing attendance/biometric/absence-focused cases were not selected. No new camera or physical reader tests were run. Scheduled-job tests necessarily invoke the job runner, but do not submit attendance punches or operate hardware.

## Deployment and remaining limits

- Vercel/Netlify examples publish the interface and forward /api to a persistent Node backend. See DEPLOYMENT.md. The entire Cloudflare/local backend has not been converted into a certified serverless deployment.
- No public Vercel, Netlify, Sites or other production URL is verified. No production migration was run on an external service. The verified database is local SQLite; the optional PostgreSQL adapter remains unverified against a live PostgreSQL service.
- No live WhatsApp account, message delivery or physical hardware was tested. Fee/expiry drafts use human review and manual WhatsApp sending; SMS is not included.
- A minimum-retention date and successful isolated restore are verified; a full year of real operations and recovery events cannot be demonstrated in one test session. Arrange off-machine storage and monitoring.
- The 114-member browser fixture and concurrency checks are useful coverage, not a load/penetration test or a dependency-vulnerability certification.
- Migration 0002_atlas.sql adds nullable actor_id to saved repeat-request records without deleting existing records. Legacy request keys cannot return another operator’s result; refresh records before manually retrying an old interrupted action.

The client requirement matrix in REQUIREMENTS.md remains the business coverage reference. The above external setup and verification limits must be retained when describing readiness to the client.
