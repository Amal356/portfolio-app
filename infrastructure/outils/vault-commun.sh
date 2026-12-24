#!/usr/bin/env bash
# Acces a Vault depuis le poste d'administration
set -euo pipefail
SECRETS="$HOME/.tp-secrets"
VAULT_ADDR="https://vault.tp.lan"
JETON="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["root_token"])' "$SECRETS/vault-init.json")"
# Le jeton passe par un descripteur, jamais dans la liste des processus
appel() { curl -fsS --header @<(printf 'X-Vault-Token: %s' "$JETON") "$@"; }
