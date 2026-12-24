# portfolio

Portfolio en microservices

| Microservice | Technologie | Port | Dossier |
|---|---|---|---|
| Frontend | Next.js | 3000 | `frontend/` |
| Backend | Express | 4000 | `backend/` |

Le navigateur ne parle qu'au frontend. Le frontend appelle le backend à l'intérieur du cluster.

## Adresses

- Application : <https://portfolio.tp.lan>
- Dépôt : <https://github.com/Amal356/portfolio-app>

## Lancer sur son poste

```bash
cd backend && npm ci && npm start
cd frontend && npm ci && BACKEND_URL=http://localhost:4000 npm run dev
```

## Organisation du dépôt

| Dossier | Contenu |
|---|---|
| `ci/` | Étapes du pipeline, identiques sur les trois plateformes CI/CD |
| `helm/` | Un chart par microservice |
| `gitops/` | Applications ArgoCD et version déployée par environnement |
| `infrastructure/` | Rôles Ansible de la plateforme, si l'option a été choisie |
| `docs/` | Cette documentation |
