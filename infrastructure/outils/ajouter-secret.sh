#!/usr/bin/env bash
# Range un secret dans Vault, sans l'afficher ni l'ecrire
# dans l'historique du terminal.
# Usage : bash ajouter-secret.sh snyk|gitguardian|slack|github|gitlab
# snyk, gitguardian, slack : lus par les pipelines ; github, gitlab : lus par Backstage
set -euo pipefail
dossier=ci
case "${1:-}" in
  snyk | gitguardian) cle=token ;;
  slack) cle=webhook ;;
  github | gitlab) cle=token dossier=backstage ;;
  *) echo "Usage : bash ajouter-secret.sh snyk|gitguardian|slack|github|gitlab"; exit 1 ;;
esac
read -rsp "Collez la valeur pour $1 (rien ne s'affiche), puis Entree : " valeur
echo
valeur="${valeur//[[:space:]]/}"
[[ -n "$valeur" ]] || { echo "Aucune valeur recue"; exit 1; }
if [[ "$1" == slack && "$valeur" != https://hooks.slack.com/* ]]; then
  echo "Pour Slack, il faut l'adresse du webhook : https://hooks.slack.com/..."
  exit 1
fi
CLE="$cle" VALEUR="$valeur" python3 -c 'import json,os; print(json.dumps({"data": {os.environ["CLE"]: os.environ["VALEUR"]}}))' |
  curl -fsS --output /dev/null --data @- \
    --header @<(python3 -c 'import json,os; print("X-Vault-Token: " + json.load(open(os.path.expanduser("~/.tp-secrets/vault-init.json")))["root_token"])') \
    "${VAULT_ADDR:-https://vault.tp.lan}/v1/secret/data/$dossier/$1"
echo "OK : $1 est range dans Vault (${#valeur} caracteres)"
