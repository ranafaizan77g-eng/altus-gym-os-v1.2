# Atlas Gym OS

## Set up a gym for handover

1. Install Node.js 22.18 or later. Run `npm ci` and `npm run start:standalone` in the extracted folder. The compiled app is included. Open http://127.0.0.1:3000 locally, or use your deployment's configured HTTPS address.
2. Select **Create your workspace** to create the owner account and choose the gym timezone and currency. For a gym in Pakistan, use `Asia/Karachi` and `PKR`. Owners sign in by selecting **Owner** and entering their username and password.
3. As owner, open **Team & settings → Add staff** to create individual **Front desk** and **Trainer** accounts. Give each person their own username and password. Have them select their role at sign-in. The owner can reset or disable their accounts, which signs out the affected staff member. The owner can change their own password under **Workspace privacy**.
4. Open **Team & settings → Membership plans** to add a plan or change its name, price, period, and availability. Edits apply to future sales. Existing memberships keep their recorded plan name, period, dates, and sale price.
5. To change the gym’s time zone, open **Team & settings → Workspace time zone → Change time zone**. For example, select `Asia/Karachi`. Attendance and reports use the saved time zone. Membership dates stay as recorded.
6. Verify an encrypted backup and a recovery before moving real records into the app. Follow the instructions under **Backups and restoration** in [README.md](README.md).

For an individual owner-only installation with a password and authenticator, use **Keep your real gym private** in [AI-AND-SECURITY.md](AI-AND-SECURITY.md). Use the team setup above for a gym with front desk and trainer accounts.

## Download records

| Where | Available downloads |
|---|---|
| **Members → Member directory** | Complete gym directory in CSV, Excel, or PDF |
| **Member profile → Download photo** | Original JPEG, PNG, or WebP image |
| **Member profile** | The member’s attendance, membership history, and payments in CSV, Excel, or PDF, according to role |
| **Attendance → Attendance history** | Full attendance for the selected date range in CSV, Excel, or PDF |
| **Reports** | Attendance, directory, plans, membership history and adjustments, payments and refunds, expenses, profit and loss, dues, cash closing, training, staff, activity, and notification history in CSV, Excel, or PDF, according to role |
| **Member profile → Payment records** | PDF receipt for each recorded transaction |
| **Team & settings → Backup & recovery** | Encrypted workspace archive for disaster recovery |

Attendance reports group visits by the check-in date. Downloaded times include the UTC offset, which distinguishes repeated times during daylight-saving transitions. The date range applies to dated reports. The directory, plan catalogue, outstanding balances, and staff directory show current records.

CSV includes stable headers for empty reports and treats formula-like text safely for spreadsheet use. In profit and loss exports, use the `Row type` column to distinguish `Summary` rows from `Transaction` rows when importing. Excel includes filters, frozen headers, and numeric money cells. PDFs include repeated table headers and page numbers. Wide tables use landscape layouts and receipts use portrait A4. CSV and Excel preserve characters outside the PDF font’s coverage.

## Ask Atlas and Logo studio

Start the included standalone build with Node.js 22.18 or newer. From this folder run `npm ci`, then `npm run start:standalone`. Open **http://127.0.0.1:3000** and select **Explore a sample gym**. Choose **Ask Atlas** to ask in English or Roman Urdu. Owners can select **Logo studio**, generate three options, preview one and choose **Save branding**.

See [AI-AND-SECURITY.md](AI-AND-SECURITY.md) for free hosted API options, local model setup, secret files, existing installation upgrades and the server operator’s admin command.

## Gym branding

Sign in as a gym owner. Open **Team & settings → Gym branding**, upload the gym logo, choose the appearance and accent colour, and check **Live preview**. Click **Save branding** to apply it for staff in this workspace. The watermark control adds or removes the logo from the workspace background. On phones the logo also appears in the top bar.

To try a logo before running the server, open `preview/branding.html` in your browser. It contains two fictional gyms and runs offline.

## Reception workflow

1. Start the configured local reader service on the reception computer.
2. Sign in as owner, admin or reception. Open **Attendance**.
3. Enter the reader pairing code if this browser tab is not paired yet.
4. Select **Check in — arrivals** or **Check out — departures**.
5. Click **Start attendance station** once.
6. A member touches the reader. A recognized identity is checked against the gym's membership rules and attendance is saved automatically when permitted.
7. A card appears with the member's photo at the top and name, member number, plan, status, expiry, phone, time and outstanding dues below. Denied entry shows the reason. If no photo exists, a clear placeholder is shown.
8. Click **Done — ready for next member**, the X, or press Escape. Scanning resumes automatically. There is no separate Scan click for each member.
9. **Stop station** prevents new captures, waits for any in-flight scan/submission and reports a confirmed result before closing. If the website cannot confirm an event, the station remains open and retries the same event; it will not pretend the event was cancelled or start a different scan. Stop before changing mode or enrolling. Leaving Attendance, switching workspace or signing out sends a best-effort Stop; keep the tab open and the reception computer awake.

The card confirms an attendance decision that is already saved. Closing it does not submit another check-in. Check-in and check-out are explicit modes so an accidental repeated touch cannot silently check a member back out.

## What is ready, and what still needs hardware setup

The source includes authenticated attendance endpoints, the paired local service, continuous-session protocol, durable safe retries and the member popup. This is a separate unpublished replacement project. The bridge example allows only this project's exact Preview origin; physical reader readiness still requires a compatible SDK adapter and an on-site test.

**This ZIP does not contain a manufacturer-specific fingerprint capture/matching adapter or proprietary SDK. USB detection alone does not identify a fingerprint.** A compatible driver and SDK adapter must be installed on the reception PC and tested with the exact reader. The Start button will report an unready/missing adapter instead of showing simulated fingerprint success.

If your reader is a SecuGen HU20/HU20-A, use the official [SecuGen driver downloads](https://secugen.com/drivers/) and [SDK information](https://secugen.com/products/sdk/). The SDK integration must support real 1:N member identification, bounded waiting and finger-release handling. A Windows Hello sign-in reader is not automatically a gym attendance identification device. See `bridge/README.md` for the complete adapter contract.

## One-time reader configuration

1. An owner/admin opens **Team & settings → Attendance devices → Register device** and selects **Live adapter** after the hardware has been commissioned. Save the generated device key privately.
2. Open **Devices & hardware** and copy the displayed workspace ID.
3. Install Python 3.10 or newer, the manufacturer driver and the trusted SDK adapter on the reception PC.
4. Create `.reader-data` in the application folder. Copy `bridge/config.example.json` into it as `config.json`. It is preconfigured only for this project's exact Preview origin. After publication, replace it with or add the replacement's exact HTTPS origin. Never reuse the previous site's origin or use a wildcard. Enter your actual workspace ID, device key and installed Python adapter module name. Origins contain no path or trailing slash. Keep this file private; never upload it with source code.
5. On Windows, double-click `bridge/start-reader.cmd`; alternatively run `python bridge/reader_service.py` from the application folder. Keep the service running during reception hours.
6. Read the pairing code from `.reader-data/pairing.key` and enter it in **Devices & hardware → Local reader service**. Click **Connect and request permission** and allow local-network access if the browser asks. USB chooser permission is optional device discovery; it does not replace the SDK.
7. Open each member's profile and **Enroll fingerprint** with the member's consent. Enrollment must produce a real stable SDK identity linked to that member. Capture/save the profile photo as well.
8. Open **Attendance** and start the station. Test two different members, a repeated touch, an unknown finger, an expired membership, check-out, unplug/replug and stopping during capture before using it with clients.

Existing `ATLAS_*` environment configuration remains supported and takes priority over `config.json`. The reader service allows only exact origins in `ATLAS_ALLOWED_ORIGINS` and answers local-network preflight only for those origins. For local testing only, set the site URL to `http://127.0.0.1:4173` and explicitly add that exact origin. A browser may also ask for local-network permission; grant it only for this site. Do not turn off browser security or certificate checks if permission is blocked.

## Owner dashboard

Click Total members, Checked in today, Expiring soon or Revenue today to open matching records. The monthly registration, renewal, inactive and currently-inside counts are also buttons. Finance and report cards open payment, expense, cash and dues breakdowns. Member rows open the existing profile/actions. Lists have database-side pagination and use the whole authorized gym, not only the first 100 loaded members. Staff permissions still apply.

## Run the updated application

Use Node.js 22.18 or newer. In the extracted application folder:

```sh
npm ci
npm run build:standalone
npm run start:standalone
```

Open `http://127.0.0.1:3000` or the port set in your environment. The Dockerfile uses this standalone build. On startup, the server applies pending source-defined migrations to the database configured for this project. For an upgrade, back up the current deployment and test a recovery in staging before pointing the updated app at its persistent database. The optional `npm run build` command is the original alternate Cloudflare build, not the Manus standalone deployment command.

## Verification

```sh
npm run typecheck
npm test
npm run test:reader
npm run test:ui
npx eslint lib/dashboard.ts lib/attendance-result.ts app/attendance-station.tsx app/dashboard-details.tsx app/workspace.tsx app/hardware.tsx lib/api.ts tests/reception.test.ts
npm run build:standalone
```

`UPDATE-VERIFICATION.md` is a historical source-archive record, not verification of this replacement. Current checks and any unresolved baseline issues must be recorded for this project's own source. Test reader identities exist only in test fixtures. The application never manufactures a fingerprint match.
