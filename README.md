# Aviz Hello (iOS)

[IlayZloof/aviz-hello-ios](https://github.com/IlayZloof/aviz-hello-ios): a minimal SwiftUI "Hello, World" app that proves a fully cloud-based pipeline: GitHub Actions (macOS runner) → build → sign → upload to TestFlight. No local Mac needed.

- Bundle ID `co.aviz.hello`, Team ID `6JUBUYK73K`, iOS 16+, iPhone only.
- `project.yml` is an [XcodeGen](https://github.com/yonaskolb/XcodeGen) spec. The `.xcodeproj` and `Info.plist` are generated in CI and not committed.
- `fastlane/Fastfile` lane `beta` archives with Xcode **automatic, cloud-managed signing** (`-allowProvisioningUpdates` + App Store Connect API key) and uploads to TestFlight.

**No certificates, provisioning profiles or API keys are stored in this repo.** The API key comes from GitHub secrets, is written to the runner's temp directory for the build only, and is deleted afterwards.

## Required secrets

| Secret | Value |
|---|---|
| `ASC_KEY_ID` | App Store Connect API key ID |
| `ASC_ISSUER_ID` | Issuer ID (App Store Connect → Users and Access → Integrations) |
| `ASC_KEY_CONTENT` | The `AuthKey_<KEY_ID>.p8` file, base64-encoded as a single line |

Use a Team key with the Admin role (needed for cloud-managed signing).

```bash
gh secret set ASC_KEY_ID    -R IlayZloof/aviz-hello-ios
gh secret set ASC_ISSUER_ID -R IlayZloof/aviz-hello-ios
base64 -w0 AuthKey_<KEY_ID>.p8 | gh secret set ASC_KEY_CONTENT -R IlayZloof/aviz-hello-ios
# macOS: base64 -i AuthKey_<KEY_ID>.p8 | tr -d '\n' | gh secret set ASC_KEY_CONTENT -R IlayZloof/aviz-hello-ios
```

## Running

```bash
gh workflow run testflight.yml -R IlayZloof/aviz-hello-ios
```

Or Actions → TestFlight → Run workflow. The job waits for TestFlight processing (up to 30 min) so the run reports the processing result; set `SKIP_WAITING=true` in the fastlane step's env to return right after upload. On failure, gym logs and `fastlane/report.xml` are attached as an artifact. To run on every push to `main`, uncomment the `push` trigger in `.github/workflows/testflight.yml`.

## Build numbers

`MARKETING_VERSION` (1.0) is set in `project.yml`. The build number is computed per run as
`max(latest TestFlight build + 1, GITHUB_RUN_NUMBER)`, so it always increases, even after re-runs or manual uploads.

## Apple account prerequisites

- Active Apple Developer Program membership with the latest agreements accepted.
- Bundle ID `co.aviz.hello` registered and an App Store Connect app record created for it.
- If the bundle ID changes, update `project.yml`, `APP_IDENTIFIER` in the workflow, and `fastlane/Appfile`.

## Screenshots and App Store pages

- `.github/workflows/screenshots.yml` (manual) builds the app for a 6.9-inch iPhone simulator and uploads 1320x2868 screenshots as the `screenshots-6.9in` artifact. It needs no secrets.
- Privacy policy and support pages live in `docs/` and are served by GitHub Pages: <https://ilayzloof.github.io/aviz-hello-ios/privacy.html> and <https://ilayzloof.github.io/aviz-hello-ios/support.html>.
