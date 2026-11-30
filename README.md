# Atlas Gym Workspace

See [AI-AND-SECURITY.md](AI-AND-SECURITY.md) for the current assistance, logo design and private deployment features.

This is a separate, unpublished recreation of Atlas Gym OS from the updated source archive. It preserves per-gym branding, the continuous reception attendance station, dashboard drilldowns and the SourceAFIS reader integration; it does not modify or claim the previous Atlas site.

## Customise a gym

1. Sign in as the gym owner and open **Team & settings → Gym branding**.
2. Choose **Upload logo** and select a PNG, JPG or WebP file up to 4 MB. The editor preserves the logo’s proportions and transparency when present.
3. Select **Light** or **Dark**. Choose a swatch, use the colour picker or enter a six-digit hex colour. Use **Show logo on the workspace background** to toggle the watermark in page headings and on the workspace background.
4. Check **Live preview** and click **Save branding**. The sidebar, mobile header, page headings, buttons, active navigation, charts and browser tab use the saved appearance. **Powered by Atlas Gym OS** appears below the gym name. **Replace logo**, **Remove logo** and **Discard changes** are available in the same editor.

The current workspace owns its branding. Its staff see the saved appearance after signing in or refreshing. Existing gyms start in the light Atlas theme and use their initials until a logo is uploaded. Encrypted gym backups include branding and the logo.

Open `preview/branding.html` directly in a browser to try the editor on two fictional gyms. That standalone preview keeps changes in the open tab. The full application saves changes to its database.

A gym management application with separate workspaces, owner/front-desk/trainer access, member profiles and pictures, memberships, approval workflows, visits, payments, cash closing and reports. Encrypted backups require a protected recovery key to be configured.

## Run locally

Use Node.js 22.18 or newer (checked on Node.js 22.23.4).

1. Extract the source archive and open a terminal in its directory.
2. Run `npm ci`.
3. Run `npm run build:standalone`.
4. Run `npm run start:standalone`.
5. Open `http://127.0.0.1:3000`. If you set `PORT=4173` using the example environment, open `http://127.0.0.1:4173`.

Choose **Explore a sample gym** for fictional editable records, or **Create your workspace** for an empty gym. The sample has two gyms and owner, reception and trainer views. Sample role switching is enabled only for explicitly marked fictional workspaces. It is unavailable in real gym workspaces.

There are no published default login credentials. Registration creates a gym owner. An operator can grant platform administration from a trusted server terminal. See AI-AND-SECURITY.md. Member registration does not create a login account.

Local records are stored in `.data/atlas.sqlite`; private files and encrypted backups live in `.data/files`. A randomly generated local recovery key is stored in `.data/backup.key` if `BACKUP_KEY` is absent. Keep that key in a separate secure location. Losing it makes the encrypted backups unrecoverable. Protect the data directory with OS access controls and full-disk encryption.

## Architecture and database decision

The interface uses React/TypeScript, and all domain actions go through the same permission-checked service layer. The supplied archive also contains a legacy Cloudflare Worker entry point; this replacement does not use that Cloudflare runtime.

The standalone Node server uses the project's MySQL-compatible managed `DATABASE_URL`. The adapter applies source-defined migrations in `drizzle/` and stores durable uploaded files in the managed database's `atlas_files` table. The app records and files are not stored on the container's temporary disk. This replacement uses its own managed database; no archive database or customer records were imported.

For a local standalone run, omit `DATABASE_URL` to use SQLite in `.data`. `npm run build:standalone` creates the same React interface for the standalone server. A future Manus production container uses the checked-in `Dockerfile`, not the legacy Worker, external Vercel/Netlify or PostgreSQL deployment paths.

## Daily operation

Owner: review settings and prices; create individual staff accounts; register members and take/upload their photos; activate memberships; collect partial/full payments; assign trainers; review adjustment requests; monitor dues and reports. A separate authorized admin reviews freeze, extension and discount requests; the requester cannot approve their own request.

Reception: register/edit permitted profiles, renew plans, collect fees, issue receipts, check members in/out, and submit adjustment requests. Profit reports, expense posting, cash closing, staff management and approvals require the corresponding higher permissions.

Trainer: see assigned members and create workout, assessment, schedule and duty-attendance records. Member and trainer attendance are separate records.

Open a cash session before collecting or spending cash. Card/bank payments do not increase cash-in-hand. Closing records expected cash, counted cash and variance. Refunds and cash movements remain separate audited records.

## Policies requiring client review

- Currency and timezone are chosen when creating each gym; default examples use USD and UTC without inferring a client jurisdiction.
- Membership starts/ends are inclusive local dates. A calendar-month membership ends the day before its next calendar renewal boundary; month ends are clamped.
- Early renewal follows the existing period; late renewal starts today unless another non-overlapping date is selected.
- One approved freeze per rolling three-calendar-month window. Default maximum duration: 30 days. Default eligible periods: monthly, quarterly, yearly. Clear dues before approval by default. Approved freeze extends expiry by default; an extension overlapping an already sold future period is rejected.
- Inactivity occurs after 15 complete calendar days without an allowed visit, using the later activation/attendance anchor. Approved freezes pause the rule and start a new absence window afterward. Closed weekdays are excluded only when explicitly configured in stored policy.
- Inactivation preserves invoices, payments and entitlement history. An admin reactivates absence-inactive members. Renewal does not silently reactivate them.
- Financial reports use a cash basis: net collections minus recorded expenses. They are operational reports, not jurisdiction-specific tax filings.
- When `BACKUP_KEY` is configured, encrypted backups keep a recovery history for at least 12 calendar months. No automatic deletion of backup objects is implemented, so monitor storage usage and prune only after checking `retain_until`. Keep one encrypted archive on separate storage and retain the original encryption key securely.

## Scheduling while the browser is closed

The local standalone server runs checks every minute while its process is running; `npm run jobs:run` can also be called by local cron or Windows Task Scheduler. The alternate `POST /api/jobs/run` endpoint accepts an independent `CRON_SECRET` as a bearer token and must never expose that secret to the browser.

The source includes an authenticated platform Heartbeat callback at `/api/scheduled/atlas-maintenance`. It verifies the platform task ticket, resolves the scheduled task identity and checks its registered task UID before running, with a short database lease to suppress duplicate retries. No published callback schedule is claimed for this replacement. Reminder drafts and any external messages still depend on the app's consent, credentials, review and queue conditions; encrypted backups and stored WhatsApp provider credentials remain unavailable until protected project settings are configured.

## Backups and restoration

Backups use AES-256-GCM and contain gym records, associated account password hashes, profile photos, attendance, memberships and financial history. Keep the original backup key and the encrypted archive in separate protected locations. For local SQLite the default key is stored in `.data/backup.key`. For managed MySQL set a persistent `BACKUP_KEY` or `BACKUP_KEY_FILE` in your hosting environment. Use the provider’s database recovery features alongside workspace archives on a shared deployment.

The local standalone scheduler runs while the server is on. On a managed deployment, configure and monitor the platform heartbeat or the authenticated scheduler. Each active real gym gets a daily archive when its scheduler and key are working. A backup covers records up to the time the snapshot was taken. Create a manual archive before a migration or major change. In **Team & settings → Backup & recovery**, check the archive date and status and download the latest copy. Missing photos or storage failures are reported as a failed backup. If saving the separate copy failed and the main archive was stored, you can still download the main archive from that row.

To copy each new archive automatically, set `ATLAS_BACKUP_COPY_DIR` on the standalone host to the absolute path of an existing, private directory on an independent persistent volume. Mount it before starting the app. On a hosting plan without a separate volume, download copies to separate protected storage. The primary database and its file storage must also persist across deployments. If you use local SQLite in a container, mount `ATLAS_DATA_DIR` as a persistent volume.

For an offline restore, use a separate SQLite directory and keep the production app running against its original data. Set `ATLAS_DATA_DIR` to the recovery directory and `BACKUP_KEY_FILE` to the original key file, or set `BACKUP_KEY` in the environment. Remove managed database credentials from the recovery process. Run:

```sh
npm run restore:local -- path/to/backup.agbackup
```

Start the app against the recovered directory using the original key. Sign in and verify records, profile photos, visits, reports and staff access. Older archives with an absent photo return affected member numbers in `missingMedia` so the operator can replace those photos. Staff sign in again after recovery. Reconfigure provider tokens and server-side settings separately. Back up the reception PC’s reader database and configuration separately according to the scanner vendor’s instructions.

## Integrations and verification limits

- Webcam selection, plug/unplug refresh, preview/capture/retake/upload are implemented. File storage access is checked against the current gym. Actual camera hardware permission/capture requires testing on the reception computer.
- Authenticated enrollment/event endpoints, OS USB discovery, the local paired reader service, device mappings, deduplication and access decisions are implemented. A compatible fingerprint capture/matching SDK adapter is not included. USB discovery does not prove fingerprint capture support; physical enrollment, capture and any door relay remain uncommissioned. See `bridge/README.md`.
- WhatsApp number/opt-in, member messaging, encrypted per-gym configuration and signed inbound/delivery webhooks are implemented. No live WhatsApp message has been sent from this replacement. Manual review/open-in-WhatsApp remains available without a paid provider. Persisting API credentials requires `BACKUP_KEY`, which is not configured. SMS is not included because the requirement permits SMS or WhatsApp.
- QR scanning is not part of this delivered build; manual attendance and the biometric adapter are the supported inputs.
- The regression suite exercises business rules against isolated SQLite. The replacement's database migrations and live production behavior require verification; no archive customer records were read, imported or seeded. Physical hardware and external provider connections require their own commissioning checks.

## Verification

Current tests and build results for this replacement will be recorded in its delivery status. `UPDATE-VERIFICATION.md` is a historical source-archive record only and does not certify this replacement. Reader fixtures do not use physical hardware, and browser-local-network permission requires a real reception-computer check.

Run `npm test`, `npm run test:reader`, `npm run test:ui` and `npm run typecheck`. `AUDIT-REPORT.md`, `atlas-package-verification.json` and the original preview images are historical records from earlier versions. See `DEPLOYMENT.md` for this separate replacement project's Preview and publication setup. Owner settings support editing/archiving plan prices without changing historical invoices.

See `REQUIREMENTS.md` for coverage, `SOURCES.md` for repository review and dependency provenance, and `LICENSES/` for bundled third-party notices. No paid source packages or commercial dashboard themes were used.
