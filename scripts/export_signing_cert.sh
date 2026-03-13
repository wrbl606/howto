#!/usr/bin/env bash
# Export Developer ID Application certificate to base64 for GitHub Actions secret.
#
# Prerequisites:
# 1. Have a Developer ID Application certificate in Keychain (from developer.apple.com
#    → Certificates, Identifiers & Profiles → Certificates → create Developer ID Application).
# 2. In Keychain Access: select the certificate (and its private key), right-click
#    → Export "..." → save as .p12, set a strong password.
#
# Usage:
#   ./scripts/export_signing_cert.sh path/to/YourCert.p12
#   # Or run the one-liner manually (replace YourCert.p12 with your file):
#   base64 -i YourCert.p12 | pbcopy
#
# The output (or clipboard) goes into the GitHub secret: MACOS_SIGNING_CERTIFICATE_BASE64

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <path-to-.p12-file>"
  echo ""
  echo "Exports the .p12 file as base64 and copies to clipboard (macOS)."
  echo "Paste the result into GitHub secret MACOS_SIGNING_CERTIFICATE_BASE64."
  exit 1
fi

P12="$1"
if [[ ! -f "$P12" ]]; then
  echo "Error: file not found: $P12"
  exit 1
fi

if [[ "$(uname)" != "Darwin" ]]; then
  base64 -i "$P12"
  echo ""
  echo "Copy the output above into GitHub secret MACOS_SIGNING_CERTIFICATE_BASE64."
  exit 0
fi

base64 -i "$P12" | pbcopy
echo "Base64 of $P12 has been copied to the clipboard."
echo "Paste it into GitHub → Settings → Secrets and variables → Actions → MACOS_SIGNING_CERTIFICATE_BASE64"
