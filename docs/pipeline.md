# Pipeline CI/CD

Chaque `git push` sur `main` lance ces étapes. La première qui échoue arrête tout.

| Étape | Script | Outils |
|---|---|---|
| Qualité | `ci/qualite.sh` | ESLint, tests unitaires, build |
| Quality gate | `ci/sonar.sh` | SonarQube |
| Sécurité | `ci/securite.sh` | GitGuardian, Snyk, Checkov |
| Images | `ci/images.sh` | Docker, Trivy, Harbor |
| Déploiement | `ci/deployer.sh` | Écrit la version dans `gitops/environnements/` |
| Notification | `ci/notifier.sh` | Slack |

Les rapports sont téléchargeables dans les artefacts du pipeline.

## Secrets

La plateforme CI/CD connaît seulement `VAULT_ROLE_ID` et `VAULT_SECRET_ID`.
Les scripts s'en servent pour lire les autres secrets dans Vault, sous `secret/ci/`.

## Règles de blocage

- quality gate SonarQube refusée ;
- secret trouvé dans le code ;
- faille haute corrigeable dans une dépendance ;
- faille critique corrigeable dans une image : elle n'est alors pas publiée.
