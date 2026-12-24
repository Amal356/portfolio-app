# Supervision

- **Métriques** : Prometheus lit `/metrics` (backend) et `/api/metrics` (frontend).
- **Tableau de bord** : créé automatiquement, <https://grafana.tp.lan/d/portfolio>.
- **Traces** : OpenTelemetry suit chaque requête du frontend au backend. Elles sont consultables dans Grafana, source Tempo.

## Sondes

| Service | Prêt | En vie |
|---|---|---|
| Backend | `/ready` | `/health` |
| Frontend | `/api/health` | `/api/health` |
