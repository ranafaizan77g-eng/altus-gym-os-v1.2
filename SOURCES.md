# Free source resources and provenance

Research links checked on 6 November 2026. These projects are references, not merged application bases. Atlas’s domain services, database and interface were authored for this brief using the local Sites/Vinext starter and npm dependencies. No entire third-party gym application, gym-specific records, paid admin template or biometric vendor SDK is bundled.

| Resource | Useful reference | Source license / caveat |
|---|---|---|
| [Fitness360/Gymkhana](https://github.com/gymkhana-fitness-360/gymkhana) | Next.js membership, invoicing, attendance and gym scoping | [Apache-2.0](https://github.com/gymkhana-fitness-360/gymkhana/blob/main/LICENSE). Review public/open-core scope; do not assume all advertised features are free or implemented. |
| [GymFlow](https://github.com/MujahidAbbas/gymflow) | Laravel members, trainers, invoices/expenses, tenant test patterns | [MIT](https://github.com/MujahidAbbas/gymflow/blob/main/LICENSE). Portfolio project; separately verify any commercial dashboard assets. |
| [Gym Platform API](https://github.com/gym-application-org/gym-platform-api) | .NET tenant authorization, subscriptions, workouts and gate events | [MIT](https://github.com/gym-application-org/gym-platform-api/blob/main/LICENSE). Backend reference; not a complete matching website. |
| [Spine Fitness](https://github.com/imlakshay08/spine-fitness-gym-management-system) | Rails payments, receipts and biometric bridge | [MIT](https://github.com/imlakshay08/spine-fitness-gym-management-system/blob/main/LICENSE). Validate bridge authentication and multiple visits per day before reusing. |
| [wger](https://github.com/wger-project/wger) | Workouts, assessments, fitness tracking and REST API | [AGPL-3.0](https://github.com/wger-project/wger/blob/master/LICENSE.txt). Reference only here; no wger code/data copied. Its copyleft conditions matter if integrating its code. |
| [pyzk](https://github.com/fananimi/pyzk) | Network ZKTeco attendance device protocol reference | [GPL license](https://github.com/fananimi/pyzk/blob/master/LICENSE). Unofficial, model-dependent; not a generic USB fingerprint driver. Not included as a dependency. |
| [Geniobits gym management](https://github.com/Geniobits/gym-management-software) | JavaFX desktop attendance/fingerprint architecture | [Repository](https://github.com/Geniobits/gym-management-software) advertises MIT; vendor SDK has separate terms. Reference only, no SDK bundled. |
| [restic](https://github.com/restic/restic) | Optional off-machine encrypted backup tooling | [BSD-2-Clause](https://github.com/restic/restic/blob/master/LICENSE). Not required by Atlas’s own encrypted archive/restore implementation. |

## Libraries actually used

- React / React DOM: https://github.com/facebook/react — interface.
- Vinext: https://github.com/cloudflare/vinext — hosted Next-compatible framework.
- Drizzle: https://github.com/drizzle-team/drizzle-orm — schema/migrations.
- bcrypt.js: https://github.com/dcodeIO/bcrypt.js — password hashes.
- ExcelJS: https://github.com/exceljs/exceljs — actual XLSX exports.
- pdf-lib: https://github.com/Hopding/pdf-lib — PDF reports/receipts.
- Lucide: https://github.com/lucide-icons/lucide — interface icons.
- Rolldown: https://github.com/rolldown/rolldown — standalone frontend build, supplied through Vite’s dependency tree.
- Node SQLite: https://nodejs.org/api/sqlite.html — local database; PostgreSQL driver is optional.
- Free starter components include shadcn/Radix/Base UI packages; installed package license notices accompany the handover. The retained vendor/shadcn-tailwind-4.13.0.LICENSE.md covers its vendored CSS.

package-lock.json records exact installed versions and integrity values. LICENSES/ contains license/notice files from installed packages and a machine-readable inventory. This inventory is broader than the browser bundle and includes development tooling. No copies of the external gym repositories above are distributed, so there is no adopted reference-repository commit to attribute. Verify and pin a commit before importing any future code from those repositories.

## Hardware and messaging documentation

- [Browser camera enumeration](https://developer.mozilla.org/en-US/docs/Web/API/MediaDevices/enumerateDevices): permission and secure-context restrictions.
- [WebUSB device selection](https://developer.mozilla.org/en-US/docs/Web/API/USB/requestDevice): explicit user device authorization; does not provide a vendor fingerprint matcher.
- [WebUSB previously authorized devices](https://developer.mozilla.org/en-US/docs/Web/API/USB/getDevices).
- [WhatsApp Cloud API](https://developers.facebook.com/docs/whatsapp/cloud-api/): business account, templates and webhooks. The app requires your own configuration; no live provider credentials are included.

Free source access does not include hardware, hosting, a vendor’s commercial SDK, domains, cloud storage or provider message delivery fees. The delivered local application runs without those optional accounts; live fingerprint scanning and external reminders need the relevant compatible hardware/provider setup.
