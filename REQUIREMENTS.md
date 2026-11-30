# Client requirement audit — 6 November 2026

Latest verification: 31 selected checks passed with attendance, biometric and camera workflows excluded at the user’s request. See AUDIT-REPORT.md for the fixes and browser evidence. Plan names/prices and availability can now be edited without changing historical invoices. DEPLOYMENT.md describes Vercel/Netlify interface hosting with a persistent Node backend; no live cloud deployment is certified.

This is a functioning local application, with a database and private file storage. It is not yet a certified installation for a particular biometric reader or a published production website. “Implemented” describes code and local verification; external dependencies are listed explicitly below.

| Client requirement | Coverage and evidence |
|---|---|
| Each owner creates their own workspace, username, password and nickname | Implemented: signup, isolated gym data, staff accounts and workspace switching. Cross-gym API and foreign-key tests pass. |
| Owner panel and front desk/assistant panel | Implemented: one responsive application presents role-specific navigation and actions. Server permissions enforce restrictions. Trainers have an assigned-member view. |
| Unique Member ID | Implemented: permanent generated UUID and readable number; concurrent registration and uniqueness tests. |
| Name, phone, address, age/date of birth, gender, membership and picture | Implemented. WhatsApp number with country code is required for new registrations, with a separate messaging permission checkbox. Older records retain empty WhatsApp fields until edited. |
| Webcam at registration, including external camera | Implemented: device list, selected-camera preview, capture, retake, stop and upload fallback. Camera names may require permission. Physical webcam capture must be checked on the reception computer. |
| Edit/deactivate profiles and preserve history | Implemented: deactivation preserves visits, membership periods, invoices and payments. Absence reactivation requires an admin. |
| Fingerprint identification and attendance | Partial external integration: authenticated enrollment/event endpoints, actual USB discovery, local reader service, device mappings and scan UI are included. Actual capture requires the chosen model’s SDK adapter. No reader model was chosen; no real fingerprint was enrolled or matched during testing. |
| Separate webcam and reader connection | Implemented connection controls: webcam selection is independent of reader USB authorization/service pairing. USB presence is clearly distinguished from capture readiness. |
| Member picture on attendance page | Implemented: directory/manual results show protected profile images; successful reader identification fetches the member’s profile for the result card. Physical reader flow remains unverified. |
| Check-in/out, daily In/Out and history | Implemented: multiple visit sessions, occupancy, denied entries, device timestamps, replay-safe events, daily/weekly/monthly date filters and exports. |
| Block expired/inactive members | Implemented server attendance decisions for inactive, expired and frozen membership. A physical lock/relay and its offline rules require device-specific installation; website decisions alone do not lock a door. |
| Daily/Weekly/Monthly/Quarterly/Yearly plans and daily charges | Implemented: configurable plans, day-pass membership purchase and fees. |
| Renewal, expiry, activation and historical records | Implemented: separate immutable membership periods; early renewals append after the current period; overlapping periods rejected. |
| One freeze within three months | Implemented: approval workflow, separate approver, rolling three-calendar-month limit, eligibility rechecked at approval and concurrency guards. Provisional maximum 30 days; owner can change settings. See README for policy assumptions. |
| Inactive after 15 consecutive absent days | Implemented unattended local checks. Counts complete local dates, preserves paid entitlement history and pauses for approved freezes. Automated tests cover boundaries and repeat-safe notices. |
| Approved discounts/extensions | Implemented with reasons, separate reviewer, audit records and financial/history preservation. |
| Membership fees, daily charges, partial payments, pending dues, receipts | Implemented with invoices, collections, refunds, payment methods and real PDF receipts. |
| Cash received, expenses, descriptions, methods | Implemented: cash sessions, expense categories/descriptions, cash/bank/card methods. |
| Daily/weekly/monthly income/expenses and monthly P&L | Implemented: date-filtered cash-basis reports, net collections minus expenses, real Excel and PDF exports. |
| Cash-in-hand and daily closing | Implemented: opening, cash payments/refunds/expenses/movements, expected/count/variance and closing records. Bank/card excluded from drawer. |
| Super Admin/Admin/Trainer/Receptionist accounts and permissions | Implemented: the server operator explicitly grants platform admin; workspace owner/admin/trainer/receptionist roles. Platform lifecycle controls are restricted. Role permission bundles are fixed in the service layer; an arbitrary custom-permission editor is not included. |
| User activity and password reset | Implemented audit records, staff disable/enable and admin password reset with session revocation. No password recovery email provider is required. |
| Trainer assignment, workouts, schedules, progress, assessments, duty attendance | Implemented: assigned members and typed dated training records. Records use structured metadata plus free-text details, not a specialised exercise catalogue or calendar booking system. |
| Dashboard totals, active/inactive, attendance, registrations/renewals, expiry, revenue/expenses, P&L, absent list | Implemented from database records, with restricted financial metrics. |
| SMS OR WhatsApp reminders | WhatsApp route implemented, SMS not included. Requires gym’s Meta Business credentials, approved template and public webhook connectivity. In-app notices work without an external account. No live provider send was performed. |
| Payment/expiry/renewal/absence notices and member messaging | Implemented queued reminders, manual composer and opt-in, sent/delivered/read/failed states, signed inbound replies and STOP handling. Open-in-WhatsApp link permits staff to review/send text in their own app. Delivery is never simulated as successful. |
| Automatic backups, one year minimum | Implemented local unattended encrypted data+photo backups, minimum 12-calendar-month retain-until dates, no automatic pruning. Demonstrated isolated restore test. Off-machine copy and monitored production storage remain operator setup. |
| Secure login/member information, complete history, exports | Implemented password hashing, HTTP-only cookies, throttling, tenant-scoped routes/private photos, financial audit trail, Excel/PDF exports. Local live database relies on OS access controls; backup archives are encrypted. |
| ZIP handover under 24–25 MB per file | Build/package script uses a strict 24,000,000-byte maximum and verifies extraction and hashes. Dependencies, private data and keys are excluded. |

## Required installation work

Latest additions: prominent Freeze membership buttons and eligibility dates; red Renewals & dues alert strip; tenant-wide seven-day expiry/pending-fee list; automatically personalized WhatsApp drafts with operator-controlled sending. Fee/expiry messages wait for human review, superseding the earlier unattended-send behavior for those categories. The manual WhatsApp route works without provider API credentials. Verified by 24 passing tests and browser checks. The remaining external dependencies below still apply; this audit does not certify unchosen hardware or an unpublished hosted installation.

1. Choose a fingerprint reader with a usable identification/enrollment SDK for the reception OS. Supply or implement the adapter contract in bridge/README.md, then test enrollment, matching, unplug/replug, duplicate scans and expiry denial using real hardware.
2. Configure WhatsApp Business and an approved one-parameter body template. A public webhook must be reachable by Meta; an owner-private hosted website may need a separate secured public webhook receiver. Keep signature checks in place.
3. For hosted operation, provision database/storage/secrets, enable an unattended scheduler, verify a backup restore and run the acceptance suite on that environment. Current standalone server runs its own timer while its process is running.
4. Confirm provisional business policies with the client: freeze duration/eligible plans, cash accounting, local timezone/currency and treatment of closed days. The rules already work using the documented defaults.

Do not present USB discovery, sample data, API tests or an unconfigured provider as verified real hardware or live messaging.
