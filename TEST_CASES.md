# AccuKnox QA Trainee - Test Cases

Candidate: Akash Tyagi (akashtya7i@gmail.com, +918218114925, Gurugram) - QA/SDET, Playwright
Application: Wisecow (bash, port 4499) on Kubernetes

| ID | Area | Scenario | Steps | Expected Result | Priority |
|---|---|---|---|---|---|
| TC01 | Wisecow | App starts and listens | Run container; check port 4499 | Process running; port listening | High |
| TC02 | Wisecow | Valid request | curl http://localhost:4499/ | Cowsay art and fortune quote | High |
| TC03 | Wisecow | Repeated requests | 10 sequential curl | All succeed, no crash | High |
| TC04 | Wisecow | Concurrent requests | Parallel curl | Served without exit | Medium |
| TC05 | Wisecow | Malformed request | Garbage bytes via nc | App stays up; next valid succeeds | Medium |
| TC06 | Docker | Image builds | docker build -t wisecow . | Succeeds; cowsay/fortune/netcat present | High |
| TC07 | Docker | Non-root, EXPOSE 4499 | docker run -p 4499:4499 wisecow | Response; non-root user | High |
| TC08 | Kubernetes | Pods ready | kubectl apply -f k8s/ | Pods Running and Ready | High |
| TC09 | Kubernetes | Service routing | curl service endpoint | Forwards to pod 4499 | High |
| TC10 | Kubernetes | Self-healing | Delete a pod | New pod created automatically | Medium |
| TC11 | Kubernetes | Limits and probes | Inspect deployment.yaml | Resources and probes set | Medium |
| TC12 | CI/CD | Actions build and push | Push to main | Workflow passes; SHA image pushed to GHCR | High |
| TC13 | CI/CD | CD rollout | Check deployment image | Rollout succeeds | High |
| TC14 | TLS | Ingress HTTPS | curl https host | Valid TLS; HTTP redirects | Medium |
| TC15 | PS2 | System health script | bash scripts/system-health.sh | CPU/memory/disk; threshold alert | Medium |
| TC16 | PS2 | App health checker | bash scripts/app-health-check.sh URL | UP on 200; DOWN otherwise | Medium |

Approach: positive, negative, repeated/concurrent, deployment, CI/CD and security coverage. Automation: Playwright/API tests plus curl assertions in CI.
