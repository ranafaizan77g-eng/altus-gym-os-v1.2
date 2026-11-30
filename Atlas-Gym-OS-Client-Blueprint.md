# Atlas Gym OS — Client Blueprint & Demonstration Guide

Prepared 6 November 2026

## 1. How to introduce the product

“Atlas Gym OS is a gym management website that brings member records, memberships, attendance, payments, trainers and follow-ups into one workspace. The owner can monitor the business, while reception staff handle registrations, visits, renewals and fee collection through their own accounts. The system highlights unpaid fees and memberships ending within seven days, and prepares personalized WhatsApp reminders for staff to review and send.”

Describe it as a gym’s operating workspace. The owner sees the business overview; the front desk sees the daily work relevant to its permissions. These are different access views of the same system, so updates remain connected.

## 2. Product blueprint

```mermaid
flowchart TD
    A[Gym owner creates an account] --> B[Private gym workspace]
    B --> C[Owner and admin view]
    B --> D[Front desk and assistant view]
    B --> E[Restricted trainer view]
    C --> F[Members, memberships, attendance and payments]
    D --> F
    E --> G[Assigned members and training records]
    F --> H[Reports, approvals and follow-up alerts]
    H --> I[Review personalized WhatsApp reminders]
    I --> J[Staff opens WhatsApp and sends]
```

Each gym has separate records, staff, settings and financial information. An owner signs up with a username, password, display nickname and gym details. Creating a member record is a different action from creating an owner or staff login.

## 3. Who uses each panel?

| Account | Main responsibility |
|---|---|
| Platform Super Admin | Oversees gym workspace status and platform administration. This is separate from a gym’s daily reception work. |
| Gym Owner | Manages their gym, staff, policies, membership prices, finances, reports, approvals and backups. |
| Gym Admin | Handles management tasks, financial reporting, staff administration and approvals within the permissions provided by the application. |
| Receptionist / Attendance Operator | Registers members, updates permitted profile details, records attendance, renews plans, collects fees, provides receipts and submits adjustment requests. |
| Trainer | Works with assigned members and maintains training, assessment, progress and duty records. |

Permissions are enforced by the system, not just by hiding menu buttons. Current roles use predefined permission groups; a custom permission-building screen is not part of this version. Reception accounts do not receive the owner’s profit reporting, expense posting, cash closing or approval privileges.

## 4. Explanation of every main option

### Overview

The daily starting screen. It brings together member totals, attendance, current occupants, upcoming expiry, new registrations, renewals and inactive members. Authorized management accounts also see revenue, expenses, dues and profit information.

Explain it as: “This tells you what is happening in the gym and what needs attention today.”

### Members

Register members and maintain their permanent member IDs, names, contact numbers, WhatsApp numbers, addresses, age/date of birth, gender, notes and trainer assignments. Record permission for WhatsApp messaging separately from the number.

Capture a profile picture through a selected built-in or external webcam, or upload a picture. Search for members, open their profiles, edit details, deactivate profiles and review membership, visit and payment history. Deactivation preserves the historical records.

Explain it as: “This is the member’s complete gym file, including their picture and history.”

### Attendance

Find a member by name, phone or member ID and record check-in or check-out. Display their profile picture and membership status, see who is currently inside, and review previous visits. Multiple visits in one day are supported.

The application denies unauthorized check-in for expired, frozen or inactive memberships. Someone already inside can still be checked out. Fingerprint-based identification follows these same access rules once a compatible reader is integrated.

Explain it as: “Reception can identify the member and immediately see whether attendance is allowed.”

Software attendance denial does not, by itself, operate a physical door lock. A lock or turnstile requires a compatible controller and separate physical testing.

### Memberships

Create and manage Daily, Weekly, Monthly, Quarterly and Yearly plans, with configurable charges. Activate a membership, sell a day pass or renew an existing plan. Keep activation dates, expiry dates and previous membership periods as history.

The Freeze membership action submits a dated request with a reason for admin review. Extensions and discounts also use approval workflows.

Explain it as: “This manages what the member has purchased, how long it is valid, and any approved changes.”

### Finances

Record membership fees, partial payments, outstanding balances, payment methods, refunds and gym expenses. Provide member receipts and keep transaction history.

Cash handling includes an opening balance, cash received, cash expenses/refunds/movements, expected closing cash, counted cash and any difference. Bank and card receipts are kept separate from cash in the drawer. Sensitive finance actions are restricted by role.

Explain it as: “You can follow what was charged, what was received, what remains due and how the cash drawer reconciles.”

### Training

Assign trainers and record workout plans, training schedules, fitness assessments, progress notes, measurements and trainer duty/attendance details. Trainers see their assigned members rather than the entire gym’s private business information.

Current training records combine dated record types with written details. This version does not include a specialist exercise catalogue, automated workout prescription or class-booking calendar.

Explain it as: “Trainers can keep a consistent record of the member’s training and progress.”

### Reports

Review attendance, membership and financial records over selected date ranges, including daily, weekly and monthly periods. Authorized users can export supported reports to real Excel and PDF files.

Financial reporting uses a cash basis: net collections minus recorded expenses. The monthly Profit & Loss summary is an operational business report based on recorded transactions.

Explain it as: “Reports turn daily entries into information the owner can review and export.”

### Approvals

Review freeze, extension and discount requests. Keep the requester, reason, dates or amount, approval decision and reviewer in the audit history. A different authorized admin must review a request; the requester cannot approve their own request.

Explain it as: “Reception can request an exception, while management keeps control of the decision.”

### Renewals & dues

A red strip draws attention to members with pending fees and memberships ending today through seven calendar days ahead. Open the list to see each affected member, their due amount and/or expiry countdown, and a personalized reminder.

The message includes the member’s name, gym name, relevant expiry date and pending amount. Staff can review and edit it, open WhatsApp with the text filled in, and press Send themselves. The member’s WhatsApp number and messaging permission must be recorded first.

Fee and expiry reminders are prepared automatically but are not sent unattended. Opening WhatsApp is not recorded as proof that a message was sent or delivered. The live list updates after payments and renewals, and refreshes every minute while the relevant screen is open.

Explain it as: “The system identifies who needs a follow-up and writes the message; your staff reviews and sends it.”

### Notifications

Review recorded notices, reminders and configured provider message activity. Keep draft/review, sent, delivered, failed and other supported states distinct. The optional provider connection supports signed delivery updates and inbound replies; live provider behavior requires account setup and testing.

Explain it as: “This is the follow-up history, including the actual status available from the delivery route.”

### Devices & hardware

Use separate controls for the registration webcam and fingerprint reader. The photo screen lists available cameras so reception can select an external webcam. Reader controls discover authorized USB devices and connect to the local reader service.

The system distinguishes detected hardware from a reader that is ready to capture fingerprints. The fingerprint model has not been selected, so actual enrollment and matching still need that model’s compatible driver/SDK adapter and physical testing. Do not promise that every USB fingerprint device will work automatically.

Explain it as: “The connection screens are provided; fingerprint capture will be completed and verified against the reader chosen for this gym.”

### Team & settings

Create individual staff logins, disable or enable accounts, reset staff passwords and review recorded activities. Set gym information, timezone, currency, membership prices and configurable policies. Configure the optional WhatsApp Business connection and manage encrypted backup records.

Explain it as: “This controls who can use the system and how the gym operates.”

## 5. Business rules to explain clearly

**Freeze frequency:** One approved freeze per rolling three calendar months, measured from the previous approved freeze start. It is not permission to freeze continuously for three months. For example, a freeze beginning January 31 becomes eligible again April 30.

**Freeze duration:** The current default maximum is 30 days, subject to plan eligibility, dues policy and admin approval. This duration is separate from the three-month frequency limit. The owner can configure the maximum duration. Rejected requests do not consume the allowance. Profiles show the last approved freeze and next eligible start.

**Freeze effect:** Attendance is denied during the approved frozen dates. The current default extends expiry by the approved freeze duration, subject to overlap checks. Confirm this policy with the client before live use.

**Absence:** After 15 complete consecutive absent days, the member is marked inactive according to the configured local-date rules. Approved freezes pause the absence rule. Inactivation preserves payments and entitlement history; an authorized admin controls reactivation.

**Renewal:** Renewal creates another membership period rather than erasing the previous period. Payment and renewal records remain connected to the member.

**Reminders:** Seven-day expiry alerts and pending-fee drafts are generated from current records. Staff reviews and sends fee/expiry WhatsApp messages manually. This route can use the staff member’s WhatsApp app without a WhatsApp Cloud API account.

**Backups:** The local server creates encrypted daily backups while it is running, with at least 12 calendar months of retention. Keep a protected copy of the recovery key separately and arrange an off-machine backup copy. A computer that is switched off cannot run scheduled jobs.

## 6. A normal working day

1. Reception signs in and reviews the red renewal/dues alert strip.
2. An authorized operator opens the cash session for cash transactions.
3. New members are registered, photographed and given a permanent ID.
4. Staff activates the selected plan, records payment and provides a receipt.
5. Reception checks members in and out, with membership validity checked by the system.
6. Staff reviews personalized reminder drafts and sends the relevant WhatsApp messages.
7. Trainers update assigned members’ plans, assessments and progress.
8. Management reviews requests, expenses and reports, then an authorized person counts and closes cash.

## 7. Suggested client demonstration

Show these actions in order using fictional records:

1. Open the dashboard and explain its totals and alert strip.
2. Register a member and point out the generated ID and WhatsApp consent.
3. Show camera selection and the protected profile picture workflow.
4. Activate a plan, collect a partial payment and show the remaining balance.
5. Open the personalized pending-fee reminder and explain the manual Send step.
6. Demonstrate allowed attendance and an expired/inactive denial.
7. Open Freeze membership, explain the three-month limit and show Approvals.
8. Show a renewal, report export, cash closing and backup record.
9. Finish with hardware/provider setup status so expectations are explicit.

## 8. Delivery status and remaining setup

The latest local audit passed the frontend build, type checks and 31 selected automated checks. Browser checks covered approvals/freezes, collections/expenses/cash closing, training records, plan price editing, backups, date-filtered reports, renewal invoices, reminder removal and member selection beyond the first directory page. Attendance, biometric and camera operation were excluded from that latest audit; previous hardware checks are historical. See AUDIT-REPORT.md for the full evidence and DEPLOYMENT.md for hosting instructions.

Before presenting it as a fully commissioned online installation, complete hosted deployment and its unattended scheduler, select and integrate the fingerprint reader, test the webcam on the reception computer, and verify the required backup destination and recovery procedure. Provider-driven messaging and delivery/reply tracking need the gym’s provider account and live configuration. SMS is not included; the selected messaging route is WhatsApp.

The website is not currently verified as published online. Actual fingerprint capture, physical gate control and live provider delivery have not been certified in this environment. Hosting, hardware, storage and provider services can have separate costs even when the application’s dependencies are free to use under their licenses.

Confirm the client’s currency, timezone, freeze-duration/eligibility policy, closed-day treatment and cash-basis reporting before live operation. Use REQUIREMENTS.md for the detailed coverage audit and OPERATIONS.md for installation instructions.

## 9. Closing line for the client

“Atlas Gym OS connects the gym’s daily work in one place: register a member, activate their plan, collect their fee, record their visits and follow up before renewal. Management keeps control through permissions, approvals, reports and backups. The remaining commissioning work connects and verifies the gym’s chosen hardware and online services.”
