# AccuKnox QA Trainee Assignment - Wisecow

Candidate: **Akash Tyagi** | akashtya7i@gmail.com | +918218114925 | Gurugram | QA/SDET (Playwright, JavaScript, API testing)

## Problem Statement 1 - Wisecow on Kubernetes
Wisecow is a bash app (source: https://github.com/nyrahul/wisecow) serving cowsay + fortune on port 4499.

- `Dockerfile` - debian-slim, cowsay/fortune/netcat, non-root user, EXPOSE 4499, healthcheck
- `wisecow.sh` - application script
- `k8s/deployment.yaml` - 2 replicas, resource requests/limits, readiness/liveness probes, non-root
- `k8s/service-ingress.yaml` - LoadBalancer Service (80 -> 4499) + Ingress
- `.github/workflows/ci-cd.yml` - CI builds and pushes image to GHCR with SHA + latest tags, smoke-tests it; CD job deploys to Kubernetes when `DEPLOY_ENABLED=true` and `KUBE_CONFIG` secret is set

### Run locally
```bash
docker build -t wisecow .
docker run -p 4499:4499 wisecow
curl http://localhost:4499/
```

### Deploy to Kubernetes
```bash
kubectl apply -f k8s/
kubectl get pods,svc
kubectl rollout status deployment/wisecow
```

### TLS challenge
Ingress uses cert-manager with Let's Encrypt (`cert-manager.io/cluster-issuer: letsencrypt-prod`), `wisecow-tls` secret and SSL redirect. Replace `wisecow.example.com` with a real domain pointing at the LoadBalancer, after installing cert-manager and an ingress controller.

### CD challenge
Set repo variable `DEPLOY_ENABLED=true` and secret `KUBE_CONFIG` (base64 kubeconfig). The deploy job applies manifests, sets the SHA image and waits for rollout.

## Problem Statement 2 - chosen tasks
1. **System health** - `scripts/system-health.sh` reports CPU, memory, disk, top processes and alerts over thresholds.
2. **Application health checker** - `scripts/app-health-check.sh <url>` checks HTTP status with retries and reports UP/DOWN.

```bash
bash scripts/system-health.sh
bash scripts/app-health-check.sh http://localhost:4499/
```

## Test cases
See `TEST_CASES.md` and `test-cases.csv` (16 cases: functional, negative, Docker, Kubernetes, CI/CD, TLS, scripts).
