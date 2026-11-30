# Atlas Gym OS handover verification

Verified on 23 November 2026 with synthetic gym data on the standalone Node and SQLite build.

| Area | Verified behavior |
|---|---|
| Sign-in and staff access | Owner, Front desk, and Trainer can sign in with separate credentials. Sign-out immediately returns to role sign-in after registration. Tests cover wrong-role access, account reset, revocation, and cross-gym isolation. |
| Membership plans | Owners can edit the name, period, price, and availability. New sales use the updated terms. Historical labels, dates, and amounts survive future edits and backup recovery. |
| Time zone | Owners can change their gym’s time zone from Team & settings. A change affects report dates, day boundaries, and displayed times. Stored visits and membership dates are preserved. Exported attendance distinguishes repeated local times by their UTC offset. |
| CSV, Excel, and PDF | All 14 report types were parsed in each format. Browser downloads of the member directory, history, payment register, receipts, attendance, staff and training files were verified. Files contain stable headings and report dates. PDFs include pagination. Excel preserves numeric amounts and has filters and frozen headings. |
| Upgrade and recovery | A copy of the previous SQLite installation was migrated with sales amounts and dates intact. A new encrypted archive and its separate copy matched. Recovery preserved both plan versions, the profile photo, and the saved time zone. |

The application passed 89 automated tests, 23 reader service tests, and the reception and sign-in interaction suite. The Chromium walkthrough verified the updated app with browser downloads and the offline restore command.

Production verification requires the intended host and database, a working backup schedule, and the physical fingerprint reader with its SDK adapter. CSV and Excel preserve text outside the PDF font’s coverage.
