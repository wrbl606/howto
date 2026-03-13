# Notarization credentials (App Store Connect API key)

To notarize the macOS binary in CI, you need an **App Store Connect API key** (Team key with Developer role). Apple recommends this over Apple ID + app-specific password for automation.

## Steps

1. Go to [App Store Connect](https://appstoreconnect.apple.com/) and sign in.
2. Open **Users and Access** → **Integrations** → **App Store Connect API** (or **Keys**).
3. Note your **Issuer ID** (UUID) shown at the top of the page.
4. Click **Generate API Key** (or the + button).
5. Name it (e.g. "GitHub Actions Notarization").
6. Under **Access**, select **Developer** (required for the Notary API).
7. Click **Generate**.
8. After creation, note the **Key ID** (e.g. 10 alphanumeric characters). You cannot see it again later.
9. Click **Download API Key** and save the `.p8` file. **You can download it only once**; store it securely.

## GitHub secrets to set

| Secret name | Value |
|-------------|--------|
| `APPLE_API_KEY_BASE64` | Base64 of the `.p8` file contents. Run: `base64 -i AuthKey_XXXXXXXXXX.p8 \| pbcopy` (macOS) or `base64 -i AuthKey_XXXXXXXXXX.p8` and paste the output. |
| `APPLE_API_KEY_ID` | The Key ID from step 8 (e.g. 10 characters). |
| `APPLE_ISSUER_ID` | The Issuer ID from step 3 (UUID format). |

## One-liner to base64 the .p8 (macOS)

```bash
base64 -i AuthKey_XXXXXXXXXX.p8 | pbcopy
```

Then paste into the `APPLE_API_KEY_BASE64` secret. On Linux or without clipboard:

```bash
base64 -i AuthKey_XXXXXXXXXX.p8
```

Copy the entire output into the secret.
