#!/usr/bin/env bash
# Affiche les deux valeurs a declarer dans GitHub ou GitLab.
# Elles ne donnent acces qu'aux secrets secret/ci/* de Vault.
source "$(dirname "$0")/vault-commun.sh"
fichier="$SECRETS/approle-ci.json"
if [[ ! -s "$fichier" ]]; then
  role="$(appel "$VAULT_ADDR/v1/auth/approle/role/ci/role-id" | python3 -c 'import json,sys; print(json.load(sys.stdin)["data"]["role_id"])')"
  secret="$(appel --request POST "$VAULT_ADDR/v1/auth/approle/role/ci/secret-id" | python3 -c 'import json,sys; print(json.load(sys.stdin)["data"]["secret_id"])')"
  (umask 077; printf '{"role_id":"%s","secret_id":"%s"}' "$role" "$secret" >"$fichier")
fi
python3 -c 'import json,sys
d = json.load(open(sys.argv[1]))
print("VAULT_ROLE_ID   =", d["role_id"])
print("VAULT_SECRET_ID =", d["secret_id"])' "$fichier"
echo "Ne mettez pas ces lignes dans une capture."
