# portfolio

Portfolio en microservices

Projet créé avec le template Backstage « Platform Engineering ». Pipeline : **github-actions**.

## Relier le projet à la plateforme

Sur la machine d'administration :

```bash
cd ~/idp-platform/ansible
ansible-playbook playbooks/09-nouvelle-application.yml \
  -e application_nom=portfolio \
  -e application_adresse=https://github.com/Amal356/portfolio-app
```

Cette commande crée le projet Harbor, le projet SonarQube, les secrets Vault, le runner et l'application ArgoCD.

La documentation complète est dans [`docs/`](docs/index.md) et dans Backstage.
