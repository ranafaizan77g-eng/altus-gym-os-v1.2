# Reception update — verification record

> Historical source-archive verification only. This record describes an older bundle and a previous Atlas deployment; it is not evidence for the separate replacement project. The replacement has not been published, and the previous website is unchanged.

Prepared 17 November 2026 from `Atlas_Gym_Updated_Continuous_Attendance.zip` and the source branch used by that earlier update. Its public-site address is intentionally omitted here.

## Implemented changes

- Continuous attendance station: one start for sequential bounded scans, explicit check-in/check-out mode, automatic attendance when the existing access rules permit it, a photo-first result card, Done/X/Escape to resume, and truthful denied/unknown states.
- Paired reader protocol v2: one active browser session per reader, lease/heartbeat, workspace and exact-origin checks, stable request/event keys, a private pending-event journal, retry after uncertain delivery or process restart, duplicate-result cache, same-finger cooldown, stop-during-capture protection and enrollment locking.
- Stop drains an in-flight submission before acknowledging success. If the website cannot confirm an event, the session remains available to retry the same key; the service cannot capture a different fingerprint in its place and does not present an unresolved event as success.
- Authenticated result lookup supplies membership status, expiry, photo URL, phone and permitted balance. Unknown and denied identities do not receive fabricated member details or successful check-ins.
- Owner overview, monthly counts, finance cards and report cards open gym-scoped paginated detail lists; counts and aggregate amounts are calculated by the database, and the requested detail rows use SQL `LIMIT`/`OFFSET`. Existing profile, trainer-assignment and permission rules remain in force.
- Dashboard timestamps use gym-local day boundaries. New/renewal and attendance queries are tenant-scoped; a dashboard refresh failure preserves the open interface.
- The older project's reader bridge allowed only its configured production origin and returned explicit Private Network Access preflight headers; localhost and other unlisted origins were rejected unless explicitly added for local development. The replacement's bridge policy is configured separately.
- No schema migration, client-data import, production sample seeding or change to the published `ATLAS_PUBLIC_URL` was included.

## Executed checks

| Check | Result | Scope |
| --- | --- | --- |
| `npm ci` | PASS | Locked dependencies installed. |
| `npm run typecheck` | PASS | TypeScript completed without errors. |
| `npm test` | PASS — 47 tests | Business, permission, tenant isolation, attendance, dashboard and reception cases on isolated in-memory SQLite. |
| `npm run test:reader` | PASS — 23 tests | Session restart/replay, Stop races, exact live-origin preflight and rejected localhost/untrusted origins; no physical device or hosted member data. |
| `npm run test:ui` | PASS — 20 checks | jsdom interaction checks with test fixtures; not a visual or physical-hardware certification. |
| Targeted ESLint | PASS — 0 errors, 12 warnings | Changed feature-related TypeScript paths; remaining warnings are image/framework, effect-dependency and unused-symbol guidance. |
| `npm run build:standalone` | PASS | Production React bundle and standalone assets, matching the Dockerfile build path. |
| Full-repository `npm run lint` | **FAIL — 19 errors, 18 warnings** | Errors are in untouched files: `lib/operations.ts`, `lib/recovery.ts`, `lib/runtime.ts`, `standalone/mysql.ts`, `standalone/server.ts`, `tests/audit.test.ts`, `tests/business.test.ts` and `tests/testkit.ts`. They were not introduced or edited by this update. This is a static lint gate, not a production runtime result. |

The repository-wide lint warnings/errors do not fail TypeScript compilation, automated feature tests or the standalone build. They are recorded here rather than hidden or fixed by weakening ESLint rules. The updated SQL behavior was tested using isolated SQLite; this update did not read or write production gym rows and did not exercise its new drilldown queries against the live MySQL database.

## Limits of this verification

- The ZIP does not contain a manufacturer-specific fingerprint capture/matching adapter or proprietary SDK. No physical reader was available here. A compatible driver and trusted vendor SDK adapter must be installed and commissioned on the reception computer before real fingerprint identification works. USB discovery alone does not prove capture readiness. No fake match was used as a production result.
- Actual browser local-network permission, the selected reader's enrollment/capture behavior, finger-release timing, camera hardware and any door relay still require an on-site check with the intended devices.
- New drilldown regression data stayed in isolated SQLite. No production database rows were inspected, changed or seeded. No migration was added.
- No live WhatsApp provider send, protected backup-key setup or full visual/responsive browser certification was part of this update.
- No assertion that a website can have zero possible bugs is made. The checks above cover the reported cross-origin path and regression scenarios; they do not replace reader commissioning or normal operational monitoring.

## Commissioning on the reception computer

Use `START-HERE.md` and `bridge/README.md`. Confirm the actual model/SDK, real enrollment, two consecutive members, no-photo fallback, expired membership, unknown finger, repeated touch, checkout, unplug/replug, website outage, browser tab closure, service restart and an interrupted in-flight event. If delivery is uncertain, let the local service retry its durable event key and review attendance history before continuing. Keep existing database and photo backups before deploying future application changes.
