# Running and handing over Atlas

## Quick start

Install Node.js **22.18 or newer**, or Node 24/26. The application uses Node’s built-in SQLite and TypeScript stripping. Node 26.13 was used here.

Extract the ZIP, open its atlas-gym folder, run `npm ci`, then `npm run start:standalone`. The ZIP includes the compiled frontend; rebuilding is optional unless you change the interface. To rebuild use `npm run build:standalone`. Open http://127.0.0.1:4173.

Public registration creates a gym owner. The operator can grant platform administration from the server with npm run admin:grant -- exact_owner_username. Explore a sample gym creates explicitly fictional data. Each staff member gets an individual login; there are no shared default passwords.

Source code, database migrations, lockfile, tests, the hardware service, the master prompt, research links and third-party license notices are included. Installed dependencies and private operating data are excluded. Internet access is required once for `npm ci`. No paid source-code license or mandatory hosted database account is needed for local operation.

## Automatic checks and backups

The standalone server starts scheduled checks automatically, then repeats every minute while the process is running. It checks all active workspaces, creates membership notices, dispatches configured messages and takes one completed backup per local calendar day. A manual run is also available in the owner panel. A server that is shut down cannot run jobs; use a supervised service or scheduled `npm run jobs:run` for unattended operation.

The local recovery key is in `.data/backup.key` unless BACKUP_KEY was explicitly set. Save a protected separate copy. Daily backup history is retained at least 12 calendar months and is not automatically pruned. Download/copy archives to another machine or storage destination; retaining the only backup beside the active database is insufficient disaster recovery.

Restore with `npm run restore:local -- path/to/file.agbackup`, setting the original BACKUP_KEY and a new empty ATLAS_DATA_DIR. Restoration refuses an existing gym database. Provider tokens and hardware pairing credentials are deliberately not restored; reconnect them securely. See README for details.

## Webcam

Plug in the external webcam, open a member’s Photo option, refresh cameras, choose the camera and click Connect selected camera. Allow camera access for this website. Use HTTPS or localhost in a compatible browser. Camera names may remain hidden until permission is granted. The application stops camera tracks after capture/close and offers file upload if a camera is unavailable.

## Fingerprint reader

Read bridge/README.md. Start `python bridge/reader_service.py` on the reception computer. Its local setup page explains the private pairing-code file. The website can list authorized USB devices and the service performs real OS hardware enumeration. It cannot universally scan arbitrary fingerprint hardware. Capturing/enrolling/identifying needs the selected reader’s supported SDK adapter and the registered workspace device key.

No fingerprint image/template is accepted into the gym web database. The trusted SDK adapter keeps templates in its protected reader/vendor storage and supplies opaque reader identities. Enrollment is not enabled merely because a USB device is present. Browser security may require local-network permission or HTTPS configuration for a hosted page to reach the local service. Do not disable browser security to resolve an installation issue.

## WhatsApp

**Renewals & dues:** a red strip across the owner/front desk screens counts memberships ending today through seven days ahead and members with pending fees. Open Review reminders to see one live entry per member and a personalized draft containing their name, gym, expiry/date/countdown and/or pending amount. Drafts refresh after payments/renewals and every minute while the screen is open. Scheduled checks save review-required notices and cancel obsolete notices. Fee/expiry reminders are never dispatched unattended. Click Review & send WhatsApp, edit if needed, then Open WhatsApp to send; press Send yourself inside WhatsApp. This manual route does not need a WhatsApp Cloud API account. The member’s number and messaging permission must be recorded first. Opening WhatsApp does not mark a message sent/delivered.

**Membership freezes:** open Memberships → Freeze membership, or open a member profile → Freeze membership. Profiles show the last approved freeze start and next eligible start. Only one approved freeze is permitted per rolling three calendar months, measured from the prior approved start. January 31 therefore becomes eligible April 30. Admin approval, plan eligibility, duration limits and dues rules still apply. A different authorized admin reviews the request in Approvals. No allowance is consumed by rejection. Server checks and concurrency guards enforce the limit even if someone bypasses the interface.

Owner: Team & settings → WhatsApp connection. Enter a phone number ID, access token, Meta app secret and webhook verification token. Credentials are encrypted in the database with the server recovery key and never returned to the browser afterward. Configure the displayed webhook URL and subscribe the WhatsApp account through Meta.

In Membership policies choose WhatsApp reminders and a provider-approved template whose body accepts one text parameter. Match the template language in stored workspace settings; default en_US. New members require an explicit country-coded WhatsApp number and a separate opt-in. Existing profiles require updating before messages send. STOP replies disable further automatic sends for that number.

Manual messages use the same configured template delivery route; Open in WhatsApp lets the operator send the exact composed text using their own app. Provider acceptance is shown as sent. Only a valid signed status webhook marks delivered/read. Unknown network outcomes are shown as uncertain and are not automatically resent. Review them at the provider before manually resending. Actual WhatsApp services may charge for delivery.

## Deployment status and verification

- Local standalone frontend build: verified.
- Latest audit: type checking and standalone build passed; 31 selected automated checks passed, zero failures. Attendance, biometric and camera workflows were excluded at the user’s request. See AUDIT-REPORT.md for coverage, repairs, browser evidence and limits. Earlier hardware checks are historical.
- Browser: registration → WhatsApp details → photo camera selector → fingerprint enrollment readiness; member profile/message composer; separate hardware screen and role navigation checked with fictional records.
- Physical webcam capture, actual fingerprint enrollment/matching/door relay and live WhatsApp delivery: not tested with user hardware or credentials.
- Windows SetupAPI enumeration: executed successfully and found 10 connected USB/HID entries; capture readiness correctly remained false without an SDK adapter. Device metadata is not included in the handover.
- Hosted Vinext/Cloudflare build: local process spawning was blocked by the Windows execution environment. The private Site project is reserved, but there is no verified live deployment yet. Expected URLs must not be represented as published websites.
- Source publication also failed because the environment’s configured network proxy could not connect to the hosting Git endpoint. This does not affect the ZIP/local build. The handover manifest removes the reserved Site ID so a recipient cannot accidentally overwrite this private Site when making a new deployment.
- Optional PostgreSQL adapter: included, not tested against a live PostgreSQL service. SQLite is the verified local database.

For a public multi-owner deployment, put the app behind HTTPS with private storage, configure secrets and a monitored scheduler, establish first-admin provisioning, verify data isolation and restore, and validate actual integrations. These are deployment tasks, not completed simply by uploading a ZIP to GitHub.
