# Atlas Gym OS deployment and operations

## Project status

The source package can run locally with SQLite or on a host with a MySQL-compatible `DATABASE_URL`. Use the checked-in Dockerfile for a standalone container. The app listens on `PORT` (3000 by default) and exposes `/_app/health` for readiness.

For a new deployment, provision a persistent database and complete the team setup in [START-HERE.md](START-HERE.md). For an upgrade, keep your established database and backup key. Test the upgrade against a staged copy of the current data, then reuse the production database connection or persistent SQLite directory during the upgrade. The server applies ordered migrations from `drizzle/`. The membership migration records the current plan name and period on older sales. Those labels are the ones available in the earlier database. Later plan edits preserve the saved values.

## Origin and session security

Browser API requests remain root-relative (`/api/...`) and same-origin; the app does not enable wildcard CORS or trust forwarded Host values. Mutations with the exact configured public Origin continue through the strict same-origin path. If the Preview proxy rebases the request URL or rewrites Origin to loopback, the app accepts a mutation only with its `X-Atlas-Same-Origin: 1` marker and browser proof of `Sec-Fetch-Site: same-origin`; the loopback-rewrite case additionally requires a Referer matching the configured public origin. In production, when Origin and the server-built request URL are both loopback and ATLAS_PUBLIC_URL is unset, equality alone is insufficient: require the app marker plus same-origin Fetch Metadata (or a strict Referer fallback). When Fetch Metadata is absent, the existing exact-Origin or configured-Referer fallback applies only to the corresponding canonical public-origin path; it does not authorize a rebased loopback Origin. If the proxy omits Origin, the same marker must be paired with same-origin Fetch Metadata or, when metadata is absent, a Referer matching the configured public origin. Any supplied Referer must match the trusted public origin for that path, and a configured `ATLAS_PUBLIC_URL` remains the exact browser-facing allowlist. Only the signature-authenticated WhatsApp webhook, bearer-key-authenticated reader callbacks, and cron-secret-authenticated job endpoint may omit browser proof; their separate credential checks remain mandatory. This is a narrow proxy compatibility path, not a general cross-origin grant.

The active Manus Preview ingress was observed rewriting the browser-facing `Origin` to `http://127.0.0.1:3000` while preserving the configured Preview Referer. When `ATLAS_PUBLIC_URL` is configured, this loopback-rebased Origin is accepted only when it is a canonical HTTP loopback origin (`127.0.0.1`, `localhost` or `[::1]`) and all three browser/application proofs are present: `X-Atlas-Same-Origin: 1`, `Sec-Fetch-Site: same-origin`, and a Referer whose origin exactly equals `ATLAS_PUBLIC_URL`. No request Host or forwarded Host value is used to establish the public origin. Other mismatched Origins, missing-marker requests, and cross-site or same-site cross-origin requests remain blocked.

For Preview, set `ATLAS_PUBLIC_URL` to the exact HTTPS origin returned by the bound project's WebDev configuration; do not derive it from `Host` or a forwarded header. For the published container, set it to that replacement's actual HTTPS origin once known; do not guess or derive it from Host. Until then, production loopback requests require browser/app proof as described above. The app session cookie remains `HttpOnly; SameSite=None; Secure`, which is eligible for the embedded HTTPS Preview; browser third-party-cookie restrictions may still apply.

## Reception reader bridge

The reader bridge has a separate exact-origin allowlist. Its default allows no website origins. The included `bridge/config.example.json` names only this project's current Preview origin for testing; after an explicitly requested publication, replace or add only the replacement's actual origin. Do not retain the previous Atlas URL or use `*`. The bridge answers the required local-network preflight only for an explicitly allowlisted origin and still requires its private pairing code.

No physical scanner, manufacturer SDK adapter, door controller, camera hardware, live WhatsApp provider, external AI provider or protected backup key is commissioned by this project. USB discovery is not fingerprint capture. Do not claim live hardware or provider readiness until it is configured and tested on the actual device.

## Data and optional providers

Set a persistent `BACKUP_KEY` or `BACKUP_KEY_FILE` for managed MySQL and schedule the maintenance job. For SQLite, mount `ATLAS_DATA_DIR` on persistent storage. Keep the backup key separately, and use an independent volume with `ATLAS_BACKUP_COPY_DIR` or take encrypted copies off the host. Test an archive restore into a new directory before users move over. See [README.md](README.md).

The source includes an authenticated scheduled-maintenance callback, but no replacement production schedule is claimed. Register a platform job only after publication and explicit operational setup. External reminders still depend on consent, review and provider configuration.

## Before publication

Verify `/_app/health` on the deployed instance. Configure `ATLAS_PUBLIC_URL` and the reader origin allowlist for the actual HTTPS address. Run through sign-in for each role, export a report, create a scheduled or manual backup, and restore it in isolation. Test the actual reader and configured providers on the target deployment.
