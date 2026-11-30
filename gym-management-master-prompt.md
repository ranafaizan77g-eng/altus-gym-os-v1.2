MASTER PROMPT — MULTI-TENANT GYM MANAGEMENT WEBSITE

Act as the lead engineer responsible for delivering a complete, maintainable gym management website. Turn the client requirements below into working software, including the database, business rules, interfaces, integrations, tests, and operating documentation. Use free, appropriately licensed software resources. Continue through implementation and verification; a proposal or attractive dashboard alone does not satisfy this task.

1. Understand the product and choose the working mode.

Project mode: AUTO. If an existing project is attached or available in the working directory, inspect and upgrade it. If none exists, build from scratch. An explicit UPGRADE_EXISTING or BUILD_FROM_SCRATCH instruction overrides AUTO.

The product serves multiple independent gyms. A gym owner registers with a username, password, display nickname, gym name, and unique workspace slug. Registration creates the owner's private gym workspace. The nickname is a display name, not an authentication secret. Every gym manages its own members, staff, attendance, memberships, finances, settings, and reports.

Each gym has two main interfaces: an Owner/Admin panel and a Front Desk/Assistant panel. Trainers receive restricted access to relevant screens. A separate platform Super Admin area manages gym workspaces. Gym members are business records; registering a member must not automatically create an owner or staff account.

Implement separate staff accounts and workspace memberships. Derive access from authenticated identity and server-validated workspace membership. A workspace slug, URL, selected role, or client-supplied gym ID is never sufficient authorization. Keep any optional software-platform subscription billing separate from the membership fees that gyms collect from their members.

For an upgrade, inventory the stack, database, screens, routes, authentication, permissions, jobs, integrations, and tests. Create a requirement matrix marking each item as implemented, partial, missing, or unverified, with evidence. Preserve working features, member IDs, balances, and historical records. Use reviewed migrations and a backup/recovery plan; never reset an existing database or overwrite user data to simplify development.

Keep a suitable existing stack. For a fresh build, default to TypeScript, Next.js, PostgreSQL, Prisma, an established authentication library, and free UI components, with a separate background worker/scheduler where needed. Use stable compatible versions. Choose one coherent application architecture; do not combine entire Laravel, Rails, Django, and .NET applications. Use the references selectively.

Document assumptions and proceed with reversible work. Ask only when a missing answer materially affects money, access, historical data, an irreversible migration, or an external integration. Do not repeatedly request approval for routine implementation choices.

2. Inspect these free resources before selecting reusable code.

Read the current README, actual license files, dependencies, relevant source code, migrations, authorization, jobs, and tests. Record the reviewed commit, adopted components, licenses, required notices, and modifications. Public access and README claims do not establish that every bundled asset has the same reuse terms. Exclude paid modules, commercial themes without suitable rights, and unlicensed code. Preserve the existing project's licensing; do not change it without authorization.

Primary candidates:

- [Fitness360 / Gymkhana](https://github.com/gymkhana-fitness-360/gymkhana), [Apache-2.0 license](https://github.com/gymkhana-fitness-360/gymkhana/blob/main/LICENSE). Investigate its Next.js/PostgreSQL member, membership, invoice, payment, QR attendance, reminder, and multi-gym implementation. Review its [feature matrix](https://github.com/gymkhana-fitness-360/gymkhana/blob/main/docs/FEATURE_PARITY.md), [public-repository scope](https://github.com/gymkhana-fitness-360/gymkhana/blob/main/docs/OPEN_CORE.md), and [gym authorization](https://github.com/gymkhana-fitness-360/gymkhana/blob/main/src/lib/gym-scope.ts). The [cloud-backup service](https://github.com/gymkhana-fitness-360/gymkhana/blob/main/src/lib/services/db-backup-cloud.service.ts) was a placeholder when reviewed on 6 November 2026; verify its current implementation and complete or replace it.
- [GymFlow — MujahidAbbas](https://github.com/MujahidAbbas/gymflow), [MIT license](https://github.com/MujahidAbbas/gymflow/blob/main/LICENSE). Investigate member profiles, unique IDs, attendance, trainers, classes, invoices, expenses, reminders, and tenant scoping. Review the [isolation tests](https://github.com/MujahidAbbas/gymflow/blob/main/tests/Feature/SuperAdmin/TenantScopingTest.php). Its README identifies it as a portfolio project and references the Velzon dashboard template; inspect third-party asset rights and replace anything requiring an unavailable commercial license with free components.
- [Gym Platform API](https://github.com/gym-application-org/gym-platform-api), [MIT license](https://github.com/gym-application-org/gym-platform-api/blob/main/LICENSE). Use as a .NET reference for tenant authorization, staff, members, subscriptions, gate attendance, workout assignments, diet plans, and progress. It is a backend reference; verify financial and interface coverage independently.
- [Spine Fitness](https://github.com/imlakshay08/spine-fitness-gym-management-system), [MIT license](https://github.com/imlakshay08/spine-fitness-gym-management-system/blob/main/LICENSE). Study its [biometric bridge](https://github.com/imlakshay08/spine-fitness-gym-management-system/tree/main/biometric_bridge), subscription access checks, partial payments, receipts, and WhatsApp integration. The inspected [attendance controller](https://github.com/imlakshay08/spine-fitness-gym-management-system/blob/main/app/controllers/api/biometric_attendances_controller.rb) suppressed additional punches on the same day; implement proper visit sessions instead. Review [bridge authentication](https://github.com/imlakshay08/spine-fitness-gym-management-system/blob/main/app/controllers/concerns/bridge_authentication.rb) and enforce authentication in production. Do not copy gym-specific timezone or deployment assumptions.

Additional free references with different licensing:

- [Dojo](https://github.com/DojoUK/Dojo), [AGPL-3.0 license](https://github.com/DojoUK/Dojo/blob/main/LICENSE): club workspaces, members, coaches, attendance, invoicing, permissions, and audit history.
- [wger](https://github.com/wger-project/wger), [license](https://github.com/wger-project/wger/blob/master/LICENSE.txt): workouts, exercise information, measurements, progress, and nutrition. Its README states AGPL-3.0-or-later for application code; exercise/media data can have separate licenses.
- [pyzk](https://github.com/fananimi/pyzk), [GPL-2.0 license](https://github.com/fananimi/pyzk/blob/master/LICENSE): unofficial communication with compatible ZKTeco attendance devices.

Treat these copyleft resources as optional references until their obligations fit the project's licensing. Do not copy AGPL/GPL code or media into the project on the assumption that free access means unrestricted reuse. Component separation alone is not a licensing exemption.

Supporting resources, used only when relevant to the selected stack:

- [Tenancy for Laravel](https://github.com/archtechx/tenancy), [MIT license](https://github.com/archtechx/tenancy/blob/master/LICENSE): workspace infrastructure for a Laravel implementation.
- [Spatie Laravel Permission](https://github.com/spatie/laravel-permission), [MIT license](https://github.com/spatie/laravel-permission/blob/main/LICENSE.md): staff roles and permissions in Laravel.
- [Browser webcam documentation](https://developer.mozilla.org/en-US/docs/Web/API/MediaDevices/getUserMedia): camera permission, secure contexts, and media capture.
- [Restic](https://github.com/restic/restic), [BSD-2-Clause license](https://github.com/restic/restic/blob/master/LICENSE), and [retention documentation](https://restic.readthedocs.io/en/stable/060_forget.html): encrypted backup and retention tooling to pair with database-consistent backups.
- [GitHub licensing guidance](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository): verification of reuse terms.

Select a base based on the existing stack, verified functionality, maintainability, dependency health, and licensing. Explain the selection briefly, then implement. Do not assume a project is production-ready because its description says so. Do not require Gympify, NitroFIT28, or other paid source-code packages.

Free software is the dependency constraint. Hosting, hardware, storage, domains, SMS, and WhatsApp delivery may have separate costs. Provide a locally runnable system without mandatory paid accounts. Make external providers configurable and clearly identify costs and credentials before enabling them. Never label simulated delivery or scanner events as a verified live integration.

3. Build member registration and profile management.

- Generate a permanent, non-reused member ID automatically, safely under concurrent registration. Use an internal immutable ID and a readable member number unique within the gym.
- Store name, contact number, address, date of birth or recorded age, gender, registration date, membership details, assigned trainer, notes, and profile picture. Calculate age from birth date when available.
- Support webcam preview, capture, retake, and save during registration. Provide file-upload fallback when the camera is unavailable or permission is declined. Validate and privately store images; stop the camera after use.
- Provide search, filters, profile viewing, editing, deactivation, and restoration according to permissions. Preserve attendance, payment, and membership history after deactivation. Maintain a clear chronological profile history.

4. Build biometric identification and attendance.

- Provide a fast attendance screen showing the identified member's picture, name, member ID, membership validity, dues indicator, and current IN/OUT state.
- Record check-in and check-out timestamps as visit sessions, including multiple visits on one day. Keep raw device events and denied access attempts separately from successful attendance.
- Support authorized manual attendance and optional QR attendance alongside a biometric adapter. Deduplicate by event identity and a short configurable debounce window; do not suppress all later scans on the same day.
- Identify each device and map its user IDs to the correct gym/member. Never allow a scanner assigned to one workspace to write another workspace's records.
- Validate access on the server and in the device access mechanism as applicable. Expired, frozen, deactivated, absence-inactive, unknown, or unauthorized members must be denied according to policy. Record the reason. Keep checkout available so someone already inside can leave; attendance rules must not obstruct safe exit.
- Maintain daily IN/OUT lists and attendance history, with daily, weekly, monthly, member, and trainer filters and exports. Clearly label unique visitors separately from total visits.
- Implement an authenticated device gateway or supported push integration appropriate to the exact scanner model. Provide durable event retries, deduplication, health monitoring, and timezone conversion. Offline log uploads must preserve original timestamps and must not retrospectively open doors.
- Document offline entry behavior and credential-cache expiry. If a device lacks offline expiry enforcement, disclose that limitation. Provide a development simulator with the same event contract. Without real hardware access, deliver the adapter and setup guide but mark physical enrollment, door control, and compatibility as unverified.

5. Build membership plans, renewals, freezes, and inactivity rules.

- Support Daily, Weekly, Monthly, Quarterly, and Yearly plans, configurable pricing, daily charges/day passes, activation dates, expiry, renewals, and full historical records.
- Define date boundaries in each gym's timezone. Use calendar periods appropriately and prevent month-end errors. Separate a member's operational status, membership validity, outstanding balance, and gym workspace status.
- Preserve each renewal as a historical record; never overwrite the previous membership. Define how early and late renewals affect the next start date.
- Implement a freeze request, eligibility check, approval/rejection, reason, dates, and audit trail. A member may freeze only once within a three-month period. Use a rolling three-calendar-month window as a documented provisional interpretation, configurable if the client requires calendar quarters. Do not silently substitute 90 days.
- Make freeze duration limits, eligible plans, dues restrictions, and expiry-extension behavior explicit policy settings. Evaluate eligibility again during approval and prevent concurrent approvals from bypassing the limit. Rejected requests do not consume eligibility. State the unresolved business choices in the policy document.
- Automatically mark a member inactive after 15 consecutive days of absence. Run a repeat-safe scheduled job using local dates, considering new memberships and approved freezes. Provisional policy: count complete calendar days from activation or the most recent allowed visit; check-in resets the window; approved freeze suspends the rule and starts a new window when it ends. Make closed-day handling configurable and document these assumptions for client review.
- Inactivity must preserve payments and remaining entitlement history. Record the reason, show the 15-day absent list, notify the permitted staff, and provide a controlled reactivation workflow.
- Require an authorized admin's approval for discounts and extensions. Store requester, approver, reason, amount/duration, and before/after values. Receptionists cannot approve their own requests.

6. Build financial management.

- Record membership fees, daily charges, invoices, partial payments, payment allocations, discounts, refunds, outstanding balances, and pending dues. Keep charges and received money separate so reports do not double-count them.
- Support cash, bank transfer, card, and configurable payment methods. Track payment reference, date, collecting staff member, and receipt number. Use decimal money values or integer minor units, never binary floating-point arithmetic.
- Record expenses with category, description, amount, payment method, date, and responsible staff member.
- Generate printable/downloadable member receipts with gym details, member ID, items, payments, remaining balance, and authorized adjustments.
- Provide daily, weekly, and monthly income and expense reports and monthly Profit & Loss. State the accounting basis; use a clearly labeled cash basis provisionally unless the existing system or client specifies another basis. Revenue charts alone do not satisfy financial reporting.
- Implement opening cash, cash collections, cash refunds, cash expenses, cash movements, expected closing cash, actual counted cash, variance, and closing notes. Exclude card/bank receipts from cash-in-hand. Link totals to their underlying transactions.
- Close cash sessions with appropriate permissions. Corrections to posted money records require an audit trail and reversal/adjustment records; never silently alter historical receipts. Handle repeated submissions safely.
- Make currency configurable per gym; never infer the client's currency or tax jurisdiction from the developer's location.

7. Build user, trainer, and access management.

Implement server-enforced roles and granular permissions:

- Platform Super Admin: gym workspace lifecycle and authorized platform administration. Audit access to individual gym data.
- Gym Owner: complete management of their own gym, staff, policies, approvals, finances, reports, and settings.
- Gym Admin: owner-delegated permissions within that gym.
- Trainer: assigned members, workout plans, training schedules, assessments, progress, and their own duty/attendance information.
- Receptionist/Attendance Operator: permitted registration/profile edits, attendance, fee collection, receipts, renewals, and submission of approval requests. Restrict profit reports, sensitive exports, role changes, discounts, and approvals unless explicitly granted.

Provide account creation/invitations, disabling, password reset, session revocation, and user activity history. Prevent removal of the last owner. Never reveal stored passwords. Use secure password hashing, secure sessions, login throttling, server-side validation, and protected file access. Enforce permissions in every API, job, export, and realtime channel as well as in the interface.

Assign trainers to members. Maintain workout plans, exercise details, training schedules, progress measurements, assessment dates, and fitness notes. Manage trainer attendance and duty schedules, keeping trainer and member attendance distinct.

8. Build dashboards, reports, and notifications.

The Owner/Admin dashboard must show total registered members; active/inactive members; today's unique attendance and visits; new registrations and renewals; expiry alerts; daily revenue and expenses; monthly profit/loss; dues; and members inactive after 15 absent days. Include clear date ranges, filters, and links to source records.

The Front Desk/Assistant dashboard must prioritize member search, registration, picture-based identification, check-in/out, current occupants, expiring memberships, renewal, fee collection, receipts, dues follow-up, and pending approval requests.

Provide expiry, renewal, payment-due, and 15-day absence notifications with configurable timing, templates, recipient/channel preferences, and delivery history. Implement automatic SMS or WhatsApp reminders through a configurable supported provider; keep credentials outside source code. Use in-app notifications and a local email/message test sink for development. Clearly show unconfigured, queued, sent, delivered, failed, and simulated states where supported. Add retries, deduplication, and cancellation of obsolete reminders after renewal/payment. Do not report an attempted send as successful delivery.

9. Build backup, security, export, and the operating foundation.

- Schedule database-consistent backups plus required media/configuration recovery material. Encrypt backups, restrict access, support a separate destination, and retain a recoverable history covering at least one year. Provisional retention: daily backups retained for at least 12 calendar months, never less than 365 days; document storage needs and any revised client-approved policy.
- Implement failure alerts, backup health records, retention checks, and a demonstrated restoration into an isolated environment. A backup button, CSV export, or placeholder function does not satisfy automatic backup.
- Export permitted member, membership, attendance, income, expense, dues, and cash-closing data as real Excel/XLSX and PDF files. Apply tenant boundaries, permissions, report filters, and safe handling of spreadsheet text.
- Secure member pictures, addresses, contacts, financial data, and biometric material. Minimize biometric storage; if templates are necessary, protect them and restrict access. Keep passwords, tokens, and biometric payloads out of logs.
- Audit significant data changes, approvals, attendance corrections, financial adjustments, exports, and account activity with actor, gym, timestamp, action, and appropriate before/after information.
- Use tenant-scoped queries, foreign keys, unique constraints, transactions, concurrency controls, and repeat-safe background jobs. Store timestamps consistently and calculate schedules/report boundaries in each gym's configured timezone.

Design an appropriate relational model covering workspaces, users, workspace roles, members, plans, membership periods, renewals, freeze/extension/discount requests, device mappings/events, visits, trainers, schedules, workouts, assessments, invoices, payments, expenses, cash sessions, notifications, audit records, and backup runs. Use schema constraints to support the business rules, including cross-workspace relationship integrity.

10. Deliver a complete, usable interface.

Use a consistent professional design, readable tables, accessible controls, keyboard-friendly front-desk workflows, and responsive desktop/tablet/mobile layouts. Include loading, empty, validation, error, success, and access-denied states. Every action must use real persisted business logic. Production dashboards must derive their figures from actual records. Keep demo data and simulators explicitly separate.

11. Verify behavior with meaningful acceptance tests.

Test the following outcomes, including API-level enforcement:

- A new owner creates an isolated workspace; separate gyms can use the same member number without collisions across their data.
- A user cannot read or change another gym's members, pictures, payments, attendance, exports, or device mappings by changing identifiers.
- Owner, admin, trainer, and receptionist permissions behave as specified, including direct requests to restricted endpoints.
- Concurrent registrations produce unique member IDs; webcam capture/upload persists a protected image.
- Multiple daily visit sessions work; duplicate events do not create extra visits; denied attempts remain distinct; checkout remains possible.
- Expired, frozen, deactivated, unknown, and absence-inactive members cannot gain unauthorized entry.
- Renewals preserve history, date calculations handle month ends, and approvals cannot be bypassed.
- Freeze eligibility is enforced across the three-month boundary and concurrent approval requests.
- The absence job handles day 14/day 15, new members, timezone boundaries, and approved freezes, without repeating state changes or alerts.
- Partial payments, refunds, expenses, dues, receipts, and repeated submissions produce correct balances and reports.
- Cash closing reconciles cash transactions and variances while excluding bank/card collections.
- Notification retries do not duplicate messages, and unconfigured providers do not claim successful delivery.
- Delayed scanner events are processed once with original timestamps; unauthenticated bridge requests are rejected.
- XLSX/PDF exports respect filters and permissions; historical records survive member deactivation.
- A backup restores correctly into a separate environment and retention logic preserves the required recovery window.

Seed at least two fictional gym workspaces, each with owner/staff accounts and varied member states, invoices, payments, expenses, and attendance. Use fictional data and local-only credentials. Perform an end-to-end demonstration of registration, photograph, membership sale, payment, attendance, renewal, approval, reporting, and cash closing.

12. Complete the implementation and handoff.

Provide working source code; safe migrations; a reproducible local setup; environment-variable examples without secrets; background worker/scheduler instructions; deployment, device integration, backup, and restoration guides; and concise operator instructions for both panels.

Include a final requirements matrix with implementation evidence and test results, a policy/assumptions register, a third-party source/license inventory, and a list of external setup dependencies. Report any unverified hardware/provider behavior precisely. Distinguish implemented and tested features from adapters awaiting real equipment or credentials.

Start by inspecting the available project and the relevant free resources. Report the initial findings and implementation sequence briefly, then carry out the work. Do not stop after producing a plan, a static interface, or a partial CRUD system. Do not claim production readiness without the corresponding verification evidence.

13. Apply the client’s latest hardware, messaging and ZIP instructions.

Add a prominent red alert strip and Renewals & dues list for memberships ending today through seven local calendar days ahead and members with pending fees. Generate a personalized WhatsApp draft for each person, using their name, gym, expiry date/countdown and amount due. Update this list from current records after payment or renewal; cover the whole workspace, not only the first directory page. Let the operator review/edit the draft and open WhatsApp with the text prefilled, then press Send themselves. Do not automatically send fee/expiry reminders unattended. Do not label an opened WhatsApp window as confirmed sending. Show a prominent Freeze membership action, last approved freeze and next eligible start; enforce one approved freeze per rolling three calendar months, including calendar month-end boundaries, at the server and under concurrent approval requests.

Require a separate WhatsApp number with country code during new member registration. Record explicit permission for gym messaging independently of the number. Offer owner/front desk member messaging, notification history, signed delivery updates and inbound replies where the configured provider supports them. Never equate provider acceptance with delivery. Encrypt workspace-specific provider credentials, exclude them from frontend datasets/logs, deduplicate callbacks and stop future automated sends after an opt-out. An unconfigured provider must remain clearly unconfigured. Do not send real member messages during development without authorization.

The registration photo screen must list available built-in and external cameras, allow selection by device ID, refresh on device changes, start only on an explicit operator action, preview/capture/retake/upload and stop tracks when finished. Camera permission and HTTPS restrictions must be handled through useful states.

The fingerprint reader brand/model has not been selected. Provide actual USB/OS device discovery and a separate reader connection screen with detected, unsupported, disconnected and capture-ready states. Supply a securely paired local service and an explicit vendor SDK adapter contract for enrollment and identification. Keep the device credential out of the browser and bind the service to the correct gym workspace. Enable enrollment/matching only when an actual supported capture driver is ready; no random identifiers, passkeys, webcam face recognition or simulated scan may be presented as real fingerprint capture. Browser USB discovery cannot by itself make arbitrary fingerprint devices compatible. After the reader is chosen, implement/test that model’s SDK and physical access behavior before claiming it works.

After completing implementation and checks, provide the source, migrations, lockfile, compiled local interface, tests, setup/operator guides, requirement audit, free repository links, license notices and this reusable master prompt in ordinary ZIP files. Each ZIP must be strictly below 24,000,000 bytes. If the complete package fits, provide one ZIP; otherwise provide numbered ZIPs whose folders can be extracted into the same directory. Exclude installed dependencies, Git history, runtime records, photographs of real members, credentials, backups and pairing keys. Verify ZIP integrity, extraction contents, hashes and file sizes. Make local startup reproducible without mandatory paid services. Report external hardware/provider/deployment dependencies candidly.
