# GitHub Actions secrets for macOS signing and notarization

Configure these under **Repository → Settings → Secrets and variables → Actions**. Do not commit their values.

| Secret name | Description | How to obtain |
|-------------|-------------|---------------|
| `MACOS_SIGNING_CERTIFICATE_BASE64` | Base64 of the Developer ID Application `.p12` | Export the cert from Keychain as `.p12`, then run `base64 -i cert.p12` (or `./scripts/export_signing_cert.sh cert.p12`). Paste the full output into this secret. |
| `P12_PASSWORD` | Password for the `.p12` file | The password you set when exporting the `.p12` in Keychain Access. |
| `KEYCHAIN_PASSWORD` | Password for the temporary keychain on the runner | Any random string (e.g. `openssl rand -base64 32`). |
| `SIGNING_IDENTITY` | Full codesign identity name | After importing the cert locally, run `security find-identity -v -p codesigning` and use the "Developer ID Application" line, e.g. `Developer ID Application: Your Name (TEAM_ID)`. |
| `APPLE_API_KEY_BASE64` | Base64 of the App Store Connect `.p8` key file | Download the `.p8` once from App Store Connect (see [setup_notarization.md](setup_notarization.md)); run `base64 -i AuthKey_XXX.p8` and paste the full output. |
| `APPLE_API_KEY_ID` | App Store Connect API Key ID | Shown when you create the key in App Store Connect (e.g. 10 alphanumeric characters). |
| `APPLE_ISSUER_ID` | App Store Connect Issuer ID (UUID) | On the same App Store Connect API keys page (top of the page). |

## Quick reference commands

- **Certificate to base64:** `base64 -i YourCert.p12 | pbcopy` (macOS) or `base64 -i YourCert.p12`
- **API key to base64:** `base64 -i AuthKey_XXXXXXXXXX.p8 | pbcopy` (macOS) or `base64 -i AuthKey_XXXXXXXXXX.p8`
- **Random keychain password:** `openssl rand -base64 32`
- **Signing identity:** `security find-identity -v -p codesigning` (after importing the .p12 into Keychain)
