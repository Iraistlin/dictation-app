#!/bin/bash
# Makes Nook's new private signing key and stores it as two GitHub Actions
# secrets, SIGNING_P12_BASE64 and SIGNING_P12_PASSWORD. Run once on your Mac:
#
#   bash mac/scripts/make-signing-key.sh
#
# The key and its password never touch the repo or the screen. With the GitHub
# CLI (gh) signed in, the secrets are set for you. Without it, each value goes
# on the clipboard in turn for you to paste into the repo's secrets page, and the
# clipboard is cleared afterwards. Every file is deleted when it finishes.
set -euo pipefail

REPO="Iraistlin/dictation-app"
NAME="Nook Signing"
OPENSSL=/usr/bin/openssl   # macOS's own; its .p12 files are ones `security import` reads

WORK=$(mktemp -d)
cleanup() { rm -rf "$WORK"; }
trap cleanup EXIT
cd "$WORK"
umask 077

cat > cert.cnf <<EOF
[req]
distinguished_name = dn
x509_extensions = ext
prompt = no
[dn]
CN = $NAME
[ext]
basicConstraints = critical, CA:FALSE
keyUsage = critical, digitalSignature
extendedKeyUsage = critical, codeSigning
subjectKeyIdentifier = hash
EOF

echo "Making the key..."
"$OPENSSL" req -x509 -newkey rsa:2048 -nodes -keyout key.pem -out cert.pem \
  -days 7300 -config cert.cnf 2>/dev/null
PASS=$("$OPENSSL" rand -base64 24 | tr -d '/+=' | cut -c1-28)
"$OPENSSL" pkcs12 -export -inkey key.pem -in cert.pem -name "$NAME" \
  -certpbe PBE-SHA1-3DES -keypbe PBE-SHA1-3DES -macalg sha1 \
  -passout fd:3 -out nook.p12 3<<<"$PASS"
rm -f key.pem

# The same check GitHub's Mac does: import into a throwaway keychain and find
# a code signing identity.
KC="$WORK/check.keychain-db"
KCPASS=$(uuidgen)
security create-keychain -p "$KCPASS" "$KC"
security import nook.p12 -k "$KC" -P "$PASS" -T /usr/bin/codesign >/dev/null
security find-identity -p codesigning "$KC" | grep -q "$NAME" \
  || { echo "The new key didn't import as a signing identity, so nothing was changed."; exit 1; }
security delete-keychain "$KC"
B64=$(base64 -i nook.p12 | tr -d '\n')
rm -f nook.p12
echo "The key works."

if command -v gh >/dev/null && gh auth status -h github.com >/dev/null 2>&1; then
  printf '%s' "$B64" | gh secret set SIGNING_P12_BASE64 --repo "$REPO"
  printf '%s' "$PASS" | gh secret set SIGNING_P12_PASSWORD --repo "$REPO"
  echo "Saved both secrets to $REPO."
else
  PAGE="https://github.com/$REPO/settings/secrets/actions/new"
  echo "GitHub CLI isn't signed in, so you'll paste the two secrets yourself."
  printf '%s' "$B64" | pbcopy
  open "$PAGE"
  echo
  echo "1. On the page that just opened, name the secret SIGNING_P12_BASE64,"
  echo "   paste into Secret (it's on your clipboard) and press Add secret."
  read -r -p "   Press Return here when that's done. "
  printf '%s' "$PASS" | pbcopy
  open "$PAGE"
  echo "2. Name this one SIGNING_P12_PASSWORD, paste, and press Add secret."
  read -r -p "   Press Return here when that's done. "
  printf '' | pbcopy
  echo "Clipboard cleared."
fi
unset B64 PASS
echo "Done. Nothing was left on this Mac."
