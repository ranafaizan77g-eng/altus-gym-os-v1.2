# Atlas Gym OS — Replacement Website Plan

## Scope and approach
Continue the existing Atlas Gym OS replacement project, originally based on `Atlas_Gym_OS_AI_and_Security(1).zip`; for this update, treat the latest uploaded `Atlas_Gym_OS_Refined.zip` as the canonical source. Preserve the supplied interface, typography, theme, navigation, gym workflows, AI assistant, logo studio, and accessibility/responsive behavior rather than redesigning or simplifying it. Keep this update on the currently bound Manus project; do not modify or claim ownership of the separate previous Atlas URL.

Import the reviewed Node/TypeScript application and its existing standalone HTTP entrypoint. Keep browser API calls root-relative and same-origin (`/api/...`). Preserve the CSRF/origin defense; diagnose and correct proxy-origin mismatches using the actual browser-visible same origin and narrowly scoped validation, never wildcard CORS, a disabled check, or a fabricated public hostname. Keep any reception-PC bridge origin allowlist exact and set it only for the replacement's real published origin once that origin exists. Do not frame-block Manus Preview; do not derive browser-visible absolute URLs from the internal Host.

Use this new project's managed MySQL database and server. Review source migrations before startup; apply only repeatable migrations to the new, empty project database. Do not copy archive-local databases, app accounts, customer/member records, private files, backups, API keys, pairing/device keys, biometric templates, or encryption keys. Do not invent defaults for protected secrets. Preserve existing authentication, gym-role authorization, tenant isolation, consent checks, and truthful device/provider status. AI should explain and answer questions about website operation broadly and answer real gym questions only from the signed-in user's permitted, current-gym data. Keep refusal behavior for unsupported, secret, unrelated, or unauthorized requests; never bypass authorization or use AI to change records.

Retain the logo handling rules in the source: normalize uploads to the existing bounded 512-pixel-side/4 MiB constraints, produce a 384 × 384 transparent PNG emblem from Logo Studio, and retain proportional display sizing (46 × 46 px desktop sidebar and 32 × 32 px mobile top bar, with existing editor/preview sizes). Preserve project-root `app.config.ts` logo metadata.

## Design
The archive is the definitive visual reference. Keep its Atlas visual identity, current layout, navigation, color and theme system, iconography, spacing, logo treatment and interactions. Do not introduce a new style system or stock imagery. Maintain its responsive desktop/mobile behavior. Brand voice remains the supplied product's practical gym-operations voice.

## Implementation and deployment
1. Set up project diagnostics before application-code edits; reconcile the latest refined archive with the active project and apply its source files while preserving current files outside the archive, secrets, local data, generated dependency/cache folders and private runtime state.
2. Pin and install the archive's existing npm toolchain/lockfile. Review and adapt environment-dependent runtime values without embedding credentials. Add the project route manifest and retain the standalone Node server/container contract.
3. Verify the origin guard for both the actual Manus Preview origin and root-relative requests. Add regression coverage for legitimate same-origin state changes and blocked cross-origin requests. Keep the local reader service as a separate exact-origin boundary.
4. Review the migration chain against the new database and use the app's intended additive migration runner. No production customer records are imported or seeded.
5. Run typechecking, application tests, reader-service tests, UI checks, focused lint, and the standalone build where available; record exact results and known hardware/provider limitations.
6. Save a project checkpoint to the canonical Manus project remote when the implementation is ready. The existing `publishing.auto_publish: true` setting will publish an accepted checkpoint under its current authorization; do not change that setting, use Vercel for this update, or claim the separate previous Atlas URL has changed.

## Main project structure
- `app/`, `components/`, `hooks/`: Atlas routes, UI, styling, branding and responsive interactions.
- `lib/`: application API, authentication, roles, domain rules, reports, assistant, logo design, messaging and recovery.
- `db/`, `drizzle/`: database schema and ordered source migrations for the new managed database.
- `standalone/`: production Node HTTP listener, MySQL adapter, durable file storage and scheduled callback.
- `bridge/`: reception-PC reader protocol and adapters; never host local pairing keys or biometric templates.
- `public/`: favicons, route manifest and public static resources.
- `tests/`, `scripts/`: feature, API, database, reader and UI checks plus repeatable build/install helpers.
- `Dockerfile`, `app.config.ts`, `plan.md`, `TODO.md`: production container, project-logo metadata, implementation plan and delivery outcomes.
