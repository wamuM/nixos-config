#!/usr/bin/env bash
# This Script installs the SSH keys for the current user
set -euo pipefail

SECRET_FILE="./secrets/users/${USER}.yaml"
SSH_DIR="${HOME}/.ssh"
PRIV_OUT="${SSH_DIR}/user"
PUB_OUT="${SSH_DIR}/user.pub"

if [ ! -f "$SECRET_FILE" ]; then
  echo "Error: Secret file not found at $SECRET_FILE" >&2
  exit 1
fi

install -d -m 700 "$SSH_DIR"

tmp_priv="$(mktemp)"
tmp_pub="$(mktemp)"
trap 'rm -f "$tmp_priv" "$tmp_pub"' EXIT

# Extract nested YAML keys (ssh: -> priv_key: / pub_key:)
sops -d --extract '["ssh"]["priv_key"]' "$SECRET_FILE" > "$tmp_priv"
sops -d --extract '["ssh"]["pub_key"]' "$SECRET_FILE" > "$tmp_pub"

# Ensure trailing newline (OpenSSH requires a trailing newline on private keys)
[ -n "$(tail -c1 "$tmp_priv")" ] && echo "" >> "$tmp_priv"
[ -n "$(tail -c1 "$tmp_pub")" ] && echo "" >> "$tmp_pub"

install -m 600 "$tmp_priv" "$PRIV_OUT"
install -m 644 "$tmp_pub" "$PUB_OUT"

echo "Installed $PRIV_OUT (0600) and $PUB_OUT (0644)"
