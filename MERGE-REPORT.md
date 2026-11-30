# Merge report — 15 November 2026

## Result

Your official website archive is the base. The supplied SourceAFIS 3.18.1 Java
repository is preserved under `vendor/sourceafis-java`. A Java matcher CLI and
Python adapter connect fingerprint image extraction/matching to the existing
reader service and attendance endpoints. The website frontend and database
schema did not need changes for this integration.

The reader service now supports optional enrollment commit/cancel hooks. The
SourceAFIS adapter stores templates encrypted by a separately supplied key,
separates templates by gym/device, preserves member reader IDs on re-enrollment,
and rejects duplicates or ambiguous matches. Existing vendor adapters without
these hooks continue to work.

## Verification results

| Check | Result |
|---|---|
| Existing website automated tests | 41 passed |
| TypeScript type checking | Passed |
| Standalone website build | Passed; bundled standalone output rebuilt |
| Reader service and Python adapter tests | 13 passed |
| Included upstream SourceAFIS source compilation | Passed |
| Java matcher packaging | Passed; prebuilt JAR included |
| Real extraction from upstream sample fingerprint images | Passed |
| Matching sample of the same finger | Passed |
| Different-finger sample rejection | Passed |
| Ambiguous match rejection | Passed |
| Empty database and invalid image handling | Passed |

Java compilation and execution used OpenJDK 21. The environment's runtime lacks
the Java release-signature archive, so this build used Java source/target 11
instead of `--release 11`. Execution on Java 11 was not tested; use Java 21 for the
included binary. The supplied build configuration supports a full JDK 11+.
Upstream's complete test suite was not run. The wrapper uses the repository's
sample images for functional testing; these are never configured as live scans.

## Still required before live use

- A real SDK capture provider for your exact scanner; the supplied provider is
  an explicitly disabled implementation template.
- Windows installation, USB capture, quality/liveness checks where available,
  and testing with actual members and different fingers.
- Calibration and performance checks on the actual scanner/enrollment count.
- Browser local-network access and hosted API compatibility testing.
- Proper reception-account file permissions, separate key backup and recovery.
- Live deployment, database backup and operational attendance testing.

No real fingerprint capture, live Manus deployment, production data migration,
physical gate integration, or multi-PC template synchronization was performed.
The prebuilt JAR is a matcher, not a scanner driver or Windows installer.

## Archive contents and provenance

`MERGE-MANIFEST.json` records original archive SHA-256 hashes, original-file
changes, and packaged file checksums. Upstream source files are retained unchanged.
Original audit/provenance documents describe the earlier website; this report
describes the added integration. Runtime dependency license notices are retained
under `LICENSES/sourceafis-runtime`.

The final ZIP excludes installed Node dependencies, temporary build directories,
private keys/data, Python caches and test runtime state. It includes the compiled
matcher JAR and standalone web output. See `START-HERE.md` first.
