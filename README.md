# CloudOps360 Lab

A reproducible learning companion for Kubernetes, GitOps and site reliability engineering using Google Cloud's Online Boutique demonstration app.

This independent local lab is maintained by Durga Prasad PJ. The application itself is upstream work, not authored by CloudOps360. The aim is to teach operational reasoning through controlled experiments, reproducible checks, and honest reports.

## Architecture

```mermaid
flowchart LR
  A[Local client] --> B[Istio ingress]
  B --> C[Frontend]
  C --> D[Backend services]
  D --> E[Redis]
  F[GitHub Actions] --> G[GitOps configuration]
  G --> H[Argo CD]
  H --> C
  C --> I[Prometheus / Grafana]
  C --> J[Alloy / Loki]
```

The diagram describes the original single-node lab. This first public release is a starter and evidence guide; it does not install the full private GitOps stack.

## What you can reproduce

- [Local quickstart](docs/quickstart.md): Online Boutique on a dedicated Minikube profile using upstream v0.10.4.
- [Troubleshooting runbook](docs/troubleshooting.md): triage a failed storefront, endpoints, and dependency connectivity.
- [Local engineering evidence](docs/evidence.md): measured outcomes and limitations.

## Verified public quickstart

On December 23, 2026, an isolated standard GitHub-hosted Linux runner validated the starter in a disposable Minikube v1.39.0 cluster:

- 12 upstream deployments available.
- Frontend storefront returned HTTP 200.
- Disposable Minikube profile cleanup succeeded.
- Workflow completed successfully in 2 minutes 40 seconds.

[Runtime test run](https://github.com/Thoyaj25/CloudOps360-Lab/actions/runs/51394136619) · test branch commit `2205839`.

This verifies the public upstream application quickstart on the hosted runner; it does not certify the full private lab, multi-node availability, or production readiness.

## Maintainer workflow

Contributions and bug reports are welcome. See [CONTRIBUTING](CONTRIBUTING.md) and [SECURITY](SECURITY.md). Public CI verifies documentation and shell syntax only; it does not deploy cloud resources or verify the full private cluster.

## Attribution

Based on the public [GoogleCloudPlatform/microservices-demo](https://github.com/GoogleCloudPlatform/microservices-demo) project, Apache-2.0. The quickstart retrieves its pinned manifest directly; the upstream source is not republished here. The companion files are licensed under Apache-2.0; see [LICENSE](LICENSE).
