# Déploiement

ArgoCD compare en continu le cluster et ce dépôt. Le pipeline n'a aucun accès à Kubernetes.

1. Le pipeline publie `harbor.tp.lan/portfolio/backend:<commit>`.
2. Il écrit ce numéro dans `gitops/environnements/dev/`.
3. ArgoCD voit le changement et met à jour les pods, un par un.

## Revenir en arrière

```bash
git revert <commit de déploiement>
git push
```

## Changer un réglage

Modifiez `helm/backend/values.yaml` ou `helm/frontend/values.yaml` : nombre de copies (`replicas`),
variables d'environnement (`env`), ressources, adresse.

## Secrets de l'application

Vault les écrit en mémoire au démarrage du pod, depuis `secret/portfolio`. Ils ne sont ni dans Git ni dans l'image.
